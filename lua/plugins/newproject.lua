local M = {}

local TEMPLATE_DIR_MAP = {
  go = "Go",
  python = "Python",
  fastapi = "Web",
  java = "Java",
  c = "C",
  web = "Web",
}

M.run = function()
  local script_dir = vim.fn.expand("~/.local/bin")
  local scripts = vim.fn.globpath(script_dir, "new-*", false, true)

  if #scripts == 0 then
    vim.notify("Nenhum template encontrado em ~/.local/bin/new-*", vim.log.levels.ERROR)
    return
  end

  local templates = {}
  for _, s in ipairs(scripts) do
    local name = vim.fn.fnamemodify(s, ":t"):gsub("^new%-", "")
    table.insert(templates, { name = name, path = s })
  end

  local items = vim.tbl_map(function(t) return t.name end, templates)
  vim.ui.select(items, { prompt = "Tipo de projeto:" }, function(choice)
    if not choice then return end

    vim.ui.input({ prompt = "Nome do projeto: " }, function(proj_name)
      if not proj_name or proj_name == "" then return end

      local script = vim.fn.expand("~/.local/bin/new-" .. choice)
      local cmd = script .. " " .. vim.fn.shellescape(proj_name)
      vim.fn.system(cmd)

      if vim.v.shell_error ~= 0 then
        vim.notify("Erro ao criar projeto", vim.log.levels.ERROR)
        return
      end

      local project_dir
      if vim.startswith(proj_name, "/") then
        project_dir = proj_name
      else
        local category = TEMPLATE_DIR_MAP[choice] or vim.fn.toupper(choice:sub(1, 1)) .. choice:sub(2)
        project_dir = vim.fn.expand("~/Dev/" .. category .. "/" .. proj_name)
      end

      if vim.fn.isdirectory(project_dir) == 1 then
        vim.cmd("cd " .. vim.fn.fnameescape(project_dir))
        vim.cmd("e .")
        vim.notify("Projeto criado: " .. project_dir, vim.log.levels.INFO)
      end
    end)
  end)
end

return {
  name = "newproject",
  dir = vim.fn.stdpath("config"),
  init = function()
    vim.api.nvim_create_user_command("NewProject", M.run, {})
  end,
  keys = {
    { "<leader>np", "<cmd>NewProject<CR>", desc = "New Project" },
  },
}
