-- ~/.config/nvim/init.lua
-- One file. Read top to bottom. Press <Space> and wait to see all shortcuts.

-- ── Leader ────────────────────────────────────────────────────────────────
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- ── Options ───────────────────────────────────────────────────────────────
local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.signcolumn = "yes"
opt.termguicolors = true
opt.laststatus = 3          -- one statusline for all windows
opt.showmode = false        -- lualine already shows the mode
opt.winborder = "rounded"   -- rounded borders on all floating windows
opt.fillchars = { eob = " " }

opt.expandtab = true
opt.shiftwidth = 2
opt.tabstop = 2
opt.smartindent = true
opt.wrap = true
opt.linebreak = true
opt.breakindent = true
opt.scrolloff = 4
opt.splitbelow = true
opt.splitright = true

opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true

opt.swapfile = false
opt.undofile = true
opt.mouse = "a"
opt.clipboard = "unnamedplus"
opt.updatetime = 250
opt.timeoutlen = 300

opt.foldmethod = "expr"
opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
opt.foldlevel = 99

-- colours: computah (colors/computah.lua), light or dark with the terminal, which follows macOS
vim.cmd.colorscheme("computah")
vim.api.nvim_create_autocmd("OptionSet", {
  pattern = "background",
  callback = function() vim.cmd.colorscheme("computah") end,
})

-- ── Keymaps ───────────────────────────────────────────────────────────────
local map = function(mode, lhs, rhs, desc)
  vim.keymap.set(mode, lhs, rhs, { silent = true, desc = desc })
end

map("n", "<C-h>", "<C-w>h", "Window left")
map("n", "<C-j>", "<C-w>j", "Window down")
map("n", "<C-k>", "<C-w>k", "Window up")
map("n", "<C-l>", "<C-w>l", "Window right")

map("n", "<S-l>", "<cmd>bnext<cr>", "Next buffer")
map("n", "<S-h>", "<cmd>bprevious<cr>", "Previous buffer")
map("n", "<leader>c", "<cmd>bdelete<cr>", "Close buffer")

map("n", "<leader>w", "<cmd>w<cr>", "Save")
map("n", "<leader>q", "<cmd>q<cr>", "Quit")
map("n", "<Esc>", "<cmd>nohlsearch<cr>", "Clear search highlight")

map("v", "<", "<gv", "Indent left")
map("v", ">", ">gv", "Indent right")
map("v", "p", '"_dP', "Paste without yanking")
map("n", "<A-j>", "<cmd>m .+1<cr>==", "Move line down")
map("n", "<A-k>", "<cmd>m .-2<cr>==", "Move line up")
map("v", "<A-j>", ":m '>+1<cr>gv=gv", "Move selection down")
map("v", "<A-k>", ":m '<-2<cr>gv=gv", "Move selection up")

map("n", "<leader>sv", "<cmd>vsplit<cr>", "Split vertical")
map("n", "<leader>sh", "<cmd>split<cr>", "Split horizontal")
map("n", "<leader>sx", "<cmd>close<cr>", "Close split")

map("n", "<leader>d", vim.diagnostic.open_float, "Show diagnostic")
map("n", "<leader>ih", function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled()) end, "Toggle inlay hints")

-- <leader>A (visual): copy the selection with its file and lines, ready to paste to pi or claude
map("v", "<leader>A", function()
  local a, b = vim.fn.line("v"), vim.fn.line(".")
  if a > b then a, b = b, a end
  local lines = vim.api.nvim_buf_get_lines(0, a - 1, b, false)
  local text = string.format("%s:%d-%d\n```%s\n%s\n```", vim.fn.expand("%:."), a, b, vim.bo.filetype, table.concat(lines, "\n"))
  vim.fn.setreg("+", text)
  vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<Esc>", true, false, true), "n", false)
  vim.notify("copied " .. (b - a + 1) .. " lines with file:line")
end, "Copy selection for the agent")

-- ── Diagnostics ───────────────────────────────────────────────────────────
vim.diagnostic.config({
  severity_sort = true,
  virtual_text = { current_line = true }, -- error text only on the line you're on
  float = { source = true },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "E",
      [vim.diagnostic.severity.WARN] = "W",
      [vim.diagnostic.severity.INFO] = "I",
      [vim.diagnostic.severity.HINT] = "H",
    },
  },
})

