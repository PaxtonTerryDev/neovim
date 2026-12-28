-- PLUGINS --
local function pkg(name, url)
    vim.pack.add({ { name = name, src = url } })
end


local function pkg_table(table)
    for name, url in pairs(table) do
        pkg(name, url)
    end
end

local plugins = {
    plenary = "https://github.com/nvim-lua/plenary.nvim",
    telesope_fzf_native = "https://github.com/nvim-telescope/telescope-fzf-native.nvim",
    telescope = "https://github.com/nvim-telescope/telescope.nvim",
    telescope_ui_select = "https://github.com/nvim-telescope/telescope-ui-select.nvim",
    lazydev = "https://github.com/folke/lazydev.nvim",
    lsp_config = "https://github.com/neovim/nvim-lspconfig",
    mini = "https://github.com/nvim-mini/mini.nvim",
    vim_visual_multi = "https://github.com/mg979/vim-visual-multi",
    lazygit = 'https://github.com/kdheepak/lazygit.nvim',
    snacks = 'https://github.com/folke/snacks.nvim',
    flash = 'https://github.com/folke/flash.nvim',
    neo_tree = 'https://github.com/nvim-neo-tree/neo-tree.nvim',
    nui = "https://github.com/MunifTanjim/nui.nvim",
    diffview = "https://github.com/sindrets/diffview.nvim",
    bufferline = "https://github.com/akinsho/bufferline.nvim",
    todo_comments = "https://github.com/folke/todo-comments.nvim",
}

pkg_table(plugins)

-- PLUGINS.MINI --
require("mini.statusline").setup()
require("mini.snippets").setup({
    snippets = {
        require("mini.snippets").gen_loader.from_lang(),
    },
})
require("mini.pairs").setup()
require("mini.surround").setup()
require("mini.completion").setup()
require("mini.splitjoin").setup()
require("mini.icons").setup()
MiniIcons.mock_nvim_web_devicons()

require "telescope".setup({
    pickers = {
        colorscheme = {
            enable_preview = true,
        },
    },
    extensions = {
        ["ui-select"] = {
            require("telescope.themes").get_dropdown {}
        }
    }
})
require("telescope").load_extension("ui-select")
require "lazydev".setup()
local snacks = require("snacks")
-- Uncomment to change config
snacks.setup({
    gh = {},
    picker = {
        sources = {
            gh_issue = {},
            gh_pr = {},
        }
    }
})
require("flash").setup({
    label = {
        rainbow = {
            enabled = false
        }
    }
})
require("neo-tree").setup({
    filesystem = {
        follow_current_file = { enabled = true },
        use_libuv_file_watcher = true,
    },
    window = {
        mappings = {
            ["l"] = "open",
            ["h"] = "close_node",
        },
    },
})
require("diffview").setup()
require("bufferline").setup({
    options = {
        diagnostics = "nvim_lsp",
        always_show_bufferline = false,
        offsets = {
            { filetype = "neo-tree", text = "", separator = true },
        },
    },
})
require("todo-comments").setup()

vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        vim.cmd("Neotree show")
    end,
})

--
-- LSP --
--
vim.lsp.enable({ "lua_ls", "buf_ls" })
vim.lsp.config("ts_ls", {
    root_dir = function(bufnr, on_dir)
        local root = vim.fs.root(bufnr, { "tsconfig.json", "package.json" })
        if root and vim.uv.fs_stat(root .. "/node_modules/typescript/lib/tsserver.js") then
            on_dir(root)
        end
    end,
})
vim.lsp.enable({ "tsc", "ts_ls" })
vim.lsp.enable({ "ols" })
vim.lsp.enable({ "rust_analyzer" })
vim.lsp.enable({ "taplo" })
vim.lsp.enable({ "jsonls" })
vim.lsp.config("json5ls", {
    cmd = { "vscode-json-language-server", "--stdio" },
    filetypes = { "json5" },
    init_options = { provideFormatter = true },
    root_markers = { ".git" },
    settings = { json = { validate = { enable = false } } },
})
vim.lsp.enable({ "json5ls" })
vim.lsp.config("nixd", {
    settings = {
        nixd = {
            formatting = { command = { "nixfmt" } },
        },
    },
})
vim.lsp.enable({ "nixd" })

--
-- COLORSCHEME --
--
local colorschemes = {
    alabaster = "https://github.com/dchinmay2/alabaster.nvim",
    ayu = "https://github.com/shatur/neovim-ayu",
    everforest = "https://github.com/sainnhe/everforest",
    gruber = "https://github.com/blazkowolf/gruber-darker.nvim",
    komau = "https://github.com/ntk148v/komau.vim",
    monoglow = "https://github.com/wnkz/monoglow.nvim",
    silentium = "https://github.com/silentium-theme/silentium.nvim",
    vague = "https://github.com/vague-theme/vague.nvim",
}

pkg_table(colorschemes)

vim.g.everforest_background = "hard"
local silentium = require("silentium")
silentium.setup({ accent = silentium.accents.lavender })

require("vague").setup()

-- COLORSCHEME.PERSIST --
local colorscheme_file = vim.fn.stdpath("data") .. "/colorscheme"

vim.api.nvim_create_autocmd("ColorScheme", {
    callback = function(args)
        local bg = vim.api.nvim_get_hl(0, { name = "Normal", link = false }).bg
        vim.api.nvim_set_hl(0, "NeoTreeWinSeparator", { fg = bg, bg = bg })
        vim.api.nvim_set_hl(0, "NeoTreeVertSplit", { fg = bg, bg = bg })
        vim.fn.writefile({ args.match }, colorscheme_file)
    end,
})

