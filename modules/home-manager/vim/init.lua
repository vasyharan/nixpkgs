-- set <space> as the leader
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- {{{ clipboard
local is_ssh = os.getenv("SSH_CLIENT") ~= nil or os.getenv("SSH_TTY") ~= nil
if is_ssh then
  -- Over SSH: Force Neovim to use its built-in OSC 52 clipboard provider
  vim.g.clipboard = {
    name = 'OSC 52',
    copy = {
      ['+'] = require('vim.ui.clipboard.osc52').copy('+'),
      ['*'] = require('vim.ui.clipboard.osc52').copy('*'),
    },
    paste = {
      ['+'] = require('vim.ui.clipboard.osc52').paste('+'),
      ['*'] = require('vim.ui.clipboard.osc52').paste('*'),
    },
  }
else
  -- Locally: Let Neovim automatically detect your system clipboard tools
  -- (Do not override vim.g.clipboard, just let it do its default thing)
end
-- }}}

-- {{{ options
vim.opt.encoding = "utf-8"
vim.opt.number = true                                 -- show line numbers
vim.opt.relativenumber = true
vim.opt.linebreak = true                              -- break lines at word (requires Wrap lines)
vim.opt.showbreak = "+++"                             -- wrap-broken line prefix
vim.opt.showmatch = true                              -- Highlight matching brace
vim.opt.textwidth = 100                               -- line wrap (number of cols)
vim.opt.visualbell = true                             -- Use visual bell (no beeping)
vim.opt.directory:remove('.')                         -- don't store swapfiles in the current directory
vim.opt.hlsearch = true                               -- hightlight search
vim.opt.smartcase = true                              -- case-sensitive search if any caps
vim.opt.ignorecase = true                             -- case-insensitive search
vim.opt.incsearch = true                              -- search as you type
vim.opt.laststatus = 3                                -- global statusline
vim.opt.scrolloff = 3                                 -- show context above/below cursorline
vim.opt.expandtab = true                              -- expand tabs to spaces
vim.opt.shiftwidth=2                                  -- normal mode indentation commands use 2 spaces
vim.opt.smartindent = true                            -- Enable smart-indent
vim.opt.autoindent = true                             -- auto-indent new lines
vim.opt.smarttab = true                               -- Enable smart-tabs
vim.opt.softtabstop = 2                               -- insert mode tab and backspace use 2 spaces
vim.opt.tabstop = 2                                   -- actual tabs occupy 2 characters

-- "# Advanced
vim.opt.ruler = true                                  -- show where you
vim.opt.list = true                                   -- show trailing whitespace
vim.opt.listchars = {
  tab = '▸ ',                                         -- shows for tabs (must be 2 characters)
  trail = '▫',                                        -- shows for trailing spaces
  nbsp = '␣',                                         -- shows for non-breaking spaces
  -- eol = '↲',                                       -- shows at the end of each line
  extends = '›',                                      -- shows when lines extend off-screen right
  precedes = '‹',                                     -- shows when lines extend off-screen left
}

-- vim.opt.undolevels = 1000                          -- Number of undo levels
vim.opt.backspace = { "indent", "eol", "start" }
vim.opt.autoread = true                               -- reload files when changed on disk
vim.opt.autowrite = true                              -- auto write on make
vim.opt.wildmenu = true
vim.opt.wildmode= "longest:full,full"
vim.opt.wildoptions = { "pum", "fuzzy" }
-- vim.opt.wildignore = {"log", "node_modules", "target", "tmp", "dist"}
vim.opt.hidden = true                                 -- hidden buffers are the shit!
vim.opt.inccommand = "nosplit"                        -- preview inc command results
vim.opt.signcolumn = "auto"
vim.opt.viewoptions:remove({"options", "curdir"})
vim.opt.shortmess:append("ca")
vim.opt.modeline = true
vim.opt.modelines = 5
vim.opt.updatetime = 250
vim.opt.backupcopy = "yes"
vim.opt.tags = {"./.git/tags", ".tags"}

vim.opt.termguicolors = true
vim.opt.winblend = 0
vim.opt.pumblend = 0

-- }}}

