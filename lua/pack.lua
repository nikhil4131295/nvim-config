vim.pack.add({
    "https://github.com/bluz71/vim-moonfly-colors",
    "https://github.com/rafamadriz/friendly-snippets",
    { src = "https://github.com/nvim-treesitter/nvim-treesitter", branch = "main" },
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/tpope/vim-fugitive",
   -- "https://github.com/jiaoshijie/undotree",
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/nvim-telescope/telescope.nvim",
    "https://github.com/nvim-lualine/lualine.nvim",
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/goolord/alpha-nvim",
    "https://github.com/catppuccin/nvim",
    "https://github.com/ellisonleao/gruvbox.nvim",
    "https://github.com/folke/tokyonight.nvim", -- TokyoNight
    "https://github.com/tanvirtin/monokai.nvim", -- Monokai Pro / Classic
    "https://github.com/blazkowolf/gruber-darker.nvim", --Gruber Darker
    "https://github.com/rktjmp/lush.nvim",
    "https://github.com/mustardfrog/pinkish_day", -- Pink theme
    --"https://github.com/stevearc/oil.nvim",
    "https://github.com/nvim-tree/nvim-tree.lua",
    "https://github.com/nvim-mini/mini.nvim",
    "https://github.com/windwp/nvim-autopairs",
    "https://github.com/mistricky/codesnap.nvim",
   -- "https://github.com/numToStr/Comment.nvim",
    "https://github.com/akinsho/bufferline.nvim",
})

---- nvim-tree file explorer sidebar ----
require("nvim-tree").setup({
  sync_root_with_cwd = true,
  respect_buf_cwd = true,
  update_focused_file = {
    enable = true,
    update_root = true,
  },
  sort = {
    sorter = "case_sensitive",
  },
  view = {
    width = 30,
    side = "left",
  },
  renderer = {
    group_empty = true,
  },
  filters = {
    dotfiles = false,
  },
})
-- Toggle Sidebar with <leader>e
vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<CR>", { desc = "Toggle NvimTree Sidebar" })
-----------------------------------------------


require("mini.notify").setup({
    -- only show messages
    content = {
        format = function(notif)
            return notif.msg
        end,
    },
})

--- mini cmdline completion ---
require("mini.cmdline").setup({
    autocorrect = { enable = false }
})

--- mini surround ---
require("mini.surround").setup()
-- Default Keymaps
-- | `sa` | Add surrounding or Direct with 'saiw' |
-- | `sd` | Delete surrounding |
-- | `sr` | Replace surrounding |
-- | `sf` | Find surrounding (right) |
-- | `sF` | Find surrounding (left) |
-- | `sh` | Highlight surrounding |
-- | `sn` | Update n_lines |
-- | `l` / `n` | as suffix for prev/next |

--- mini picker ---
local MiniPick = require("mini.pick")
local MiniExtra = require("mini.extra")
MiniPick.setup()
MiniExtra.setup()

-- keymaps
vim.keymap.set("n", "<leader>pf", function() MiniPick.builtin.files() end, { desc = "Mini File Picker" })
vim.keymap.set("n", "<leader>ps", function() MiniPick.builtin.grep({ pattern = vim.fn.expand("<cword>") }) end,
    { desc = "Grep word/Search word" })
vim.keymap.set("n", "<leader>vh", function() MiniPick.builtin.help() end, { desc = "Mini Help" })

vim.keymap.set("n", "<leader>xx", function() MiniExtra.pickers.diagnostic() end, { desc = "Mini Picker Diagnostics" })
vim.keymap.set("n", "<leader>pk", function() MiniExtra.pickers.keymaps() end, { desc = 'Search keymaps' })

--- mini completions ---
require("mini.completion").setup({
    lsp_completion = {
        auto_setup = true,
    }
})

--- mini snippets ---
local MiniSnippets = require("mini.snippets")
MiniSnippets.setup({
    snippets = {
        MiniSnippets.gen_loader.from_lang(), -- loads friendly-snippets
    },
})
MiniSnippets.start_lsp_server({ match = false })

--- mini diff and fugitive ---
local MiniDiff = require("mini.diff")
MiniDiff.setup({
    source = MiniDiff.gen_source.git({ index = false }),
})

vim.keymap.set("n", "<leader>gg", "<cmd>tabnew | Git | only<cr>", { desc = "Fugitive Full Page New Tab" })
vim.keymap.set("n", "<leader>gd", "<cmd>Gvdiffsplit<CR>", { desc = "Git diff split", })


   --- mini indent guide + cursor word highlight ---
   require("mini.indentscope").setup({
       symbol = "│",
       options = { try_as_border = true },
   })

   -- Turn both off in non-code windows (dashboard, tree, help, terminal, etc.)
   vim.api.nvim_create_autocmd("FileType", {
       pattern = { "alpha", "NvimTree", "help", "mason", "fugitive", "qf", "minipick", "terminal" },
       callback = function()
           vim.b.miniindentscope_disable = true
       end,
   })

--- codesnap: turn a code selection into a shareable image ---
require("codesnap").setup({
    snapshot_config = {
        window = {
            mac_window_bar = true,
            margin = { x = 0, y = 0 },
            shadow = { radius = 0, color = "#00000000" },
        },
        code_config = {
            font_family = "JetBrainsMono Nerd Font",
        },
        watermark = { content = "", color = "#00000000" },
        background = "#00000000",
    },
})

vim.keymap.set("x", "<leader>cs", "<Esc><cmd>CodeSnap<CR>",
    { desc = "Code snapshot to clipboard" })
vim.keymap.set("x", "<leader>cx",
    "<Esc><cmd>CodeSnapSave " .. vim.fn.expand("~/Pictures/codesnap.png") .. "<CR>",
    { desc = "Code snapshot to ~/Pictures" })
