-- always set leader first!
vim.keymap.set("n", "<Space>", "<Nop>", { silent = true })
vim.g.mapleader = " "

-- essential imports 
require("options")
require("mappings")
require("diagnostics")
require("autocommands")
require("pluginmgr")