-- {{{ keymap
local function keymap(key) -- {{{
  -- get the extra options
  -- local opts = {noremap = true}
  local opts = {}
  for i, v in pairs(key) do
    if type(i) == 'string' then opts[i] = v end
  end

  -- basic support for buffer-scoped keybindings
  local buffer = opts.buffer
  opts.buffer = nil

  if buffer then
    if type(buffer) == 'boolean' then
      vim.api.nvim_buf_set_keymap(0, key[1], key[2], key[3], opts)
    else
      vim.api.nvim_buf_set_keymap(buffer, key[1], key[2], key[3], opts)
    end
  else
    vim.api.nvim_set_keymap(key[1], key[2], key[3], opts)
  end
end -- }}}

keymap { 't', '<esc>', "<C-\\><C-n>", noremap = true }

keymap { 'n', 'vv', '<cmd>vertical split<cr>' }
keymap { 'n', 'vs', '<cmd>split<cr>' }

vim.keymap.set("n", "<leader>w", "<cmd>w<cr>", { desc = "[W]rite buffer" })
vim.keymap.set("n", "<leader>W", "<cmd>w<cr>", { desc = "[W]rite all buffers" })
-- }}}

-- {{{ colortheme
require("gruvbox").setup()
vim.cmd.colorscheme("gruvbox")
--- }}}
-- {{{ lualine
local lualine = require('lualine')

modemap = {
  ['n']    = 'No',
  ['nt']    = 'Nt',
  ['no']   = 'O-PENDING',
  ['nov']  = 'O-PENDING',
  ['noV']  = 'O-PENDING',
  ['no'] = 'O-PENDING',
  ['niI']  = 'No',
  ['niR']  = 'No',
  ['niV']  = 'No',
  ['v']    = 'Vv',
  ['V']    = 'VL',
  ['']   = 'Vb',
  ['s']    = 'Ss',
  ['S']    = 'SL',
  ['']   = 'Sb',
  ['i']    = 'In',
  ['ic']   = 'In',
  ['ix']   = 'In',
  ['R']    = 'Re',
  ['Rc']   = 'Re',
  ['Rv']   = 'V-REPLACE',
  ['Rx']   = 'Re',
  ['c']    = 'Cm',
  ['cv']   = 'EX',
  ['ce']   = 'EX',
  ['r']    = 'Re',
  ['rm']   = 'MORE',
  ['r?']   = 'CONFIRM',
  ['!']    = 'Sh',
  ['t']    = 'Tr',
}

function mode()
    local mode_code = vim.api.nvim_get_mode().mode
    local mode_str = modemap[mode_code]
    if mode_str == nil then return mode_code end
    return mode_str
end

lualine.setup {
  options = {
    icons_enabled = true,
    theme = 'auto',
    section_separators = {'', ''},
    component_separators = {'', ''},
    disabled_filetypes = {}
  },
  sections = {
    lualine_a = { mode },
    lualine_b = {'branch'},
    lualine_c = {'filename'},
    lualine_x = {
      {
        'diagnostics',
        sources = {"nvim_diagnostic"},
        symbols = {error = ' ', warn = ' ', info = ' ', hint = ' '}
      },
      'encoding',
      'filetype'
    },
    lualine_y = {'progress'},
    lualine_z = {'location'}
  },
  inactive_sections = {
    lualine_a = {},
    lualine_b = {},
    lualine_c = {'filename'},
    lualine_x = {'location'},
    lualine_y = {},
    lualine_z = {}
  },
  tabline = {},
  extensions = {'fugitive', 'nvim-tree', 'quickfix'}
}
-- }}}
-- {{{ snacks
require("snacks").setup({
  bigfile = {},
  bufdelete = {},
  input = {},
  notifier = {
    top_down = false,
    margin = { top = 1, right = 1, bottom = 1 },
  },
  ---@type snacks.picker.Config
  picker = {
    ui_select = false,
    main = {
      file = false,
    },
    layout = {
      preset = "ivy",
    },
    sources = {
      explorer = {
        win = {
          list = {
            keys = {
              ["y"] = "yank_relative_cwd",
              ["Y"] = "yank_filename",
            },
          },
        },
        actions = {
          yank_relative_cwd = function(_picker, item)
            if item and item.file then
              local rel_path = vim.fn.fnamemodify(item.file, ":.")
              vim.fn.setreg("+", rel_path)
              vim.notify("Copied relative filename: " .. rel_path)
            end
          end,
          yank_filename = function(_picker, item)
            if item and item.file then
              local filename = vim.fn.fnamemodify(item.file, ":t")
              vim.fn.setreg("+", filename)
              vim.notify("Copied filename: " .. filename)
            end
          end,
        },
      },
    },
    win = {
      input = {
        keys = {
          -- 1. Make <C-g> drop from insert mode into normal mode
          ["<C-g>"] = { function() vim.cmd("stopinsert") end, mode = { "i" }, },
          -- 2. Make <Esc> completely close/cancel the picker window instantly
          ["<Esc>"] = { "close", mode = { "n", "i" } },
        },
      },
    },
  },
})
require("snacks.notifier")

vim.keymap.set("n", ",:", "<CMD>lua Snacks.picker.command_history()<CR>", { desc = "Command History" })
vim.keymap.set("n", ",f", "<CMD>lua Snacks.picker.files()<CR>", { desc = "[F]ind [f]iles" })
vim.keymap.set("n", ",b", "<CMD>lua Snacks.picker.buffers()<CR>", { desc = "[F]ind [b]uffer" })
vim.keymap.set("n", ",h", "<CMD>lua Snacks.picker.help()<CR>", { desc = "[F]ind in [h]elp" })
vim.keymap.set("n", ",d", "<CMD>lua Snacks.picker.diagnostics()<CR>", { desc = "[F]ind [d]iagnostics" })
vim.keymap.set("n", ",r", "<CMD>lua Snacks.picker.recent()<CR>", { desc = "[F]ind [r]ecent files" })
vim.keymap.set("n", ",c", "<CMD>lua Snacks.picker.commands()<CR>", { desc = "[F]ind [c]ommand" })
vim.keymap.set("n", ",k", "<CMD>lua Snacks.picker.keymaps()<CR>", { desc = "[F]ind [k]eymap" })
vim.keymap.set("n", ",g", "<CMD>lua Snacks.picker.grep()<CR>", { desc = "[F]ind by live[g]rep" })

vim.keymap.set("n", "<leader>q", "<cmd>lua Snacks.bufdelete()<cr>", { desc = "Unload buffer" })
vim.keymap.set("n", "<leader>/", "<CMD>lua Snacks.picker.lines()<CR>", { desc = "[/] Search buffer" })

-- vim.keymap.set("n", "<leader>eE", "<CMD>lua Snacks.picker.explorer()<CR>", { desc = "[E]xplorer file" })
vim.keymap.set("n", "<leader>ee", function() Snacks.explorer({ follow_file = true }) end, { desc = "[E]xplorer toggle" })

-- }}}
-- {{{ lsp
-- Enable the following language servers
vim.lsp.config.basedpyright = {
  settings = {
    basedpyright = {
      analysis = {
        typeCheckingMode = "standard", -- Options: "off", "basic", "standard", "all"
        diagnosticMode = "openFilesOnly", -- Options: "openFilesOnly", "workspace"
      },
    },
  },
}

vim.lsp.config.terraformls = {
  capabilities = {
    textDocument = {
      semanticTokens = vim.NIL, -- Explicitly tells the LS we don't handle them
    },
  },
  -- on_attach = function(_, bufnr)
  --   vim.lsp.codelens.enable(true, { bufnr = bufnr })
  --   client.server_capabilities.semanticTokensProvider = nil
  -- end,
}

vim.lsp.enable({
  -- go
  'gopls',
  -- python
  'basedpyright',
  'ruff',
  -- typescript
  'vtsls',
  -- rust
  'rust_analyzer',
  -- terraform
  'terraformls',
})

require('fidget').setup({})

vim.api.nvim_create_autocmd('LspAttach', {
  group = vim.api.nvim_create_augroup('kickstart-lsp-attach', { clear = true }),
  callback = function(event)
    -- helper function for setting up buffer-local keymaps
    local nmap = function(keys, func, desc)
      vim.keymap.set("n", keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
    end

    nmap("gd", Snacks.picker.lsp_definitions, "[G]oto [D]efinition")
    nmap("gi", Snacks.picker.lsp_implementations, "[G]oto [I]mplementation")
    nmap("grr", Snacks.picker.lsp_references, "[G]oto [R]eferences")
    nmap("gD", Snacks.picker.lsp_declarations, "[G]oto [D]eclaration")
    nmap("gy", Snacks.picker.lsp_type_definitions, "T[y]pe definition")

    nmap("ge", vim.diagnostic.open_float, "Show [e]rror")
    nmap('grn', vim.lsp.buf.rename, '[R]e[n]ame')
    nmap('gra', vim.lsp.buf.code_action, '[G]oto Code [A]ction', { 'n', 'x' })

    -- The following two autocommands are used to highlight references of the
    -- word under your cursor when your cursor rests there for a little while.
    --    See `:help CursorHold` for information about when this is executed
    --
    -- When you move your cursor, the highlights will be cleared (the second autocommand).
    local client = vim.lsp.get_client_by_id(event.data.client_id)
    if client and client:supports_method('textDocument/documentHighlight', event.buf) then
      local highlight_augroup = vim.api.nvim_create_augroup('kickstart-lsp-highlight', { clear = false })
      vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
        buffer = event.buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.document_highlight,
      })

      vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
        buffer = event.buf,
        group = highlight_augroup,
        callback = vim.lsp.buf.clear_references,
      })

      vim.api.nvim_create_autocmd('LspDetach', {
        group = vim.api.nvim_create_augroup('kickstart-lsp-detach', { clear = true }),
        callback = function(event2)
          vim.lsp.buf.clear_references()
          vim.api.nvim_clear_autocmds { group = 'kickstart-lsp-highlight', buffer = event2.buf }
        end,
      })
    end

    -- The following code creates a keymap to toggle inlay hints in your
    -- code, if the language server you are using supports them
    --
    -- This may be unwanted, since they displace some of your code
    if client and client:supports_method('textDocument/inlayHint', event.buf) then
      nmap('gH', function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf }) end, '[T]oggle Inlay [H]ints')
    end
  end,
})