-- ── LSP ───────────────────────────────────────────────────────────────────
-- Servers are installed with :Mason and turn on automatically.
-- Built-in maps you get for free:
--   K    hover docs          grn  rename          gra  code action
--   grr  references          gri  implementation  [d ]d  prev/next diagnostic
--   <C-s> (insert) signature help
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(ev)
    local buf = ev.buf
    vim.keymap.set("n", "gd", vim.lsp.buf.definition, { buffer = buf, desc = "Go to definition" })
    vim.keymap.set("n", "<leader>f", function() vim.lsp.buf.format({ async = true }) end,
      { buffer = buf, desc = "Format file" })
  end,
})

-- haskell-language-server comes from ghcup (it must match the ghc version), so it's enabled here, not via mason
vim.lsp.enable("hls")
vim.lsp.config("rust_analyzer", {
  settings = { ["rust-analyzer"] = { check = { command = "clippy" } } },
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      runtime = { version = "LuaJIT" },
      diagnostics = { globals = { "vim" } },
      workspace = { library = { vim.env.VIMRUNTIME }, checkThirdParty = false },
    },
  },
})

-- ── Autocmds ──────────────────────────────────────────────────────────────
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Briefly highlight yanked text",
  callback = function() vim.hl.on_yank() end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
  desc = "Reopen files where you left off",
  callback = function(ev)
    local mark = vim.api.nvim_buf_get_mark(ev.buf, '"')
    if mark[1] > 0 and mark[1] <= vim.api.nvim_buf_line_count(ev.buf) then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- ── Plugins (lazy.nvim) ───────────────────────────────────────────────────
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable",
    "https://github.com/folke/lazy.nvim.git", lazypath })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  -- Syntax highlighting & indentation
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      -- Parsers are compiled with the tree-sitter CLI (brew install tree-sitter-cli)
      if vim.fn.executable("tree-sitter") == 1 then
        require("nvim-treesitter").install({
          "lua", "vim", "vimdoc", "markdown", "markdown_inline", "python", "javascript",
          "typescript", "tsx", "json", "bash", "go", "rust", "c", "cpp", "haskell",
          "typst", "toml", "yaml", "latex", "sql", "make", "dockerfile",
        })
      end
      vim.api.nvim_create_autocmd("FileType", {
        callback = function()
          if pcall(vim.treesitter.start) then
            vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },

  -- Language servers
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = {
      { "mason-org/mason.nvim", opts = {} },
      "neovim/nvim-lspconfig",
    },
    opts = {
      -- ts, python, go, rust, c, typst, lua. they turn on by themselves when you open a file
      ensure_installed = { "vtsls", "basedpyright", "ruff", "gopls", "rust_analyzer", "clangd", "tinymist", "lua_ls" },
    },
  },

  -- Completion: shows as you type. <Tab> or <C-y> accept, <C-n>/<C-p> select, <C-space> open, <C-e> close
  {
    "saghen/blink.cmp",
    version = "1.*",
    event = "InsertEnter",
    dependencies = { "rafamadriz/friendly-snippets" },
    opts = {
      keymap = {
        preset = "default",
        ["<Tab>"] = { "select_and_accept", "snippet_forward", "fallback" },
        ["<S-Tab>"] = { "snippet_backward", "fallback" },
      },
      completion = {
        documentation = { auto_show = true, auto_show_delay_ms = 150 },
        ghost_text = { enabled = true },
        menu = { draw = { columns = { { "label", "label_description", gap = 1 }, { "kind" } } } },
      },
      signature = { enabled = true },
      sources = { default = { "lsp", "path", "snippets", "buffer" } },
    },
  },

  -- Format on save (falls back to the language server when there's no formatter)
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    opts = {
      formatters_by_ft = {
        python = { "ruff_organize_imports", "ruff_format" },
        go = { "gofmt" },
        rust = { "rustfmt" },
      },
      default_format_opts = { lsp_format = "fallback" },
      format_on_save = { timeout_ms = 1500 },
    },
  },

  -- Lean 4: infoview with the goals; type \to for →, \N for ℕ and the rest
  {
    "Julian/lean.nvim",
    event = { "BufReadPre *.lean", "BufNewFile *.lean" },
    dependencies = { "nvim-lua/plenary.nvim" },
    opts = { mappings = true },
  },

  -- Typst: <leader>tp opens a live preview in the browser
  {
    "chomosuke/typst-preview.nvim",
    ft = "typst",
    version = "1.*",
    opts = {},
    keys = { { "<leader>tp", "<cmd>TypstPreviewToggle<cr>", desc = "Typst preview" } },
  },

  -- TODO / FIXME / NOTE stand out; the function you're in stays pinned at the top
  { "folke/todo-comments.nvim", event = "VeryLazy", dependencies = { "nvim-lua/plenary.nvim" }, opts = { signs = false } },
  { "nvim-treesitter/nvim-treesitter-context", event = "VeryLazy", opts = { max_lines = 3 } },

  -- Fuzzy finder
  {
    "nvim-telescope/telescope.nvim",
    cmd = "Telescope",
    dependencies = {
      "nvim-lua/plenary.nvim",
      { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    },
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Grep in project" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>", desc = "Open buffers" },
      { "<leader>fr", "<cmd>Telescope oldfiles<cr>", desc = "Recent files" },
      { "<leader>fh", "<cmd>Telescope help_tags<cr>", desc = "Search help" },
    },
    config = function()
      require("telescope").setup({
        defaults = {
          sorting_strategy = "ascending",
          layout_config = { prompt_position = "top" },
          file_ignore_patterns = { "node_modules/", "%.git/" },
        },
        pickers = { find_files = { hidden = true } },
      })
      require("telescope").load_extension("fzf")
    end,
  },

  -- Git signs in the gutter
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    opts = {
      on_attach = function(buf)
        local gs = require("gitsigns")
        local m = function(l, r, desc) vim.keymap.set("n", l, r, { buffer = buf, desc = desc }) end
        m("]h", function() gs.nav_hunk("next") end, "Next git change")
        m("[h", function() gs.nav_hunk("prev") end, "Previous git change")
        m("<leader>hp", gs.preview_hunk, "Preview change")
        m("<leader>hs", gs.stage_hunk, "Stage change")
        m("<leader>hr", gs.reset_hunk, "Undo change")
        m("<leader>hb", function() gs.blame_line({ full = true }) end, "Blame line")
        m("<leader>hB", gs.toggle_current_line_blame, "Toggle inline blame")
      end,
    },
  },

  -- File tree
  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = { { "<leader>e", "<cmd>NvimTreeToggle<cr>", desc = "File tree" } },
    opts = {
      sync_root_with_cwd = true,
      view = { width = 32 },
      renderer = { group_empty = true },
      filters = { custom = { "^.git$" } },
    },
  },

  -- Statusline
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    opts = {
      options = { theme = "auto", component_separators = "", section_separators = "" },
      sections = {
        lualine_c = { { "filename", path = 1 } },
        lualine_x = {
          "diagnostics",
          { function() return vim.env.MODE or "" end, color = "Function" }, -- learn / work
          "filetype",
        },
      },
    },
  },

  -- Shows available keys when you pause after <Space> (or g, z, [, ])
  { "folke/which-key.nvim", event = "VeryLazy", opts = {} },

  -- Auto-close brackets and quotes
  { "windwp/nvim-autopairs", event = "InsertEnter", opts = {} },

  -- Floating terminal: <C-\> to toggle. <leader>a: the agent for the mode you're in, on the right
  -- (learn: pi, the tutor that never writes your code. work: claude)
  {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = {
      { "<C-\\>", desc = "Toggle terminal" },
      {
        "<leader>a",
        function()
          local cmd = vim.env.MODE == "learn" and "pi" or "claude"
          if not _G._agent_term or _G._agent_term.cmd ~= cmd then
            _G._agent_term = require("toggleterm.terminal").Terminal:new({ cmd = cmd, direction = "vertical", hidden = true })
          end
          _G._agent_term:toggle()
        end,
        desc = "Agent (pi when learning, claude when working)",
      },
    },
    opts = {
      open_mapping = [[<C-\>]],
      direction = "float",
      size = function(term) return term.direction == "vertical" and math.floor(vim.o.columns * 0.42) or 15 end,
    },
  },
}, {
  change_detection = { notify = false },
})
