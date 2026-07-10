-- ============================================================================
-- SETTINGS
-- ============================================================================

vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.g.loaded_netrwPlugin = 1

-- Options
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.expandtab = true
vim.opt.shiftwidth = 2
vim.opt.tabstop = 2
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.termguicolors = true
vim.opt.autoread = true
vim.opt.formatoptions = "cqrnj"
vim.opt.signcolumn = "yes"
vim.opt.scrolloff = 8
vim.opt.backupcopy = "yes"
vim.opt.laststatus = 3
vim.opt.updatetime = 100
vim.opt.timeoutlen = 500
-- vim.opt.clipboard = "unnamedplus"
vim.opt.undofile = true
vim.opt.inccommand = "split"
vim.opt.pumborder = "rounded"
vim.opt.pumheight = 15
vim.opt.pumwidth = 25
vim.opt.cmdheight = 1
vim.opt.winborder = "rounded"
vim.opt.guicursor = "n-v-c-i:block-blinkwait1000-blinkon500-blinkoff500"
vim.opt.shortmess:append("c")
vim.opt.listchars:append({
  tab = "❘-",
  trail = "￮",
  extends = "▶",
  precedes = "◀",
  nbsp = "⏑",
})
vim.opt.completeopt = {
  "fuzzy",
  "menu",
  "noinsert",
  "noselect",
  "popup",
  "preview",
  "nearest",
}

-- ============================================================================
-- DIAGNOSTICS
-- ============================================================================

vim.diagnostic.config({
  virtual_lines = false,
  virtual_text = false,
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "✘",
      [vim.diagnostic.severity.WARN] = "▲",
      [vim.diagnostic.severity.INFO] = "ℹ",
      [vim.diagnostic.severity.HINT] = "→",
    },
    linehl = {
      [vim.diagnostic.severity.ERROR] = "DiagnosticLineError",
      [vim.diagnostic.severity.WARN] = "DiagnosticLineWarn",
    },
  },
  underline = true,
  update_in_insert = true,
  severity_sort = true,
})

-- ============================================================================
-- PLUGINS
-- ============================================================================

-- Plugin registry (comment out to disable)
local plugins = {
  -- Dependencies (no pcall checks needed)
  { name = "web-devicons", src = "https://github.com/nvim-tree/nvim-web-devicons" },
  { name = "friendly-snippets", src = "https://github.com/rafamadriz/friendly-snippets" },
  { name = "tokyonight", src = "https://github.com/folke/tokyonight.nvim" },
  { name = "plenary", src = "https://github.com/nvim-lua/plenary.nvim" },
  { name = "nui.nvim", src = "https://github.com/MunifTanjim/nui.nvim" },
  {
    name = "render-markdown",
    module = "render-markdown",
    src = "https://github.com/meanderingprogrammer/render-markdown.nvim",
  },
  { name = "indentmini", module = "indentmini", src = "https://github.com/nvimdev/indentmini.nvim" },
  { name = "lualine", module = "lualine", src = "https://github.com/nvim-lualine/lualine.nvim" },
  { name = "fidget", module = "fidget", src = "https://github.com/j-hui/fidget.nvim" },
  { name = "trouble", module = "trouble", src = "https://github.com/folke/trouble.nvim" },
  { name = "yazi", module = "yazi", src = "https://github.com/mikavilpas/yazi.nvim" },
  { name = "conform", module = "conform", src = "https://github.com/stevearc/conform.nvim" },
  { name = "fzf-lua", module = "fzf-lua", src = "https://github.com/ibhagwan/fzf-lua" },
  { name = "minuet", module = "minuet", src = "https://github.com/milanglacier/minuet-ai.nvim" },
  { name = "blink.cmp", module = "blink.cmp", src = "https://github.com/Saghen/blink.cmp", version = "1.*" },
  {
    name = "tiny-code-action",
    module = "tiny-code-action",
    src = "https://github.com/rachartier/tiny-code-action.nvim",
  },
  { name = "wtf.nvim", module = "wtf", src = "https://github.com/piersolenski/wtf.nvim" },
  { name = "nvim-notify", module = "notify", src = "https://github.com/rcarriga/nvim-notify" },
  { name = "claude-code.nvim", module = "claude-code", src = "https://github.com/greggh/claude-code.nvim" },
}