-- keymap { 'n', 'gd', "<cmd>lua require'telescope.builtin'.lsp_definitions()<cr>" }
-- keymap { 'n', 'gD', '<cmd>lua vim.lsp.buf.()<cr>', silent=true }
-- keymap { 'n', 'K', '<cmd>lua vim.lsp.buf.hover()<cr>', silent = true }
-- keymap { 'i', '<C-k>', '<cmd>lua vim.lsp.buf.signature_help()<cr>', silent = true }
-- keymap { 'n', 'gi', "<cmd>lua require'telescope.builtin'.lsp_implementations()<cr>" }
-- keymap { 'n', 'gR', '<cmd>lua vim.lsp.buf.rename()<cr>', silent = true }
-- keymap { 'n', 'g.', '<cmd>lua vim.lsp.buf.code_action()<cr>', silent = true }
-- keymap { 'n', 'gr', "<cmd>lua require'telescope.builtin'.lsp_references()<cr>", silent = true }
-- keymap { 'n', 'ge', '<cmd>lua vim.diagnostic.open_float()<cr>', silent = true }
-- keymap { 'n', '[e', '<cmd>lua vim.diagnostic.goto_prev()<CR>', silent = true }
-- keymap { 'n', ']e', '<cmd>lua vim.diagnostic.goto_next()<CR>', silent = true }
-- keymap { 'n', '<space>F', '<cmd>lua vim.lsp.buf.formatting()<CR>', silent = true }

