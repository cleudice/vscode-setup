<#
.SYNOPSIS
    Restaura as configuracoes do VS Code: fontes, tema, produtividade,
    performance e extensoes.

.DESCRIPTION
    Idempotente - pode rodar de novo sem duplicar nada. Faz backup (com
    timestamp) do settings.json/keybindings.json/snippets existentes antes
    de sobrescrever. Detecta automaticamente a pasta de dados do usuario do
    VS Code, seja instalacao padrao ou portable (ex.: scoop).

.PARAMETER SkipFonts
    Pula a instalacao das fontes em fonts\.

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\install.ps1
#>

param(
    [switch]$SkipFonts
)

$ErrorActionPreference = 'Stop'
$RepoRoot = $PSScriptRoot

function Write-Step($msg) {
    Write-Host ""
    Write-Host "==> $msg" -ForegroundColor Green
}

function Write-Info($msg) {
    Write-Host "    $msg" -ForegroundColor DarkGray
}

if (-not (Get-Command code -ErrorAction SilentlyContinue)) {
    Write-Host "VS Code ('code') nao encontrado no PATH. Instale o VS Code e marque 'Add to PATH' durante a instalacao." -ForegroundColor Red
    exit 1
}

# ── 0. Descobrir a pasta de dados do usuario ────────────────────────────
function Resolve-VSCodeUserDir {
    # 1) Portable (ex.: scoop): marcada por <appRoot>\data\user-data\User
    $codeCmd = (Get-Command code -ErrorAction SilentlyContinue).Source
    if ($codeCmd) {
        # .../<appRoot>/bin/code.cmd -> subir 2 niveis ate <appRoot>
        $appRoot = Split-Path (Split-Path $codeCmd -Parent) -Parent
        $portableUserDir = Join-Path $appRoot 'data\user-data\User'
        if (Test-Path (Join-Path $appRoot 'data\user-data')) {
            return $portableUserDir
        }
    }

    # 2) Instalacao padrao
    $standardUserDir = "$env:APPDATA\Code\User"
    if (Test-Path "$env:APPDATA\Code") {
        return $standardUserDir
    }

    # 3) VS Code Insiders
    $insidersUserDir = "$env:APPDATA\Code - Insiders\User"
    if (Test-Path "$env:APPDATA\Code - Insiders") {
        return $insidersUserDir
    }

    # Nenhuma instalacao existente encontrada: assume padrao (sera criada)
    return $standardUserDir
}

$targetDir = Resolve-VSCodeUserDir
Write-Step "Pasta de dados do VS Code detectada"
Write-Info $targetDir

# ── 1. Fontes ────────────────────────────────────────────────────────────
if (-not $SkipFonts) {
    Write-Step "Fontes"
    $fontsDir = Join-Path $RepoRoot 'fonts'
    $localFontsDir = "$env:LOCALAPPDATA\Microsoft\Windows\Fonts"
    New-Item -ItemType Directory -Path $localFontsDir -Force | Out-Null

    $regKey = 'HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts'
    Add-Type -AssemblyName System.Drawing

    Get-ChildItem $fontsDir -Filter '*.otf' | ForEach-Object {
        $fontFile = $_
        $destPath = Join-Path $localFontsDir $fontFile.Name

        # Checagem por arquivo, nao por registro: fontes instaladas por outros
        # meios (ex.: duplo-clique "Instalar") podem usar nomes de chave de
        # registro que nao seguem o padrao "Familia Estilo (OpenType)", e
        # tentar sobrescrever um arquivo ja carregado pelo Windows falha com
        # IOException. Se o arquivo ja esta no destino, assume-se instalada.
        if (Test-Path $destPath) {
            Write-Info "$($fontFile.Name) ja instalada, pulando."
            return
        }

        # Nome da familia via GDI+ (mesma coisa que o Windows usa)
        $collection = New-Object System.Drawing.Text.PrivateFontCollection
        $collection.AddFontFile($fontFile.FullName)
        $familyName = $collection.Families[0].Name
        $collection.Dispose()

        # Estilo pelo sufixo do nome do arquivo
        $style = switch -Regex ($fontFile.BaseName) {
            'Bold'   { 'Bold'; break }
            'Italic' { 'Italic'; break }
            default  { 'Regular' }
        }
        $regValueName = if ($style -eq 'Regular') {
            "$familyName (OpenType)"
        } else {
            "$familyName $style (OpenType)"
        }

        Copy-Item $fontFile.FullName $destPath -Force
        New-ItemProperty -Path $regKey -Name $regValueName -Value $destPath -PropertyType String -Force | Out-Null
        Write-Info "Instalada: $familyName $style"
    }
} else {
    Write-Step "Fontes (puladas via -SkipFonts)"
}

# ── 2. Extensoes ─────────────────────────────────────────────────────────
Write-Step "Extensoes"
$installed = code --list-extensions | ForEach-Object { $_.ToLower() }
Get-Content "$RepoRoot\extensions.txt" | ForEach-Object {
    $id = $_.Trim()
    if (-not $id -or $id.StartsWith('#')) { return }
    if ($installed -contains $id.ToLower()) {
        Write-Info "$id ja instalada, pulando."
        return
    }
    Write-Info "Instalando $id..."
    code --install-extension $id --force | Out-Null
}

# ── 3. settings.json / keybindings.json ─────────────────────────────────
Write-Step "settings.json e keybindings.json"
New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss'

foreach ($file in @('settings.json', 'keybindings.json')) {
    $target = Join-Path $targetDir $file
    if (Test-Path $target) {
        $backup = "$target.$stamp.bak"
        Copy-Item $target $backup -Force
        Write-Info "Backup salvo em $backup"
    }
    Copy-Item "$RepoRoot\$file" $target -Force
    Write-Info "$file copiado para $target"
}

# ── 4. Snippets ──────────────────────────────────────────────────────────
Write-Step "Snippets"
$snippetsTarget = Join-Path $targetDir 'snippets'
New-Item -ItemType Directory -Path $snippetsTarget -Force | Out-Null
Get-ChildItem "$RepoRoot\snippets" -Filter '*.json' | ForEach-Object {
    $target = Join-Path $snippetsTarget $_.Name
    if (Test-Path $target) {
        $backup = "$target.$stamp.bak"
        Copy-Item $target $backup -Force
        Write-Info "Backup salvo em $backup"
    }
    Copy-Item $_.FullName $target -Force
    Write-Info "snippet $($_.Name) copiado"
}

# ── fim ──────────────────────────────────────────────────────────────────
Write-Host ""
Write-Host "Pronto! Feche e reabra o VS Code por completo (Reload Window nao basta" -ForegroundColor Green
Write-Host "para pegar fonte recem-instalada)." -ForegroundColor Green
Write-Host "A fonte usada e a DankMono Nerd Font Mono, instalada a partir de fonts\ neste repo." -ForegroundColor DarkGray