-- Load plugins
local pack_plugins = {}
for _, plugin in ipairs(plugins) do
  table.insert(pack_plugins, { src = plugin.src })
end
vim.pack.add(pack_plugins)

-- Check plugin availability
local has = {}
for _, plugin in ipairs(plugins) do
  if plugin.module then
    has[plugin.name] = pcall(require, plugin.module) and true or false
  end
end

-- Render Markdown
if has.render_markdown then
  require("render-markdown").setup({
    html = { enabled = false },
    latex = { enabled = false },
    yaml = { enabled = false },
  })
  -- Enable treesitter highlighting for markdown
  vim.api.nvim_create_autocmd("FileType", {
    pattern = "markdown",
    callback = function() vim.treesitter.start() end,
  })
end

-- Indentmini
if has.indentmini then
  require("indentmini").setup({})
end

-- Lualine
if has.lualine then
  require("lualine").setup({
    options = {
      theme = "tokyonight",
      icons_enabled = true,
      component_separators = { left = "", right = "" },
      section_separators = { left = "", right = "" },
    },
    sections = {
      lualine_a = { "mode" },
      lualine_b = { "branch", "diff", "diagnostics" },
      lualine_c = { "filename" },
      lualine_x = { "encoding", "fileformat", "filetype" },
      lualine_y = { "progress" },
      lualine_z = { "location" },
    },
    inactive_sections = {
      lualine_a = {},
      lualine_b = {},
      lualine_c = { "filename" },
      lualine_x = { "location" },
      lualine_y = {},
      lualine_z = {},
    },
  })
end

-- Fidget
if has.fidget then
  require("fidget").setup({
    progress = {
      poll_rate = 0,
      suppress_on_insert = false,
      ignore_done_already = false,
    },
    notification = {
      poll_rate = 100,
      filter = vim.log.levels.INFO,
      history_size = 128,
      override_vim_notify = false,
    },
  })
end

-- Trouble
if has.trouble then
  require("trouble").setup({
    icons = {
      indent = {
        top = "  ",
        mid = "├─ ",
        bot = "└─ ",
      },
      folder_closed = " ",
      folder_open = " ",
    },
    fold_open = "",
    fold_closed = "",
    indent_lines = true,
    multiline = true,
    severity = nil,
  })
end

-- Yazi
if has.yazi then
  require("yazi").setup({ open_for_directories = true, keymaps = {
    show_help = "<f1>",
  } })
end

-- Conform
if has.conform then
  require("conform").setup({
    formatters_by_ft = {
      astro = { "biome", "prettierd", "prettier" },
      css = { "rustywind", lsp_format = "fallback" },
      html = { "biome", "prettierd", "prettier" },
      javascript = { "biome", "biome-organize-imports", "prettierd", "prettier" },
      javascriptreact = { "biome", "biome-organize-imports", "prettierd", "prettier" },
      typescript = { "biome", "biome-organize-imports", "prettierd", "prettier" },
      typescriptreact = { "biome", "biome-organize-imports", "prettierd", "prettier" },
      bash = { "shfmt" },
      go = { "goimports", "gofmt" },
      json = { "biome", "biome-organize-imports" },
      jsonc = { "biome", "biome-organize-imports" },
      lua = { "stylua" },
      nix = { "nixfmt" },
      python = { "ruff_fix", "ruff_format" },
      rust = { "rustfmt" },
      yaml = { "yamlfmt" },
    },
    format_on_save = {
      timeout_ms = 500,
      lsp_format = "fallback",
    },
  })
end

-- FZF Lua
if has["fzf-lua"] then
  local fzf = require("fzf-lua")
  fzf.setup({})

  if fzf.ui_select then
    vim.ui.select = fzf.ui_select
  end
end

-- Minuet
-- if has.minuet then
--   require("minuet").setup({
--     provider = "gemini",
--     stream = true,
--     provider_options = {
--       gemini = {
--         model = "gemini-2.5-flash-lite",
--         optional = {
--           generationConfig = {
--             maxOutputTokens = 256,
--             thinkingConfig = {
--               thinkingBudget = 0,
--             },
--           },
--           safetySettings = {
--             {
--               category = "HARM_CATEGORY_DANGEROUS_CONTENT",
--               threshold = "BLOCK_ONLY_HIGH",
--             },
--           },
--         },
--       },
--     },
--     context_window = 8192,
--     request_timeout = 3000,
--     throttle = 1000,
--     debounce = 400,
--     n_completions = 1,
--     lsp = {
--       enabled_ft = { "lua", "python", "go", "rust", "typescript", "javascript", "bash", "astro" },
--     },
--     virtualtext = {
--       auto_trigger_ft = { "lua", "python", "go", "rust", "typescript", "javascript", "bash", "astro" },
--       keymap = {
--         accept = "<A-a>",
--         accept_line = "<A-l>",
--         prev = "<A-[>",
--         next = "<A-]>",
--         dismiss = "<A-e>",
--       },
--     },
--   })
--   vim.lsp.enable("minuet")
-- end

-- Blink.cmp
if has["blink.cmp"] then
  require("blink.cmp").setup({
    keymap = {
      preset = "default",
      ["<C-space>"] = { "show", "show_documentation", "hide_documentation" },
      ["<C-e>"] = { "hide", "fallback" },
      ["<C-y>"] = { "accept", "fallback" },
    },

    appearance = {
      nerd_font_variant = "mono",
      kind_icons = {
        Text = "󰉿",
        Method = "󰊕",
        Function = "󰊕",
        Constructor = "󰒓",
        Field = "󰜢",
        Variable = "󰆦",
        Class = "󰌗",
        Interface = "󰕘",
        Module = "󰕘",
        Property = "󰜢",
        Unit = "󰑭",
        Value = "󰎠",
        Enum = "󰎨",
        Keyword = "󰌋",
        Snippet = "󰒕",
        Color = "󰏘",
        File = "󰈙",
        Reference = "󰈇",
        Folder = "󰉋",
        EnumMember = "󰎨",
        Constant = "󰏿",
        Struct = "󰙅",
        Event = "󰳐",
        Operator = "󰆕",
        TypeParameter = "󰅲",
      },
    },

    completion = {
      menu = {
        border = "rounded",
        winhighlight = "Normal:BlinkCmpMenu,FloatBorder:BlinkCmpMenuBorder,CursorLine:BlinkCmpMenuSelection",
        draw = {
          columns = { { "kind_icon", gap = 1 }, { "label", "label_description" } },
        },
      },
      documentation = {
        auto_show = true,
        auto_show_delay_ms = 200,
      },
      ghost_text = {
        enabled = true,
      },
    },

    fuzzy = {
      implementation = "lua",
    },

    signature = {
      enabled = true,
    },

    sources = {
      default = { "lsp", "path", "snippets", "buffer" },
      per_filetype = {
        markdown = { "path", "buffer" },
      },
    },
  })
end

-- Tiny Code Action
if has["tiny-code-action"] then
  require("tiny-code-action").setup()
end

-- WTF.nvim (Claude AI for diagnostics)
if has["wtf.nvim"] then
  require("wtf").setup({
    provider = "anthropic",
    picker = "fzf-lua",
  })
end

-- nvim-notify
if has["nvim-notify"] then
  require("notify").setup({
    timeout = 1000,
    top_down = false,
    render = "minimal",
    icons = {
      DEBUG = "",
      ERROR = "",
      INFO = "",
      TRACE = "",
      WARN = "",
    },
  })
  vim.notify = require("notify")
end

-- Claude Code
if pcall(require, "claude-code") then
  require("claude-code").setup({
    window = {
      position = "vertical",
      split_ratio = 0.3,
    },
  })
end

-- Colorscheme
vim.cmd("colorscheme tokyonight-night")

-- ============================================================================
-- LSP
-- ============================================================================

-- Get blink.cmp capabilities if available, otherwise use default
local lsp_capabilities = vim.lsp.protocol.make_client_capabilities()
-- Add positionEncodings to avoid mismatch warnings
lsp_capabilities.positionEncodings = { "utf-8", "utf-16" }
if has["blink.cmp"] then
  lsp_capabilities = require("blink.cmp").get_lsp_capabilities(lsp_capabilities)
end

-- Apply shared capabilities to all LSP servers via wildcard config
vim.lsp.config("*", {
  capabilities = lsp_capabilities,
})

-- Setup LSP servers
local servers = {
  "astro",
  "bash",
  "biome",
  "go",
  "just",
  "python",
  "prisma",
  "rust",
  "tailwindcss",
  "typescript",
  "yaml",
  "lua",
}

