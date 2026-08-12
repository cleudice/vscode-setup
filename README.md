# vscode-setup

Configurações pessoais do VS Code: fontes, tema, extensões e ajustes de
produtividade/performance — pra restaurar tudo numa máquina nova em segundos.

> ⚠️ **Repositório privado.** As fontes em `fonts/` incluem a **Dank Mono**, uma
> fonte comercial. Veja [`fonts/README.md`](fonts/README.md) antes de tornar este
> repo público.

## O que isso configura

**Visual**
- Tema **Catppuccin Mocha**, com fundo do editor/abas/titlebar unificado (`#181825`)
- Ícones **Catppuccin Mocha** (arquivos) + **Material Product Icons** (UI)
- Fonte **DankMono Nerd Font Mono** (com ligatures, comentários em itálico) no editor
  e no terminal integrado — instalada a partir deste repo, ver `fonts/`
- Cursor e scroll suavizados, minimap desligado, padding vertical no editor,
  `lineHeight` 1.8 / `fontSize` 16

**Produtividade**
- `formatOnSave`, auto-save ao trocar de foco
- Linked editing (renomeia tags pareadas automaticamente)
- Confirmações de delete/drag-and-drop no explorer desligadas
- Prettier como formatador padrão de JS/TS/JSON
- Atalhos (`keybindings.json`): `Ctrl+J` terminal, `Alt+↑/↓` move linha,
  `Ctrl+Shift+D` duplica linha, `Ctrl+D` apaga linha, `Ctrl+Shift+K` seleciona
  próxima ocorrência
- Snippets (`snippets/`): C# (`cls`, `prop`, `ctor`, `asyncm`) e Flutter/Dart
  (`stless`, `stful`, `bld`)

**Performance**
- Telemetria desligada, experimentos em background desligados
- `bin/`, `obj/`, `node_modules/`, `.dart_tool/`, `dist/`, `build/`,
  `coverage/`, `.next/` fora do watcher, da busca, e do explorer

**Extensões** (`extensions.txt`)