local ok, saved = pcall(vim.fn.readfile, colorscheme_file)
if not (ok and saved[1] and pcall(vim.cmd.colorscheme, saved[1])) then
    vim.cmd.colorscheme("monoglow")
end


--
-- OPTIONS --
--
vim.g.mapleader = " "

-- OPTIONS.EDITOR --
vim.o.number = true
vim.o.wrap = false
vim.o.swapfile = false
vim.o.signcolumn = "yes"
vim.o.fillchars = "eob: "

-- OPTIONS.EDITOR.BORDERS --
vim.o.winborder = "rounded"
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.confirm = true

-- OPTIONS.TABS --
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.expandtab = true


--
-- KEYMAP --
--

-- KEYMAP.ESCAPE --
vim.keymap.set("i", "jk", "<ESC>", { silent = true })
vim.keymap.set("i", "Jk", "<ESC>", { silent = true })
vim.keymap.set("i", "JK", "<ESC>", { silent = true })
vim.keymap.set("i", "kj", "<ESC>", { silent = true })
vim.keymap.set("i", "Kj", "<ESC>", { silent = true })
vim.keymap.set("i", "KJ", "<ESC>", { silent = true })

-- KEYMAP.EDITOR --
vim.keymap.set("n", "<ESC><ESC>", ":noh<CR><C-l>", { desc = "Clear search", silent = true })
vim.keymap.set("n", "f", function() require("flash").jump() end, { desc = "Flash search" })
vim.keymap.set("n", "<leader>e", "<cmd>Neotree toggle<CR>", { desc = "Toggle file tree" })

-- KEYMAP.BUFFERS --
vim.keymap.set("n", "<S-h>", "<cmd>BufferLineCyclePrev<CR>", { desc = "Previous buffer" })
vim.keymap.set("n", "<S-l>", "<cmd>BufferLineCycleNext<CR>", { desc = "Next buffer" })
vim.keymap.set("n", "<leader>bd", function() snacks.bufdelete() end, { desc = "Delete buffer" })
vim.keymap.set("n", "<leader>bo", "<cmd>BufferLineCloseOthers<CR>", { desc = "Delete other buffers" })
vim.keymap.set("n", "<leader>br", "<cmd>BufferLineCloseRight<CR>", { desc = "Delete buffers to the right" })
vim.keymap.set("n", "<leader>bl", "<cmd>BufferLineCloseLeft<CR>", { desc = "Delete buffers to the left" })

-- KEYMAP.WINDOWS --
vim.keymap.set("n", "<leader>wv", "<cmd>vsplit<CR>", { desc = "Vertical split" })
vim.keymap.set("n", "<leader>wh", "<cmd>split<CR>", { desc = "Horizontal split" })
vim.keymap.set("n", "<leader>wd", "<cmd>close<CR>", { desc = "Close current window" })
vim.keymap.set("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
vim.keymap.set("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
vim.keymap.set("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })
vim.keymap.set("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- KEYMAP.QUIT --
vim.keymap.set("n", "<leader>qq", ":qa<CR>", { desc = 'Exit Neovim' })

-- KEYMAP.TELESCOPE --
local telescope = require('telescope.builtin')
vim.keymap.set('n', '<leader><leader>', telescope.find_files, { desc = 'File search' })
vim.keymap.set('n', '<leader>sf', telescope.find_files, { desc = 'File search' })
vim.keymap.set('n', '<leader>sg', telescope.live_grep, { desc = 'Fuzzy search' })
vim.keymap.set('n', '<leader>sb', telescope.buffers, { desc = 'Search buffers' })
vim.keymap.set('n', '<leader>sh', telescope.help_tags, { desc = 'Search help tags' })
vim.keymap.set('n', '<leader>sc', telescope.colorscheme, { desc = 'Search colorschemes' })
vim.keymap.set('n', '<leader>sk', telescope.keymaps, { desc = 'Search keymaps' })

-- KEYMAP.LSP --
vim.keymap.set("n", "<leader>lf", vim.lsp.buf.format, { desc = 'Format current file' })
vim.keymap.set("n", "<leader>la", vim.lsp.buf.code_action, { desc = 'View available code actions' })
vim.keymap.set("n", "<leader>lr", vim.lsp.buf.rename, { desc = 'Rename symbol' })
vim.keymap.set("n", "<leader>ld", vim.diagnostic.open_float, { desc = 'Show line diagnostics' })
vim.keymap.set("n", "gd", telescope.lsp_definitions, { desc = "Go to definition" })
vim.keymap.set("n", "gr", telescope.lsp_references, { desc = "References" })

-- KEYMAP.GIT --
vim.keymap.set('n', '<leader>gg', '<cmd>LazyGit<CR>', { desc = 'Open LazyGit' })
vim.keymap.set('n', '<leader>gp', snacks.picker.gh_pr, { desc = "Open GitHub PR's" })
vim.keymap.set('n', '<leader>gv', function()
    if require("diffview.lib").get_current_view() then
        vim.cmd("DiffviewClose")
    else
        vim.cmd("DiffviewOpen")
    end
end, { desc = 'Toggle Diffview' })
vim.keymap.set('n', '<leader>gh', '<cmd>DiffviewFileHistory %<CR>', { desc = 'Current file history' })
vim.keymap.set('n', '<leader>gH', '<cmd>DiffviewFileHistory<CR>', { desc = 'Branch history' })