for _, server in ipairs(servers) do
  vim.lsp.enable(server)
end

-- Update capabilities after LSP attach
vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client then
      client.server_capabilities.positionEncoding = "utf-8"
    end
  end,
})

-- ============================================================================
-- KEYMAPS
-- ============================================================================

local function map(mode, lhs, rhs, desc) vim.keymap.set(mode, lhs, rhs, { noremap = true, desc = desc }) end

-- Remove default LSP keymaps
for _, key in ipairs({ "grn", "gra", "gri", "grr" }) do
  vim.keymap.del("n", key)
end

-- Core navigation
map("n", "ZW", "<cmd>w<cr>", "Save")
map("n", "<esc>", "<cmd>nohlsearch<cr>", "Clear search highlight")
map({ "n", "v" }, "<leader>y", '"+y', "Copy to system clipboard")
map({ "n", "v" }, "<leader>p", '"+p', "Paste from system clipboard")
map("n", "<C-d>", "<C-d>zz", "Half page down and center")
map("n", "<C-u>", "<C-u>zz", "Half page up and center")
map("n", "n", "nzzzv", "Next search result and center")
map("n", "N", "Nzzzv", "Previous search result and center")

-- Diagnostics
map("n", "<leader>dn", vim.diagnostic.goto_next, "Next diagnostic")
map("n", "<leader>dp", vim.diagnostic.goto_prev, "Previous diagnostic")
map("n", "<leader>dd", vim.diagnostic.open_float, "Diagnostic float")
map("n", "<leader>dl", vim.diagnostic.setloclist, "Diagnostic loclist")
map("n", "<leader>dq", vim.diagnostic.setqflist, "Diagnostic quickfix")
-- WTF.nvim
if has["wtf.nvim"] then
  local wtf = require("wtf")
  map("n", "<leader>da", function() wtf.diagnose() end, "WTF (AI diagnostic)")
  map("n", "<leader>df", function() wtf.fix() end, "WTF (AI fix)")
  map("n", "<leader>dA", function() wtf.search() end, "WTF (AI search)")
  map("n", "<leader>dh", function() wtf.grep_history() end, "WTF (grep history)")
end
map("n", "<leader>dv", function()
  local config = vim.diagnostic.config()
  config.virtual_lines = not config.virtual_lines
  vim.diagnostic.config(config)
  vim.notify("Virtual lines " .. (config.virtual_lines and "enabled" or "disabled"))
end, "Toggle virtual lines")

-- Format (conform)
if has.conform then
  map("n", "<leader>fmt", function() require("conform").format({ async = true }) end, "Format buffer")
end

-- Trouble
if has.trouble then
  map("n", "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", "Toggle trouble")
  map(
    "n",
    "<leader>xw",
    "<cmd>Trouble diagnostics toggle filter.severity=vim.diagnostic.severity.WARN<cr>",
    "Trouble warnings"
  )
  map(
    "n",
    "<leader>xe",
    "<cmd>Trouble diagnostics toggle filter.severity=vim.diagnostic.severity.ERROR<cr>",
    "Trouble errors"
  )
  map("n", "<leader>xq", "<cmd>Trouble quickfix toggle<cr>", "Trouble quickfix")
  map("n", "<leader>xl", "<cmd>Trouble loclist toggle<cr>", "Trouble loclist")
end

-- Yazi
if has.yazi then
  map("n", "<leader>y", "<cmd>Yazi<cr>", "Yazi file manager")
end