| Extensão | Pra quê |
|---|---|
| [Catppuccin for VS Code](https://marketplace.visualstudio.com/items?itemName=Catppuccin.catppuccin-vsc) + [Icons](https://marketplace.visualstudio.com/items?itemName=Catppuccin.catppuccin-vsc-icons) | tema e ícones de arquivo |
| [Material Icon Theme](https://marketplace.visualstudio.com/items?itemName=PKief.material-icon-theme) + [Product Icons](https://marketplace.visualstudio.com/items?itemName=PKief.material-product-icons) | ícones alternativos de arquivo e da UI |
| [Custom UI Style](https://marketplace.visualstudio.com/items?itemName=subframe7536.custom-ui-style) | ajustes finos de aparência da UI |
| [GitLens](https://marketplace.visualstudio.com/items?itemName=eamodio.gitlens) | blame/histórico inline |
| [Error Lens](https://marketplace.visualstudio.com/items?itemName=usernamehw.errorlens) | erros/warnings direto na linha |
| [Todo Tree](https://marketplace.visualstudio.com/items?itemName=Gruntfuggly.todo-tree) | lista TODO/FIXME do projeto |
| [Git History](https://marketplace.visualstudio.com/items?itemName=donjayamanne.githistory) | histórico visual de commits |
| [EditorConfig](https://marketplace.visualstudio.com/items?itemName=EditorConfig.EditorConfig) | respeita `.editorconfig` do projeto |
| [Claude Code](https://marketplace.visualstudio.com/items?itemName=Anthropic.claude-code) | Claude Code integrado ao editor |
| [ESLint](https://marketplace.visualstudio.com/items?itemName=dbaeumer.vscode-eslint) + [Prettier](https://marketplace.visualstudio.com/items?itemName=esbenp.prettier-vscode) | lint e formatação JS/TS |
| [C# Dev Kit](https://marketplace.visualstudio.com/items?itemName=ms-dotnettools.csdevkit) + [C#](https://marketplace.visualstudio.com/items?itemName=ms-dotnettools.csharp) + [.NET Install Tool](https://marketplace.visualstudio.com/items?itemName=ms-dotnettools.vscode-dotnet-runtime) | desenvolvimento .NET |
| [Dart](https://marketplace.visualstudio.com/items?itemName=Dart-Code.dart-code) + [Flutter](https://marketplace.visualstudio.com/items?itemName=Dart-Code.flutter) | desenvolvimento Flutter/Dart |
| [GitHub Actions](https://marketplace.visualstudio.com/items?itemName=GitHub.vscode-github-actions) | edição/validação de workflows |
| [Markdown All in One](https://marketplace.visualstudio.com/items?itemName=yzhang.markdown-all-in-one) | atalhos e preview de markdown |
| [Rainbow CSV](https://marketplace.visualstudio.com/items?itemName=mechatroner.rainbow-csv) + [CSV](https://marketplace.visualstudio.com/items?itemName=RePreNg.csv) | visualização de CSV |
| [Excalidraw Editor](https://marketplace.visualstudio.com/items?itemName=pomdtr.excalidraw-editor) | diagramas `.excalidraw` sem sair do editor |

## Instalação rápida

Requer o VS Code instalado com o `code` no PATH (marque "Add to PATH" no
instalador, ou rode `Shell Command: Install 'code' command in PATH` pela
paleta de comandos). Funciona tanto com instalação padrão quanto **portable**
(ex.: via [scoop](https://scoop.sh)) — o script detecta a pasta certa sozinho.

```powershell
git clone https://github.com/cleudice/vscode-setup.git
cd vscode-setup
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

O script é **idempotente**: instala as fontes (sem precisar de admin),
instala as extensões que faltam, e copia `settings.json` / `keybindings.json`
/ `snippets/`, fazendo backup com timestamp (`settings.json.<data-hora>.bak`)
do que já existir. Use `-SkipFonts` pra pular a etapa de fontes.

Depois, **feche e reabra o VS Code por completo** (um simples "Reload Window"
não é suficiente para o sistema operacional reconhecer fonte recém-instalada).

## Estrutura

```
vscode-setup/
├── install.ps1            # instalador automatizado
├── settings.json          # -> <User>\settings.json
├── keybindings.json       # -> <User>\keybindings.json
├── snippets/               # -> <User>\snippets\
│   ├── csharp.json
│   └── dart.json
├── fonts/                 # Dank Mono + DankMono Nerd Font Mono (ver fonts/README.md)
└── extensions.txt         # uma extensao por linha, # = comentario
```

`<User>` é detectado automaticamente pelo `install.ps1`: pasta portable
(`...\data\user-data\User`, ex. instalação via scoop), ou
`%APPDATA%\Code\User` / `%APPDATA%\Code - Insiders\User` numa instalação padrão.

## Instalação manual

1. Copie os `.otf` de `fonts/` para `%LOCALAPPDATA%\Microsoft\Windows\Fonts\`
   e registre cada um em
   `HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts` (ou simplesmente
   clique duas vezes em cada arquivo e "Instalar").
2. `code --install-extension <id>` pra cada linha de `extensions.txt`
   (ignorando as que começam com `#`).
3. Copie `settings.json` e `keybindings.json` para a pasta `User` do VS Code
   (faça backup do que já existir antes).
4. Copie os arquivos de `snippets/` para a subpasta `snippets\` da mesma pasta.

## Customização

- **Extensões**: edite `extensions.txt` — uma por linha, `code --install-extension <id>`
  aceita o mesmo formato `publisher.nome` que aparece na URL do Marketplace.
- **Tema/fonte**: `workbench.colorTheme` / `editor.fontFamily` em `settings.json`.
- **Excludes de performance**: `files.watcherExclude` / `search.exclude` —
  adicione outras pastas de build específicas do seu stack (ex: `.next`,
  `target` pra Rust, `vendor` pra PHP).

## Desinstalar / reverter

- Restaure o `.bak` com timestamp mais recente de `settings.json`/
  `keybindings.json` na pasta `User` do VS Code.
- Remova extensões com `code --uninstall-extension <id>`.
- Remova as fontes pelo painel Configurações > Personalização > Fontes do Windows.

## Origem

Boa parte disso (keybindings, snippets, tema e fonte) foi trazida do
[`.dotfiles`](https://github.com/cleudice/.dotfiles/tree/main/vscode) —
o setup "raiz", cross-platform via [GNU Stow](https://www.gnu.org/software/stow/),
usado em Linux/macOS, que já usa Catppuccin Mocha + Dank Mono. Este repo é a
versão focada em Windows, com detecção automática de instalação portable e
as fontes versionadas localmente.