-- }}}
-- {{{ blink.cmp
require("blink.cmp").setup({
  keymap = { preset = "default" },
  cmdline = {
    -- This seems to mess up completeopt=noselect
    enabled = false,
  },
  completion = { documentation = { auto_show = true } },
  sources = {
    default = { "lsp", "path", "snippets", "buffer" },
  },
  -- Avoid downloading a binary for fuzzy matching
  fuzzy = { implementation = "lua" },
})
-- }}}
-- {{{ conform
require("conform").setup({
  formatters_by_ft = {
    javascript = { "prettierd" },
    typescript = { "prettierd" },
    javascriptreact = { "prettierd" },
    typescriptreact = { "prettierd" },
    html = { "prettierd" },
    json = { "prettierd" },
    jsonc = { "prettierd" },
    graphql = { "prettierd" },
    go = { "gofmt" },
    lua = { "stylua" },
    bzl = { "buildifier" },
  },
  default_format_opts = {
    lsp_format = "fallback",
  },
  format_after_save = {},
})
-- }}}
-- {{{ which-key
local wk = require("which-key")
wk.setup({
  preset = "helix",
  icons = {
    mappings = false,
  },
})
wk.add({
  { "<leader>e", group = "Explorer" },
  { "<leader>f", group = "Fuzzy find" },
})
-- }}}
-- {{{ easy-align
vim.keymap.set("n", "<leader>=", "<Plug>(EasyAlign)", { desc = "Easy Align (Motion)" })
vim.keymap.set("x", "<leader>=", "<Plug>(EasyAlign)", { desc = "Easy Align" })
-- }}}

-- vim: set foldmethod=marker:
