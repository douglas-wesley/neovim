return {
  {
    "folke/snacks.nvim",
    opts = {
      picker = {
        layout = {
          width = 0.7,
          height = 0.6,
          position = "center",
          backdrop = 0.5,
          box = "horizontal",
        },
        sources = {
          files = {
            hidden = false,
          },
        },
      },
      explorer = {
        enabled = true,
        layout = {
          cycle = false,
        },
        sources = {
          {
            pane = 1,
            source = "filesystem",
            cwd = function()
              return vim.fn.getcwd()
            end,
          },
        },
        filesystem = {
          hidden = false,
          follow_file = true,
          git_status = true,
          git_ignore = false,
          groups = {
            items = true,
          },
          keys = {
            ["<cr>"] = "open",
            ["o"] = "open",
            ["O"] = "open_split",
            ["s"] = "open_vsplit",
            ["t"] = "open_tab",
            ["<C-t>"] = "open_tab",
            ["i"] = "inspect",
            ["r"] = "rename",
            ["m"] = function(node)
              local path = node and node.file
              if not path then
                return
              end
              vim.ui.input({ prompt = "Move to: ", default = path }, function(dest)
                if not dest or dest == "" or dest == path then
                  return
                end
                local ok, err = vim.uv.fs_rename(path, dest)
                if not ok then
                  vim.notify("Erro ao mover: " .. tostring(err), vim.log.levels.ERROR)
                else
                  vim.notify("Arquivo movido com sucesso!", vim.log.levels.INFO)
                end
              end)
            end,
            ["d"] = "delete",
            ["a"] = "create",
            ["c"] = "copy",
            ["y"] = "copy_name",
            ["Y"] = "copy_path",
            ["f"] = "filter",
            ["gf"] = "toggle_hidden",
            ["gy"] = "copy_path",
            ["."] = "toggle_hidden",
            ["H"] = "toggle_hidden",
            ["<bs>"] = "back",
            ["<C-c>"] = "close",
            ["<esc>"] = "close",
            ["e"] = "focus_sources",
            ["<Tab>"] = "next_source",
            ["<S-Tab>"] = "prev_source",
          },
        },
      },
    },
  },
}
