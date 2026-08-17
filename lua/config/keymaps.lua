-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Atalho: ; (ponto e vírgula) ou z
-- Função: Abrir e Fechar o Terminal na parte inferior (Estilo VS Code)

-- 1. No normal mode
vim.keymap.set("n", "<leader>;", function()
  if package.loaded["snacks"] then
    Snacks.terminal(nil, { win = { position = "bottom", height = 0.3 } })
  else
    require("lazyvim.util").terminal(nil, { border = "rounded" })
  end
end, { desc = "Toggle Terminal" })
vim.keymap.set("n", "<leader>z", function()
  if package.loaded["snacks"] then
    Snacks.terminal(nil, { win = { position = "bottom", height = 0.3 } })
  else
    require("lazyvim.util").terminal(nil, { border = "rounded" })
  end
end, { desc = "Toggle Terminal" })

-- 2. No terminal mode (para fechar com o mesmo atalho)
vim.keymap.set("t", "<leader>;", "<cmd>close<cr>", { desc = "Fechar Terminal" })
vim.keymap.set("t", "<leader>z", "<cmd>close<cr>", { desc = "Fechar Terminal" })

-- Atalhos de estilo VS Code para o Neovim (usando Snacks Picker)
-- Salvar arquivo (Ctrl + S)
vim.keymap.set({ "i", "v", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save File" })

-- Buscar Arquivo Rápido (Ctrl + P) - Telescope
vim.keymap.set("n", "<C-p>", function() LazyVim.pick("files")() end, { desc = "Find Files" })

-- Paleta de comandos (Ctrl + Shift + P) - Telescope
vim.keymap.set("n", "<C-S-P>", function() LazyVim.pick("commands")() end, { desc = "Command Palette" })

-- Buscar na página que está visualizando (Ctrl + F) - Telescope
vim.keymap.set("n", "<C-f>", function() LazyVim.pick("lines")() end, { desc = "Find in buffer" })

-- Buscar no projeto inteiro (Ctrl + Shift + F) - Telescope
vim.keymap.set("n", "<C-S-F>", function() LazyVim.pick("live_grep")() end, { desc = "Find in Files" })

-- Telescope (atalhos alternativos com <leader>t)
vim.keymap.set("n", "<leader>tf", function() LazyVim.pick("files")() end, { desc = "Telescope: Find Files" })
vim.keymap.set("n", "<leader>tg", function() LazyVim.pick("live_grep")() end, { desc = "Telescope: Live Grep" })
vim.keymap.set("n", "<leader>tc", function() LazyVim.pick("commands")() end, { desc = "Telescope: Commands" })
vim.keymap.set("n", "<leader>tb", function() LazyVim.pick("buffers")() end, { desc = "Telescope: Buffers" })
vim.keymap.set("n", "<leader>th", function() LazyVim.pick("help_tags")() end, { desc = "Telescope: Help Tags" })

-- Fechar Buffer/Aba (Ctrl + Q)
vim.keymap.set("n", "<C-q>", "<cmd>bdelete<CR>", { desc = "Close Buffer" })

-- Comentários: Alternar comentário na linha (Ctrl + / padrão Neovim ou gc)
vim.keymap.set("n", "<C-/>", "gcc", { desc = "Toggle Comment", remap = true })
vim.keymap.set("x", "<C-/>", "gc", { desc = "Toggle Comment", remap = true })

-- LazyVim
vim.keymap.set("n", "<leader>l", "<cmd>Lazy<CR>", { desc = "LazyVim" })

-- Toggle diagnostic virtual text (hints de erro inline)
local diagnostic_toggle = function()
  local current = vim.diagnostic.config().virtual_text
  vim.diagnostic.config({ virtual_text = not current })
  if not current then
    vim.notify("Diagnostics: ON", vim.log.levels.INFO)
  else
    vim.notify("Diagnostics: OFF", vim.log.levels.WARN)
  end
end
vim.keymap.set("n", "<leader>ud", diagnostic_toggle, { desc = "Toggle Diagnostic Hints" })

-- Mover linhas com Alt (Up/Down) - Similar ao VS Code
vim.keymap.set("n", "<A-Down>", "<cmd>m .+1<cr>==", { desc = "Move Down" })
vim.keymap.set("n", "<A-Up>", "<cmd>m .-2<cr>==", { desc = "Move Up" })
vim.keymap.set("i", "<A-Down>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
vim.keymap.set("i", "<A-Up>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
vim.keymap.set("v", "<A-Down>", ":m '>+1<cr>gv=gv", { desc = "Move Down" })
vim.keymap.set("v", "<A-Up>", ":m '<-2<cr>gv=gv", { desc = "Move Up" })
