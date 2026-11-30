# neovim config

One file (`init.lua`) plus the colorscheme (`colors/computah.lua`, the colours of bahaatantaoui.com: sky when macOS is light, computah's screen when it's dark). Built to stay out of the way while you code.

Needs: Neovim 0.12+, `git`, `make`, and `tree-sitter-cli` (`brew install tree-sitter-cli`).

## Keys (leader = Space)

Press `<Space>` and wait: which-key shows everything.

| Key | Does |
|---|---|
| `<leader>ff` / `fg` / `fb` / `fr` | find files / grep / buffers / recent |
| `<leader>e` | file tree |
| `<C-\>` | floating terminal |
| `<S-h>` / `<S-l>`, `<leader>c` | prev/next buffer, close buffer |
| `gd`, `K`, `grr`, `grn`, `gra` | definition, hover, references, rename, code action |
| `<leader>f`, `<leader>d`, `[d` / `]d` | format, show diagnostic, prev/next diagnostic |
| `gcc` / `gc` | comment line / selection |
| `]h` / `[h`, `<leader>hp` / `hs` / `hr` / `hb` | git hunks: next/prev, preview, stage, reset, blame |
| `<Tab>` or `<C-y>`, `<C-n>`/`<C-p>`, `<C-space>` | completion: accept, select, open (it shows as you type, with snippets and docs) |
| `<leader>a` | the agent for the mode you're in (`$MODE`): pi the tutor when learning, claude when working |
| `<leader>A` (visual) | copy the selection with file:line, to paste to the agent |
| `<leader>tp` | typst live preview |
| `<leader>ih` | toggle inlay hints |
| Lean files | infoview opens with the goals; type `\to` → `→`, `\N` → `ℕ` |

Language servers: TypeScript, Python (basedpyright + ruff), Go, Rust, C, typst, Lua via Mason; Haskell from ghcup; Lean via lean.nvim. Files are formatted on save. Add another: `:Mason`, install it, and it turns on automatically.

## screenshot:

<img width="1655" height="1050" alt="Screenshot 2026-02-05 at 04 39 16" src="https://github.com/user-attachments/assets/4f388f07-8c02-4bb7-b349-bbef330ec8c9" />
