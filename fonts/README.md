# Fontes

Este diretório versiona os arquivos de fonte usados por este setup. `install.ps1`
os instala por usuário (sem precisar de admin) a partir daqui.

## Famílias incluídas

| Arquivo | Família resultante | Estilo |
|---|---|---|
| `DankMono-Regular.otf` | `Dank Mono` | Regular |
| `DankMono-Italic.otf` | `Dank Mono` | Italic |
| `DankMono-Bold.otf` | `Dank Mono` | Bold |
| `DankMonoNerdFontMono-Regular.otf` | `DankMono Nerd Font Mono` | Regular |
| `DankMonoNerdFontMono-Italic.otf` | `DankMono Nerd Font Mono` | Italic |
| `DankMonoNerdFontMono-Bold.otf` | `DankMono Nerd Font Mono` | Bold |

A fonte usada no editor e no terminal é **`DankMono Nerd Font Mono`** — a variante
patcheada com [Nerd Fonts](https://www.nerdfonts.com/) 3.2.1 em largura *single-cell*
(correta para terminal: ícones não quebram o alinhamento de colunas). A `Dank Mono`
base é mantida como fallback caso a Nerd Font não esteja disponível em algum contexto.

Deliberadamente **não incluído**: a variante `DankMono Nerd Font` (não-Mono, ícones de
largura dupla) — redundante com a Mono escolhida. Dá pra copiar do pacote original se
um dia fizer sentido.

## Notas

- Não existe **Bold Italic** para Dank Mono em nenhuma variante — o VS Code sintetiza
  um oblíquo a partir do Bold. É esperado, não é um arquivo faltando.
- As três famílias (`Dank Mono`, `DankMono Nerd Font`, `DankMono Nerd Font Mono`) têm
  nomes distintos e coexistem sem colisão caso você instale mais de uma.

## Origem e licença — ⚠️ leia antes de tornar este repo público

Dank Mono é uma fonte **comercial** por Phil Plückthun / Grazil Ltd.
EULA: https://dank.sh/eula. O pacote de onde estes arquivos vieram
(`my-fonts-main`) traz o aviso explícito:

> ❌ DON'T USE FOR COMMERCIAL USE.

Este repositório deve permanecer **privado** enquanto contiver estes arquivos, para
não redistribuir publicamente uma fonte paga sem licença de redistribuição.
