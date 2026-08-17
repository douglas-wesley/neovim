# Guia Definitivo do Neovim — LazyVim + Snacks

> Manual completo para uso diário de código. Do básico ao avançado.

---

## Índice

1. [Os 4 Modos do Neovim](#1-os-4-modos-do-neovim)
2. [Movimentação Essencial](#2-movimentação-essencial)
3. [Edição e Manipulação de Texto](#3-edição-e-manipulação-de-texto)
4. [Indentação e Formatação](#4-indentação-e-formatação)
5. [Busca e Navegação de Arquivos](#5-busca-e-navegação-de-arquivos)
6. [Explorer (Snacks Explorer)](#6-explorer-snacks-explorer)
7. [Terminal Integrado](#7-terminal-integrado)
8. [Harpoon — Navegação Rápida](#8-harpoon--navegação-rápida)
9. [LSP — Inteligência de Código](#9-lsp--inteligência-de-código)
10. [Telescope — Buscas Avançadas](#10-telescope--buscas-avançadas)
11. [Atalhos Customizados (VS Code Style)](#11-atalhos-customizados-vs-code-style)
12. [Comandos Essenciais](#12-comandos-essenciais)
13. [Janelas e Splits](#13-janelas-e-splits)
14. [Abas (Tabs)](#14-abas-tabs)
15. [Dicas de Produtividade](#15-dicas-de-produtividade)
16. [Troubleshooting](#16-troubleshooting)

---

## 1. Os 4 Modos do Neovim

O Neovim funciona por modos. Você não usa o mouse — você usa comandos.

| Modo         | Tecla para entrar                           | Função                                                    |
| ------------ | ------------------------------------------- | --------------------------------------------------------- |
| **Normal**   | `Esc`                                       | Modo padrão. Para navegar, copiar, deletar, dar comandos. |
| **Inserção** | `i`                                         | Para digitar texto como num editor comum.                 |
| **Visual**   | `v` (char) / `V` (linha) / `Ctrl+v` (bloco) | Para selecionar texto.                                    |
| **Comando**  | `:`                                         | Para digitar comandos como `:w`, `:q`, `:Lazy`.           |

> **Regra de ouro:** Se não sabe onde está, pressione `Esc` até voltar ao modo Normal.

---

## 2. Movimentação Essencial

### Navegação Básica

| Tecla           | Ação                                                       |
| --------------- | ---------------------------------------------------------- |
| `h` `j` `k` `l` | Esquerda, Baixo, Cima, Direita                             |
| `w`             | Pula para o início da próxima palavra                      |
| `W`             | Pula para o início da próxima palavra (ignora pontuação)   |
| `b`             | Volta para o início da palavra anterior                    |
| `B`             | Volta para o início da palavra anterior (ignora pontuação) |
| `e`             | Vai para o fim da próxima palavra                          |
| `0`             | Início da linha                                            |
| `^`             | Primeiro caractere não-espaço da linha                     |
| `$`             | Fim da linha                                               |

### Navegação por Arquivo

| Tecla    | Ação                                                |
| -------- | --------------------------------------------------- |
| `gg`     | Início do arquivo                                   |
| `G`      | Fim do arquivo                                      |
| `50gg`   | Vai para a linha 50                                 |
| `Ctrl+d` | Desce meia tela                                     |
| `Ctrl+u` | Sobe meia tela                                      |
| `Ctrl+f` | Desce uma tela inteira (forward)                    |
| `Ctrl+b` | Sobe uma tela inteira (backward)                    |
| `%`      | Pula para o parêntese/colchete/chave correspondente |

### Busca Rápida na Linha

| Tecla     | Ação                                                   |
| --------- | ------------------------------------------------------ |
| `f{char}` | Pula para a próxima ocorrência de `{char}` na linha    |
| `F{char}` | Pula para a ocorrência anterior de `{char}`            |
| `t{char}` | Pula até antes de `{char}`                             |
| `;`       | Repete o último `f`, `F`, `t` ou `T`                   |
| `,`       | Repete o último `f`, `F`, `t` ou `T` na direção oposta |

> **Exemplo:** `df"` deleta tudo até a próxima aspa dupla. `ct(` muda tudo até o próximo `(`.

---

## 3. Edição e Manipulação de Texto

### Operações Básicas

| Comando | Ação                                                |
| ------- | --------------------------------------------------- |
| `i`     | Insere antes do cursor                              |
| `a`     | Insere após o cursor                                |
| `I`     | Insere no início da linha                           |
| `A`     | Insere no fim da linha                              |
| `o`     | Abre nova linha abaixo e entra em modo inserção     |
| `O`     | Abre nova linha acima e entra em modo inserção      |
| `s`     | Deleta o caractere sob o cursor e entra em inserção |
| `S`     | Deleta a linha inteira e entra em inserção          |

### Deletar, Copiar, Colar

| Comando | Ação                                   |
| ------- | -------------------------------------- |
| `x`     | Deleta o caractere sob o cursor        |
| `X`     | Deleta o caractere antes do cursor     |
| `dd`    | Deleta a linha inteira                 |
| `d$`    | Deleta do cursor até o fim da linha    |
| `d0`    | Deleta do cursor até o início da linha |
| `dw`    | Deleta a próxima palavra               |
| `yy`    | Copia a linha inteira                  |
| `y$`    | Copia do cursor até o fim da linha     |
| `yw`    | Copia a próxima palavra                |
| `p`     | Cola após o cursor                     |
| `P`     | Cola antes do cursor                   |

### Undo / Redo

| Comando  | Ação          |
| -------- | ------------- |
| `u`      | Desfaz (Undo) |
| `Ctrl+r` | Refaz (Redo)  |

### Operadores + Movimentos (A Fórmula Mágica)

A estrutura é: **Operador + Movimento = Ação**

| Operador          | Movimento                   | Resultado                              |
| ----------------- | --------------------------- | -------------------------------------- |
| `d` (delete)      | `w` (palavra)               | `dw` = Deleta a próxima palavra        |
| `c` (change)      | `i"` (dentro de aspas)      | `ci"` = Muda o texto entre aspas       |
| `y` (yank/copiar) | `i(` (dentro de parênteses) | `yi(` = Copia o texto entre parênteses |
| `d`               | `t,` (até a vírgula)        | `dt,` = Deleta tudo até a vírgula      |
| `c`               | `a}` (ao redor de chaves)   | `ca}` = Muda tudo dentro das chaves    |

### Text Objects (Objetos de Texto)

Use com operadores (`d`, `c`, `y`, `v`):

| Objeto       | Significado             | Exemplo                                   |
| ------------ | ----------------------- | ----------------------------------------- |
| `iw`         | Palavra interna         | `diw` = Deleta a palavra sob o cursor     |
| `i"`         | Dentro de aspas duplas  | `ci"` = Muda texto entre `""`             |
| `i'`         | Dentro de aspas simples | `ci'` = Muda texto entre `''`             |
| `i(` ou `ib` | Dentro de parênteses    | `di(` = Deleta conteúdo de `()`           |
| `i{` ou `iB` | Dentro de chaves        | `ci{` = Muda conteúdo de `{}`             |
| `i[`         | Dentro de colchetes     | `di[` = Deleta conteúdo de `[]`           |
| `it`         | Dentro de tags HTML     | `cit` = Muda conteúdo de `<tag>...</tag>` |
| `ip`         | Parágrafo interno       | `dip` = Deleta o parágrafo inteiro        |

> **Dica:** Troque `i` por `a` para incluir os delimitadores. Ex: `da"` deleta as aspas também.

---

## 4. Indentação e Formatação

### Indentação Manual

| Comando         | Ação                                             |
| --------------- | ------------------------------------------------ |
| `>>`            | Indenta a linha para a direita                   |
| `<<`            | Desindentação para a esquerda                    |
| `==`            | Auto-formata a linha (corrige indentação)        |
| `=` + movimento | Formata um bloco (ex: `=ap` formata o parágrafo) |
| `gg=G`          | Formata o arquivo inteiro                        |

### Formatação Automática

| Comando      | Ação                                                   |
| ------------ | ------------------------------------------------------ |
| `<leader>uf` | Toggle auto-format (liga/desliga formatação ao salvar) |
| `<leader>cf` | Formata o buffer atual (LSP formatter)                 |

### Modo Visual — Indentar Seleção

1. Pressione `V` e selecione as linhas com `j`/`k`
2. Pressione `>` para indentar ou `<` para desindentar
3. Repita `>` ou `<` para aumentar/diminuir mais

---

## 5. Busca e Navegação de Arquivos

### Telescope (Busca Principal)

| Atalho    | Ação                                   |
| --------- | -------------------------------------- |
| `<C-p>`   | Buscar arquivos no projeto             |
| `<C-S-P>` | Paleta de comandos                     |
| `<C-f>`   | Buscar texto no arquivo atual (linhas) |
| `<C-S-F>` | Buscar texto em todo o projeto (grep)  |

### Dentro do Telescope

| Tecla               | Ação                             |
| ------------------- | -------------------------------- |
| `Ctrl+j` / `Ctrl+k` | Navegar para cima/baixo na lista |
| `Ctrl+d` / `Ctrl+u` | Pular várias opções              |
| `Enter`             | Abrir arquivo selecionado        |
| `Ctrl+t`            | Abrir em nova aba                |
| `Ctrl+v`            | Abrir em split vertical          |
| `Ctrl+s`            | Abrir em split horizontal        |
| `Esc`               | Fechar o picker                  |

### Busca e Substituição

| Comando              | Ação                                             |
| -------------------- | ------------------------------------------------ |
| `/palavra`           | Busca "palavra" para frente                      |
| `?palavra`           | Busca "palavra" para trás                        |
| `n`                  | Próxima ocorrência                               |
| `N`                  | Ocorrência anterior                              |
| `*`                  | Busca a palavra sob o cursor                     |
| `#`                  | Busca a palavra sob o cursor (para trás)         |
| `:%s/antigo/novo/g`  | Substitui "antigo" por "novo" no arquivo inteiro |
| `:%s/antigo/novo/gc` | Substitui com confirmação (c = confirm)          |
| `:s/antigo/novo/g`   | Substitui apenas na linha atual                  |

---

## 6. Explorer (Snacks Explorer)

### Abrir/Fechar

| Atalho       | Ação                                 |
| ------------ | ------------------------------------ |
| `<leader>e`  | Toggle explorer (abre/fecha)         |
| `<leader>fe` | Foca no explorer                     |
| `<leader>fE` | Encontra o arquivo atual no explorer |

### Dentro do Explorer

| Tecla            | Ação                                                 |
| ---------------- | ---------------------------------------------------- |
| `o` / `Enter`    | Abrir arquivo                                        |
| `O`              | Abrir em split horizontal                            |
| `s`              | Abrir em split vertical                              |
| `t` / `Ctrl+t`   | Abrir em nova aba                                    |
| `i`              | Inspecionar arquivo (detalhes)                       |
| `r`              | Renomear                                             |
| `m`              | Mover arquivo (digite o caminho destino)             |
| `d`              | Deletar                                              |
| `a`              | Criar arquivo ou pasta                               |
| `c`              | Copiar arquivo                                       |
| `y`              | Copiar nome do arquivo                               |
| `Y`              | Copiar caminho completo                              |
| `f`              | Filtrar arquivos (busca rápida)                      |
| `.` / `H`        | Mostrar/Esconder arquivos ocultos                    |
| `<bs>`           | Voltar para pasta anterior                           |
| `.`              | Entra em um diretorio                                |
| `e`              | Focar no painel de fontes (filesystem, buffers, git) |
| `Tab`            | Próxima fonte                                        |
| `Shift+Tab`      | Fonte anterior                                       |
| `Esc` / `Ctrl+c` | Fechar explorer                                      |

---

## 7. Terminal Integrado

| Atalho      | Ação                                   |
| ----------- | -------------------------------------- |
| `<leader>;` | Abrir/Fechar terminal (parte inferior) |
| `<leader>z` | Abrir/Fechar terminal (alternativo)    |

### Dentro do Terminal

| Tecla                | Ação                                             |
| -------------------- | ------------------------------------------------ |
| `<leader>;`          | Fechar terminal                                  |
| `Ctrl+\`             | Voltar ao modo Normal (para usar atalhos do Vim) |
| `i`                  | Voltar ao modo de digitação do terminal          |
| `Ctrl+w` + `h/j/k/l` | Navegar entre janelas (incluindo terminal)       |

---

## 8. Harpoon — Navegação Rápida

O Harpoon permite "marcar" arquivos importantes e pular entre eles instantaneamente.

| Atalho      | Ação                                                |
| ----------- | --------------------------------------------------- |
| `<leader>H` | Marca o arquivo atual                               |
| `<leader>h` | Abre o menu do Harpoon (lista de arquivos marcados) |
| `<leader>1` | Vai para o 1º arquivo marcado                       |
| `<leader>2` | Vai para o 2º arquivo marcado                       |
| `<leader>3` | Vai para o 3º arquivo marcado                       |
| ...         | ...                                                 |
| `<leader>9` | Vai para o 9º arquivo marcado                       |

> **Fluxo de trabalho:** Abra os arquivos que mais usa, marque-os com `<leader>H`, e navegue entre eles com `<leader>1`–`9`.

---

## 9. LSP — Inteligência de Código

O LSP (Language Server Protocol) fornece autocomplete, ir para definição, renomear, etc.

### Navegação

| Atalho   | Ação                                               |
| -------- | -------------------------------------------------- |
| `gd`     | Ir para definição                                  |
| `gr`     | Ver referências (quem usa essa função/variável)    |
| `gy`     | Ir para declaração de tipo                         |
| `gD`     | Ir para declaração                                 |
| `K`      | Hover (mostra documentação da função sob o cursor) |
| `Ctrl+o` | Voltar para onde estava antes do `gd`              |
| `Ctrl+i` | Avançar (após voltar com `Ctrl+o`)                 |

### Edição

| Atalho       | Ação                                                        |
| ------------ | ----------------------------------------------------------- |
| `<leader>rn` | Renomear símbolo (variável, função) em todo o projeto       |
| `<leader>ca` | Code Action (sugestões: importar, corrigir, extrair função) |
| `<leader>cl` | Mostrar diagnósticos (erros/warnings) da linha              |
| `[d` / `]d`  | Pular para o erro/warning anterior/próximo                  |
| `[D` / `]D`  | Mostrar o erro/warning sem pular                            |

### Gerenciamento

| Comando                | Ação                                 |
| ---------------------- | ------------------------------------ |
| `:LspInfo`             | Ver status dos language servers      |
| `:LspInstall <server>` | Instalar um language server          |
| `:Mason`               | Abrir gerenciador de ferramentas LSP |

---

## 10. Telescope — Buscas Avançadas

O Telescope é o buscador clássico do LazyVim. Seus atalhos usam `<leader>t`.

| Atalho       | Ação                           |
| ------------ | ------------------------------ |
| `<leader>tf` | Buscar arquivos no projeto     |
| `<leader>tg` | Buscar texto (grep) no projeto |
| `<leader>tc` | Paleta de comandos             |
| `<leader>tb` | Buffers abertos                |
| `<leader>th` | Tags de ajuda                  |
| `<leader>fp` | Listar projetos                |

### Dentro do Telescope

| Tecla               | Ação                      |
| ------------------- | ------------------------- |
| `Ctrl+j` / `Ctrl+k` | Navegar para cima/baixo   |
| `Ctrl+d` / `Ctrl+u` | Pular várias opções       |
| `Enter`             | Abrir seleção             |
| `Ctrl+v`            | Abrir em split vertical   |
| `Ctrl+s`            | Abrir em split horizontal |
| `Ctrl+t`            | Abrir em nova aba         |
| `Esc`               | Fechar                    |

---

## 11. Atalhos Customizados (VS Code Style)

| Atalho       | Ação                                       |
| ------------ | ------------------------------------------ |
| `<C-s>`      | Salvar arquivo (todos os modos)            |
| `<C-p>`      | Buscar arquivos (Telescope)                |
| `<C-S-P>`    | Paleta de comandos (Telescope)             |
| `<C-f>`      | Buscar no buffer atual (Telescope)         |
| `<C-S-F>`    | Buscar no projeto inteiro (Telescope)      |
| `<C-q>`      | Fechar buffer atual                        |
| `<C-/>`      | Comentar linha (Normal) / seleção (Visual) |
| `Alt+Up`     | Mover linha para cima                      |
| `Alt+Down`   | Mover linha para baixo                     |
| `<leader>l`  | Abrir tela do LazyVim                      |
| `<leader>sn` | Ver histórico de notificações              |

---

## 12. Comandos Essenciais

| Comando                       | Ação                                         |
| ----------------------------- | -------------------------------------------- |
| `:w`                          | Salva o arquivo                              |
| `:q`                          | Sai do buffer                                |
| `:q!`                         | Sai sem salvar (força)                       |
| `:wq` ou `:x`                 | Salva e sai                                  |
| `:wa`                         | Salva todos os buffers abertos               |
| `:qa`                         | Sai de todos os buffers                      |
| `:wqa`                        | Salva tudo e sai                             |
| `:e <arquivo>`                | Abre um arquivo                              |
| `:enew`                       | Cria um novo buffer vazio                    |
| `:bdelete` ou `:bd`           | Fecha o buffer atual                         |
| `:bnext` ou `:bn`             | Vai para o próximo buffer                    |
| `:bprevious` ou `:bp`         | Vai para o buffer anterior                   |
| `:buffers` ou `:ls`           | Lista todos os buffers abertos               |
| `:Lazy`                       | Abere o gerenciador de plugins               |
| `:checkhealth`                | Verifica se está tudo certo com a instalação |
| `:set number`                 | Mostra números das linhas                    |
| `:set relativenumber`         | Mostra números relativos                     |
| `:set wrap` / `:set nowrap`   | Liga/desliga quebra de linha                 |
| `:set spell` / `:set nospell` | Liga/desliga corretor ortográfico            |

---

## 13. Janelas e Splits

Divida a tela para ver múltiplos arquivos lado a lado.

### Abrir Splits

| Comando             | Ação                        |
| ------------------- | --------------------------- |
| `:split` ou `:sp`   | Split horizontal            |
| `:vsplit` ou `:vsp` | Split vertical              |
| `Ctrl+w` + `s`      | Split horizontal            |
| `Ctrl+w` + `v`      | Split vertical              |
| `Ctrl+w` + `n`      | Novo split com buffer vazio |

### Navegar entre Splits

| Tecla          | Ação                        |
| -------------- | --------------------------- |
| `Ctrl+w` + `h` | Ir para a janela à esquerda |
| `Ctrl+w` + `j` | Ir para a janela abaixo     |
| `Ctrl+w` + `k` | Ir para a janela acima      |
| `Ctrl+w` + `l` | Ir para a janela à direita  |

### Redimensionar Splits

| Tecla          | Ação                      |
| -------------- | ------------------------- |
| `Ctrl+w` + `+` | Aumenta altura            |
| `Ctrl+w` + `-` | Diminui altura            |
| `Ctrl+w` + `>` | Aumenta largura           |
| `Ctrl+w` + `<` | Diminui largura           |
| `Ctrl+w` + `=` | Equaliza todas as janelas |

### Fechar Splits

| Comando        | Ação                                             |
| -------------- | ------------------------------------------------ |
| `Ctrl+w` + `q` | Fecha a janela atual                             |
| `Ctrl+w` + `o` | Fecha todas as outras janelas (só deixa a atual) |

---

## 14. Abas (Tabs)

Abas são como "workspaces" que contêm múltiplos splits.

| Comando                   | Ação                             |
| ------------------------- | -------------------------------- |
| `:tabnew`                 | Abre uma nova aba                |
| `:tabnew <arquivo>`       | Abre uma nova aba com um arquivo |
| `:tabclose`               | Fecha a aba atual                |
| `:tabnext` ou `:tabn`     | Vai para a próxima aba           |
| `:tabprevious` ou `:tabp` | Vai para a aba anterior          |
| `:tabfirst`               | Vai para a primeira aba          |
| `:tablast`                | Vai para a última aba            |
| `gt`                      | Próxima aba                      |
| `gT`                      | Aba anterior                     |
| `1gt`, `2gt`              | Vai para a aba 1, 2, etc.        |

---

## 15. Dicas de Produtividade

### Macros (Gravar e Reproduzir Ações)

1. `qa` — Começa a gravar no registro `a`
2. Faça as ações que deseja repetir
3. `q` — Para a gravação
4. `@a` — Repete a macro
5. `5@a` — Repete 5 vezes

### Marks (Marcadores de Posição)

1. `ma` — Marca a posição atual como `a`
2. `'a` — Pula para a marca `a`
3. `` `a `` — Pula para a marca `a` (coloca o cursor na posição exata)
4. `:marks` — Lista todas as marcas

### Registro (Clipboard)

| Comando | Ação                                          |
| ------- | --------------------------------------------- |
| `"*y`   | Copia para a área de transferência do sistema |
| `"*p`   | Cola da área de transferência do sistema      |
| `"+y`   | Copia para o clipboard (alternativo)          |
| `"+p`   | Cola do clipboard                             |

### Dicas Gerais

- **`.` (ponto)** — Repete a última ação de edição. Extremamente útil.
- **`Ctrl+o`** — Volta para a posição anterior no jump list.
- **`Ctrl+i`** — Avança no jump list.
- **`zz`** — Centraliza a linha atual na tela.
- **`zt`** — Coloca a linha atual no topo da tela.
- **`zb`** — Coloca a linha atual na base da tela.
- **`Ctrl+n` / `Ctrl+p`** — Autocomplete enquanto digita (modo inserção).

### Operadores com Números

Você pode combinar números com qualquer comando:

- `5dd` — Deleta 5 linhas
- `3yy` — Copia 3 linhas
- `2dw` — Deleta 2 palavras
- `10j` — Desce 10 linhas

---

## 16. Troubleshooting

### Problemas Comuns

| Problema                           | Solução                                                     |
| ---------------------------------- | ----------------------------------------------------------- |
| **Telescope não mostra arquivos**  | Instale o `fd`: `sudo apt install fd-find`                  |
| **Atalhos com Ctrl não funcionam** | O terminal pode interceptar. Use `<leader>` + tecla         |
| **LSP não funciona**               | Rode `:Mason` e instale o language server da sua linguagem  |
| **Plugin não carrega**             | Rode `:Lazy sync` e reinicie                                |
| **Terminal não abre**              | Verifique se o Snacks está carregado: `:checkhealth snacks` |
| **Cores estranhas**                | Rode `:colorscheme tokyonight`                              |
| **Notificações sumiram**           | `<leader>sn` para ver o histórico                           |

### Comandos de Diagnóstico

| Comando                   | Função                                     |
| ------------------------- | ------------------------------------------ |
| `:checkhealth`            | Verifica a saúde geral do Neovim           |
| `:checkhealth lazy`       | Verifica o LazyVim                         |
| `:checkhealth lsp`        | Verifica o LSP                             |
| `:checkhealth treesitter` | Verifica o Treesitter                      |
| `:Lazy`                   | Gerenciar plugins (atualizar, sincronizar) |
| `:Lazy sync`              | Sincroniza todos os plugins                |
| `:Lazy update`            | Atualiza todos os plugins                  |
| `:Lazy clean`             | Remove plugins não usados                  |

### Atalho de Emergência

Se travar ou não souber onde está:

1. Pressione `Esc` várias vezes
2. Digite `:q!` e Enter para sair
3. Se precisar forçar: `:qa!`

---

## Resumo Visual — Teclas Mais Usadas

```
┌─────────────────────────────────────────────────────────┐
│  NAVEGAÇÃO          │  EDIÇÃO              │  BUSCA     │
│  h j k l  Mover     │  i       Inserir     │  /  Buscar │
│  w b      Palavras  │  a       Após cursor │  *  Palavra│
│  gg G     File      │  o O     Nova linha  │  n N  Próx │
│  0 $      Linha     │  dd      Deletar     │  :s/ / /g  │
│  Ctrl+d/u  Tela     │  yy p    Copiar/Colar│  Ctrl+p    │
│                     │  u       Undo        │  Ctrl+f    │
├─────────────────────┼──────────────────────┼────────────┤
│  JANELAS            │  EXPLORER            │  LSP       │
│  Ctrl+w + h/j/k/l   │  <leader>e  Toggle   │  gd  Def.  │
│  Ctrl+w + v/s Split │  o          Abrir    │  gr  Ref.  │
│  Ctrl+w + = Equal.  │  a          Criar    │  K   Hover │
│                     │  r          Renomear │  <leader>rn│
└─────────────────────┴──────────────────────┴────────────┘
```

---

> **Dica final:** Não tente aprender tudo de uma vez. Comece com `h j k l`, `i`, `Esc`, `:w`, `:q`. Depois adicione `dd`, `yy`, `p`, `/`. Depois os splits. Depois o LSP. O Neovim é uma jornada, não um destino.
