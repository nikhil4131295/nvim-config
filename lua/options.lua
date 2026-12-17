local opt = vim.opt

vim.g.netrw_banner = 0;

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Tabs & Indentation (4 spaces for C++)
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.autoindent = true

opt.smartindent = true
opt.inccommand = "split"

-- Search & Appearance
opt.showmode = false
opt.smartcase = true
opt.ignorecase = true
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.guicursor = ""
opt.scrolloff = 8
opt.fillchars = { eob = " " } -- hide the ~ on empty lines
vim.o.winborder = "rounded"   -- rounded borders on all floating windows

-- Split Directions
opt.splitbelow = true
opt.splitright = true

-- Clipboard & Mouse
opt.clipboard = "unnamedplus"
opt.mouse = "a"

-- Others
opt.swapfile = false
opt.backup = false
opt.undodir = vim.fn.stdpath("data") .. "/undodir"
opt.undofile = true

vim.opt.completeopt = "menuone,noselect,fuzzy,nosort"
opt.isfname:append("@-@")

opt.cmdheight = 0

vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking (copying) text",
    callback = function()
            local highlight = vim.hl.hl_op or vim.hl.on_yank
    highlight()
    end,
})

-- Modern UI & Window Polish
vim.o.winborder = "rounded"
vim.opt.fillchars = { eob = " " }
vim.opt.inccommand = "split"


-- Enable line wrapping so long code lines wrap instead of shifting the screen
vim.opt.wrap = true
vim.opt.sidescroll = 0
vim.opt.sidescrolloff = 0

-- Disable trackpad horizontal scroll keys (ScrollWheelRight / ScrollWheelLeft)
vim.keymap.set({ "n", "v", "i" }, "<ScrollWheelRight>", "<Nop>", { silent = true })
vim.keymap.set({ "n", "v", "i" }, "<ScrollWheelLeft>", "<Nop>", { silent = true })


-- Disable unused language providers (silences :checkhealth warnings)
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
