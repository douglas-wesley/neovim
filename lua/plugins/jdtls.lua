-- lua/plugins/jdtls.lua
return {
  "mfussenegger/nvim-jdtls",
  ft = "java",
  config = function()
    local jdtls = require("jdtls")
    local mason = vim.fn.stdpath("data") .. "/mason/packages/jdtls"

    jdtls.start_or_attach({
      cmd = { mason .. "/bin/jdtls" },
      root_dir = jdtls.setup.find_root({ "pom.xml", "build.gradle", ".git" }),
      on_attach = function(client, bufnr)
        LazyVim.lsp.on_attach(client, bufnr)
      end,
      capabilities = LazyVim.lsp.capabilities(),
    })
  end,
}
