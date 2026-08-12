<#
.SYNOPSIS
    Restaura as configuracoes do VS Code: tema, fonte, produtividade,
    performance e extensoes.

.DESCRIPTION
    Idempotente - pode rodar de novo sem duplicar nada. Faz backup do
    settings.json existente antes de sobrescrever.

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\install.ps1
#>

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

# ── 1. Extensoes ─────────────────────────────────────────────────────────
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

# ── 2. settings.json / keybindings.json ─────────────────────────────────
Write-Step "settings.json e keybindings.json"
$targetDir = "$env:APPDATA\Code\User"
New-Item -ItemType Directory -Path $targetDir -Force | Out-Null

foreach ($file in @('settings.json', 'keybindings.json')) {
    $target = Join-Path $targetDir $file
    if (Test-Path $target) {
        Copy-Item $target "$target.bak" -Force
        Write-Info "Backup salvo em $target.bak"
    }
    Copy-Item "$RepoRoot\$file" $target -Force
    Write-Info "$file copiado para $target"
}

# ── 3. Snippets ──────────────────────────────────────────────────────────
Write-Step "Snippets"
$snippetsTarget = Join-Path $targetDir 'snippets'
New-Item -ItemType Directory -Path $snippetsTarget -Force | Out-Null
Get-ChildItem "$RepoRoot\snippets" -Filter '*.json' | ForEach-Object {
    Copy-Item $_.FullName (Join-Path $snippetsTarget $_.Name) -Force
    Write-Info "snippet $($_.Name) copiado"
}

# ── fim ──────────────────────────────────────────────────────────────────
Write-Host ""
Write-Host "Pronto! Reabra o VS Code (ou Ctrl+Shift+P -> 'Reload Window')." -ForegroundColor Green
Write-Host "A fonte usada e a FiraCode Nerd Font - se nao estiver instalada, veja" -ForegroundColor DarkGray
Write-Host "o repo windows-terminal-setup, que instala ela junto com o resto do terminal." -ForegroundColor DarkGray
