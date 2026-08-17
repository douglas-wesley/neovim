-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
--
--
-- Função para gerar o preset de Entidade do Spring Boot nativamente
local function insert_spring_entity()
  local filepath = vim.fn.expand("%:p:h")
  local _, match_start = string.find(filepath, "src/main/java/")

  local package_name = "com.example"
  if match_start then
    local package_path = string.sub(filepath, match_start + 1)
    package_name = string.gsub(package_path, "/", ".")
  end

  local class_name = vim.fn.expand("%:t:r")

  -- Monta o esqueleto completo da Entidade
  local lines = {
    "package " .. package_name .. ";",
    "",
    "import jakarta.persistence.*;",
    "",
    "@Entity",
    '@Table(name = "' .. class_name:lower() .. 's")',
    "public class " .. class_name .. " {",
    "",
    "    @Id",
    "    @GeneratedValue(strategy = GenerationType.IDENTITY)",
    "    private Long id;",
    "",
    "}",
  }

  -- Substitui o conteúdo do arquivo em branco pelo preset
  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
  -- Coloca o cursor logo abaixo do 'private Long id;' para você continuar programando
  vim.api.nvim_win_set_cursor(0, { 12, 4 })
end

-- Cria um comando amigável no Neovim
vim.api.nvim_create_user_command("JEntity", insert_spring_entity, {})

-- =========================================================================
-- FUNÇÃO AUXILIAR (Gera o Package e o Nome da Classe automaticamente)
-- =========================================================================
local function get_java_meta()
  local filepath = vim.fn.expand("%:p:h")
  local _, match_start = string.find(filepath, "src/main/java/")

  local package_name = "com.example"
  if match_start then
    local package_path = string.sub(filepath, match_start + 1)
    package_name = string.gsub(package_path, "/", ".")
  end

  local class_name = vim.fn.expand("%:t:r")
  return package_name, class_name
end

-- =========================================================================
-- 1. CONTEXTO: CLASSE JAVA PADRÃO (Sem Spring)
-- =========================================================================
vim.api.nvim_create_user_command("JClass", function()
  local pkg, cls = get_java_meta()
  local lines = {
    "package " .. pkg .. ";",
    "",
    "public class " .. cls .. " {",
    "    ",
    "}",
  }
  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
  vim.api.nvim_win_set_cursor(0, { 4, 4 }) -- Cursor dentro da classe
end, {})

-- =========================================================================
-- 2. CONTEXTO: SPRING REPOSITORY (Interface)
-- =========================================================================
vim.api.nvim_create_user_command("JRepository", function()
  local pkg, cls = get_java_meta()
  -- Remove o "Repository" do nome para adivinhar a Entidade (ex: UsuarioRepository -> Usuario)
  local entity_guess = cls:gsub("Repository$", "")

  local lines = {
    "package " .. pkg .. ";",
    "",
    "import org.springframework.data.jpa.repository.JpaRepository;",
    "import org.springframework.stereotype.Repository;",
    "",
    "@Repository",
    "public interface " .. cls .. " extends JpaRepository<" .. entity_guess .. ", Long> {",
    "    ",
    "}",
  }
  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
  vim.api.nvim_win_set_cursor(0, { 8, 4 }) -- Cursor pronto para métodos customizados
end, {})

-- =========================================================================
-- 3. CONTEXTO: SPRING CONTROLLER (REST API)
-- =========================================================================
vim.api.nvim_create_user_command("JController", function()
  local pkg, cls = get_java_meta()
  -- Cria uma rota padrão baseada no nome (ex: UsuarioController -> /usuarios)
  local route_guess = cls:gsub("Controller$", ""):lower() .. "s"

  local lines = {
    "package " .. pkg .. ";",
    "",
    "import org.springframework.web.bind.annotation.*;",
    "",
    "@RestController",
    '@RequestMapping("/' .. route_guess .. '")',
    "public class " .. cls .. " {",
    "    ",
    "}",
  }
  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
  vim.api.nvim_win_set_cursor(0, { 8, 4 })
end, {})

-- =========================================================================
-- 4. CONTEXTO: SPRING SERVICE (REST API)
-- =========================================================================
vim.api.nvim_create_user_command("JService", function()
  local pkg, cls = get_java_meta()

  local lines = {
    "package " .. pkg .. ";",
    "",
    "import org.springframework.stereotype.Service;",
    "",
    "@Service",
    "public class " .. cls .. " {",
    "    ",
    "}",
  }
  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
  vim.api.nvim_win_set_cursor(0, { 8, 4 })
end, {})

-- =========================================================================
-- 5. CONTEXTO: ENUMS
-- =========================================================================

vim.api.nvim_create_user_command("JEnums", function()
  local pkg, cls = get_java_meta()

  local lines = {
    "package " .. pkg .. ";",
    "",
    "public enum " .. cls .. " {",
    "    ; // Adicione os valores do enum aqui",
    "}",
  }
  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
  vim.api.nvim_win_set_cursor(0, { 4, 4 })
end, {})

-- =========================================================================
-- 6. CONTEXTO: DTO (Data Transfer Object)
-- ========================================================================
vim.api.nvim_create_user_command("JDTO", function()
  local pkg, cls = get_java_meta()

  local lines = {
    "package " .. pkg .. ";",
    "",
    "public class " .. cls .. " {",
    "    // Adicione os campos do DTO aqui",
    "}",
  }
  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
  vim.api.nvim_win_set_cursor(0, { 4, 4 })
end, {})

-- =========================================================================
-- 7. CONTEXTO: SPRING CONFIGURATION (Classe de Configuração)
-- ========================================================================
vim.api.nvim_create_user_command("JConfig", function()
  local pkg, cls = get_java_meta()

  local lines = {
    "package " .. pkg .. ";",
    "",
    "import org.springframework.context.annotation.Configuration;",
    "",
    "@Configuration",
    "public class " .. cls .. " {",
    "    // Adicione os métodos de configuração aqui",
    "}",
  }
  vim.api.nvim_buf_set_lines(0, 0, -1, false, lines)
  vim.api.nvim_win_set_cursor(0, { 7, 4 })
end, {})