-- FZF
if has["fzf-lua"] then
  local fzf = require("fzf-lua")

  -- File navigation
  map("n", "<leader>ff", function() fzf.files({ cwd = "~" }) end, "Find files (home)")
  map("n", "<leader>fd", fzf.files, "Find files (cwd)")
  map("n", "<leader>fg", fzf.git_files, "Find git files")
  map("n", "<leader>fo", fzf.oldfiles, "Find recent files")
  map("n", "<leader>fb", fzf.buffers, "Find buffers")
  map("n", "<leader>fr", fzf.resume, "Resume last search")

  -- Text search
  map("n", "<leader>rg", fzf.live_grep, "Live grep")
  map("n", "<leader>rG", fzf.grep, "Grep prompt")
  map("n", "<leader>rw", fzf.grep_cword, "Grep word under cursor")
  map("n", "<leader>rW", fzf.grep_cWORD, "Grep WORD under cursor")
  map("v", "<leader>rg", fzf.grep_visual, "Grep visual selection")

  -- Git
  map("n", "<leader>gs", fzf.git_status, "Git status")
  map("n", "<leader>gc", fzf.git_commits, "Git commits")
  map("n", "<leader>gC", fzf.git_bcommits, "Git buffer commits")
  map("n", "<leader>gb", fzf.git_branches, "Git branches")

  -- LSP (FZF)
  map("n", "<leader>lR", fzf.lsp_references, "LSP references (fzf)")
  map("n", "<leader>lD", fzf.lsp_definitions, "LSP definitions (fzf)")
  map("n", "<leader>lA", fzf.lsp_declarations, "LSP declarations (fzf)")
  map("n", "<leader>lI", fzf.lsp_implementations, "LSP implementations (fzf)")
  map("n", "<leader>lT", fzf.lsp_typedefs, "LSP type definitions (fzf)")
  map("n", "<leader>lS", fzf.lsp_document_symbols, "LSP document symbols")
  map("n", "<leader>lW", fzf.lsp_workspace_symbols, "LSP workspace symbols")
  map("n", "<leader>lK", fzf.lsp_code_actions, "LSP code actions (fzf)")
  map("n", "<leader>le", fzf.diagnostics_document, "Document diagnostics")
  map("n", "<leader>lE", fzf.diagnostics_workspace, "Workspace diagnostics")

  -- Misc
  map("n", "<leader>fh", fzf.help_tags, "Help tags")
  map("n", "<leader>fm", fzf.man_pages, "Man pages")
  map("n", "<leader>fk", fzf.keymaps, "Key mappings")
  map("n", "<leader>fc", fzf.commands, "Commands")
  map("n", "<leader>fC", fzf.command_history, "Command history")
  map("n", "<leader>f:", fzf.search_history, "Search history")
  map("n", "<leader>fq", fzf.quickfix, "Quickfix list")
  map("n", "<leader>fl", fzf.loclist, "Location list")
  map("n", "<leader>fj", fzf.jumps, "Jumps")
  map("n", "<leader>ft", fzf.tabs, "Tabs")

  -- User commands
  vim.api.nvim_create_user_command("Files", fzf.files, {})
  vim.api.nvim_create_user_command("Rg", fzf.live_grep, {})
  vim.api.nvim_create_user_command("Buffers", fzf.buffers, {})
end

-- Minuet
if has.minuet then
  map("n", "<leader>mg", function()
    require("minuet.config").config.provider = "gemini"
    vim.notify("Minuet: Switched to Gemini")
  end, "Minuet: Use Gemini")

  map("n", "<leader>mo", function()
    require("minuet.config").config.provider = "openai_fim_compatible"
    vim.notify("Minuet: Switched to Ollama")
  end, "Minuet: Use Ollama")
end

-- Claude Code
map("n", "<C-c><C-c>", "<cmd>ClaudeCode<CR>", "Toggle Claude Code")
-- Exit terminal mode with Ctrl+\
map("t", "<C-\\>", "<C-\\><C-n>", "Exit terminal mode")

-- LSP
map("n", "<leader>lr", vim.lsp.buf.rename, "Rename")
if has["tiny-code-action"] then
  map("n", "<leader>la", function() require("tiny-code-action").code_action() end, "Code action")
else
  map("n", "<leader>la", vim.lsp.buf.code_action, "Code action")
end
map("n", "<leader>ld", vim.lsp.buf.definition, "Definition")
map("n", "<leader>lD", vim.lsp.buf.declaration, "Declaration")
map("n", "<leader>lt", vim.lsp.buf.type_definition, "Type definition")
map("n", "<leader>li", vim.lsp.buf.implementation, "Implementation")
map("n", "<leader>lh", vim.lsp.buf.hover, "Hover")
map("n", "<leader>ls", vim.lsp.buf.document_symbol, "Document symbols")
map("n", "<leader>lw", vim.lsp.buf.workspace_symbol, "Workspace symbols")
map("n", "<leader>lf", vim.lsp.buf.references, "References")
map("n", "<leader>lc", vim.lsp.buf.signature_help, "Signature help")

-- ============================================================================
-- AUTOCMDS
-- ============================================================================

-- Highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function() vim.hl.on_yank({ timeout = 100 }) end,
})
