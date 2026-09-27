# neovim config

One file (`init.lua`, ~300 lines), about a dozen plugins. Built to stay out of the way while you code.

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
| `<C-space>`, `<C-n>`/`<C-p>`, `<C-y>` | completion: open, select, accept |

Add a language server: `:Mason`, install it, and it turns on automatically.

## screenshot:

<img width="1655" height="1050" alt="Screenshot 2026-02-05 at 04 39 16" src="https://github.com/user-attachments/assets/4f388f07-8c02-4bb7-b349-bbef330ec8c9" />
