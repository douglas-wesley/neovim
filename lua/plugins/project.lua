return {
  {
    "ahmedkhalf/project.nvim",
    event = "VeryLazy",
    keys = {
      { "<leader>fp", "<cmd>Telescope projects<CR>", desc = "Projects" },
    },
    opts = {
      -- Métodos de detecção: "pattern" (baseado em padrões) e/ou "lsp"
      detection_methods = { "pattern", "lsp" },

      -- Padrões que indicam a raiz de um projeto
      patterns = {
        -- Universal
        ".git",
        ".hg",
        ".svn",
        "_darcs",

        -- Java
        "pom.xml", -- Maven
        "build.gradle", -- Gradle
        "settings.gradle",
        ".classpath", -- Eclipse
        "mvnw", -- Maven Wrapper
        "gradlew", -- Gradle Wrapper

        -- Python
        "requirements.txt",
        "setup.py",
        "pyproject.toml", -- Poetry, PDM
        "Pipfile", -- Pipenv
        ".venv", -- Virtual environment (diretório)
        "pyrightconfig.json",

        -- C / C++
        "Makefile",
        "CMakeLists.txt",
        "configure", -- Autotools
        "compile_commands.json",

        -- Go
        "go.mod",
        "go.sum",
        "Gopkg.toml", -- Dep (antigo)

        -- Node.js / JavaScript / TypeScript
        "package.json",
        "yarn.lock",
        "pnpm-lock.yaml",
        "tsconfig.json",
        ".eslintrc.js",
        "vite.config.js",

        -- Ruby
        "Gemfile",
        "Rakefile",
        "*.gemspec",
        "config.ru",
      },

      -- Diretórios a serem ignorados (não serão considerados projetos)
      exclude_dirs = {
        "~/.config/nvim", -- seu diretório de configuração do Neovim
        "~/.local/share/nvim",
        "~/Downloads",
        -- adicione outros caminhos que não devem ser tratados como projeto
      },

      -- Se deve mudar o diretório global ou apenas na aba atual
      scope_chdir = "global", -- "global" (padrão) ou "tab"

      -- Não mostrar mensagens ao mudar de diretório
      silent_chdir = true,

      -- Se true, você precisa adicionar projetos manualmente (não recomendado)
      manual_mode = false,
    },
    config = function(_, opts)
      require("project_nvim").setup(opts)
      -- Integração com Telescope para listar projetos
      local ok, telescope = pcall(require, "telescope")
      if ok then
        telescope.load_extension("projects")
      end
    end,
  },
}
