# vscode-setup

Configurações pessoais do VS Code: tema, fonte, extensões e ajustes de
produtividade/performance — pra restaurar tudo numa máquina nova em segundos.

Combina com o [windows-terminal-setup](https://github.com/cleudice/windows-terminal-setup)
— usa a mesma paleta (GitHub Dark) e a mesma fonte (FiraCode Nerd Font Mono).

## O que isso configura

**Visual**
- Tema **GitHub Dark Default**
- Ícones **Material Icon Theme**
- Fonte **FiraCode Nerd Font Mono** (com ligatures) no editor e no terminal integrado
- Cursor e scroll suavizados, minimap desligado

**Produtividade**
- `formatOnSave`, auto-save ao trocar de foco
- Sticky scroll (mantém a assinatura da função/classe visível ao rolar)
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
| [GitHub Dark Default](https://marketplace.visualstudio.com/items?itemName=GitHub.github-vscode-theme) | tema |
| [Material Icon Theme](https://marketplace.visualstudio.com/items?itemName=PKief.material-icon-theme) + [Product Icons](https://marketplace.visualstudio.com/items?itemName=PKief.material-product-icons) | ícones de arquivo e da UI |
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
paleta de comandos).

```powershell
git clone https://github.com/cleudice/vscode-setup.git
cd vscode-setup
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

O script é **idempotente** e faz backup (`settings.json.bak`) do que já
existir antes de sobrescrever. Depois, recarregue a janela
(`Ctrl+Shift+P` → `Reload Window`).

## Estrutura

```
vscode-setup/
├── install.ps1          # instalador automatizado
├── settings.json         # -> %APPDATA%\Code\User\settings.json
├── keybindings.json       # -> %APPDATA%\Code\User\keybindings.json
├── snippets/               # -> %APPDATA%\Code\User\snippets\
│   ├── csharp.json
│   └── dart.json
└── extensions.txt        # uma extensao por linha, # = comentario
```

## Instalação manual

1. `code --install-extension <id>` pra cada linha de `extensions.txt`
   (ignorando as que começam com `#`).
2. Copie `settings.json` e `keybindings.json` para `%APPDATA%\Code\User\`
   (faça backup do que já existir antes).
3. Copie os arquivos de `snippets/` para `%APPDATA%\Code\User\snippets\`.

## Customização

- **Extensões**: edite `extensions.txt` — uma por linha, `code --install-extension <id>`
  aceita o mesmo formato `publisher.nome` que aparece na URL do Marketplace.
- **Tema/fonte**: `workbench.colorTheme` / `editor.fontFamily` em `settings.json`.
- **Excludes de performance**: `files.watcherExclude` / `search.exclude` —
  adicione outras pastas de build específicas do seu stack (ex: `.next`,
  `target` pra Rust, `vendor` pra PHP).

## Desinstalar / reverter

- Restaure os backups: `settings.json.bak` e `keybindings.json.bak` em
  `%APPDATA%\Code\User\`.
- Remova extensões com `code --uninstall-extension <id>`.

## Origem

Boa parte disso (keybindings, snippets, alguns excludes) foi trazida do
[`.dotfiles`](https://github.com/cleudice/.dotfiles/tree/main/vscode) —
o setup "raiz", cross-platform via [GNU Stow](https://www.gnu.org/software/stow/),
usado em Linux/macOS. Este repo é a versão focada em Windows, com tema/fonte
ajustados pra combinar com o [windows-terminal-setup](https://github.com/cleudice/windows-terminal-setup)
em vez do Catppuccin Mocha + Dank Mono usados lá.
