vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

-- Keep existing Mason LSP binaries reachable without mason.nvim
vim.env.PATH = vim.fn.stdpath 'data' .. '/mason/bin:' .. vim.env.PATH

-- ===== OPTIONS =====
vim.o.number = true
vim.o.mouse = 'a'
vim.o.clipboard = 'unnamedplus'
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = 'yes'
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.cursorline = true
vim.o.scrolloff = 8
vim.o.wrap = true
vim.o.linebreak = true
vim.o.termguicolors = true
vim.o.confirm = true
vim.o.tabstop = 4
vim.o.shiftwidth = 4
vim.o.expandtab = true
vim.o.laststatus = 3
vim.o.showtabline = 2
vim.o.updatetime = 250
vim.o.autowriteall = true
vim.opt.path:append '**'
vim.o.wildmenu = true
vim.o.wildoptions = 'pum'
vim.o.completeopt = 'menu,menuone,noselect,popup'
vim.o.inccommand = 'split'

-- ===== GITHUB DARK HIGHLIGHT (minimal, low-noise, 0 plugins) =====
local function apply_github_dark()
  vim.cmd.colorscheme 'quiet'

  local syntax = {
    Comment    = '#8b949e',
    Identifier = '#e6edf3',
    Delimiter  = '#8b949e',
    Operator   = '#c9d1d9',
    Special    = '#79c0ff',
    Statement  = '#ff7b72',
    PreProc    = '#ff7b72',
    Function   = '#d2a8ff',
    Type       = '#79c0ff',
    String     = '#a5d6ff',
    Constant   = '#79c0ff',
  }
  for group, fg in pairs(syntax) do
    vim.api.nvim_set_hl(0, group, { fg = fg, bold = false, italic = false })
  end

  local links = {
    ['@variable']                = 'Identifier',
    ['@variable.builtin']        = 'Constant',
    ['@variable.parameter']      = 'Identifier',
    ['@variable.member']         = 'Identifier',
    ['@property']                = 'Identifier',
    ['@module']                  = 'Identifier',
    ['@punctuation']             = 'Delimiter',
    ['@punctuation.bracket']     = 'Delimiter',
    ['@punctuation.delimiter']   = 'Delimiter',
    ['@punctuation.special']     = 'Delimiter',
    ['@operator']                = 'Operator',
    ['@keyword']                 = 'Statement',
    ['@function']                = 'Function',
    ['@function.call']           = 'Function',
    ['@function.builtin']        = 'Function',
    ['@method']                  = 'Function',
    ['@constructor']             = 'Type',
    ['@type']                    = 'Type',
    ['@type.builtin']            = 'Type',
    ['@string']                  = 'String',
    ['@string.escape']           = 'Constant',
    ['@number']                  = 'Constant',
    ['@boolean']                 = 'Constant',
    ['@constant']                = 'Constant',
    ['@constant.builtin']        = 'Constant',
    ['@lsp.type.variable']       = 'Identifier',
    ['@lsp.type.parameter']      = 'Identifier',
    ['@lsp.type.property']       = 'Identifier',
    ['@lsp.type.function']       = 'Function',
    ['@lsp.type.method']         = 'Function',
    ['@lsp.type.type']           = 'Type',
    ['@lsp.type.keyword']        = 'Statement',
    ['@lsp.type.namespace']      = 'Identifier',
    ['@lsp.mod.defaultLibrary']  = 'Constant',
  }
  for group, target in pairs(links) do
    vim.api.nvim_set_hl(0, group, { link = target })
  end

  local bg_editor   = '#191919' -- neutral soft black (no blue tint)
  local bg_sidebar  = '#141414'
  local bg_surface  = '#222222'
  local bg_select   = '#2e2e2e'
  local border_fg   = '#383838'

  local ui = {
    Normal                 = { bg = bg_editor, fg = '#e6e6e6' },
    NormalNC               = { bg = bg_editor, fg = '#e6e6e6' },
    SignColumn             = { bg = bg_editor },
    EndOfBuffer            = { fg = bg_editor },
    CursorLine             = { bg = bg_surface },
    CursorLineNr           = { bg = bg_surface, fg = '#e6e6e6', bold = true },
    LineNr                 = { fg = '#5c5c5c' },
    WinSeparator           = { fg = border_fg, bg = bg_editor },
    Title                  = { bg = bg_sidebar, fg = '#58a6ff', bold = true },
    Directory              = { fg = '#58a6ff', bold = true },
    Visual                 = { bg = '#333333' },
    Search                 = { bg = '#2d2408', fg = '#e3b341' },
    IncSearch              = { bg = '#423308', fg = '#ffffff', bold = true },
    MatchParen             = { bg = '#3a3a3a', fg = '#ffffff', bold = true },
    Error                  = { bg = '#3b1219', fg = '#ff7b72', bold = true, underline = true },
    UnmatchedPair          = { bg = '#3b1219', fg = '#ff7b72', bold = true, underline = true },
    StatusLine             = { bg = bg_surface, fg = '#c0c0c0' },
    StatusLineNC           = { bg = bg_sidebar, fg = '#707070' },
    TabLine                = { bg = bg_editor, fg = '#707070' },
    TabLineSel             = { bg = bg_surface, fg = '#e6e6e6', bold = true },
    TabLineFill            = { bg = bg_editor },
    NormalFloat            = { bg = bg_surface, fg = '#e6e6e6' },
    FloatBorder            = { bg = bg_surface, fg = border_fg },
    Pmenu                  = { bg = bg_surface, fg = '#e6e6e6' },
    PmenuSel               = { bg = bg_select, fg = '#ffffff', bold = true },
    PmenuBorder            = { bg = bg_surface, fg = border_fg },
    PmenuMatch             = { bg = bg_surface, fg = '#58a6ff', bold = true },
    PmenuMatchSel          = { bg = bg_select, fg = '#58a6ff', bold = true },
    PmenuSbar              = { bg = bg_surface },
    PmenuThumb             = { bg = border_fg },
    BlinkCmpMenu           = { bg = bg_surface, fg = '#e6e6e6' },
    BlinkCmpMenuBorder     = { bg = bg_surface, fg = border_fg },
    BlinkCmpMenuSelection  = { bg = bg_select, fg = '#ffffff', bold = true },
    BlinkCmpLabel          = { fg = '#e6e6e6' },
    BlinkCmpLabelMatch     = { fg = '#58a6ff', bold = true },
    BlinkCmpLabelDescription = { fg = '#8a8a8a' },
    BlinkCmpKind           = { fg = '#79c0ff' },
    BlinkCmpDoc            = { bg = bg_surface, fg = '#e6e6e6' },
    BlinkCmpDocBorder      = { bg = bg_surface, fg = border_fg },
    BlinkCmpSignatureHelp  = { bg = bg_surface, fg = '#e6e6e6' },
    BlinkCmpSignatureHelpBorder = { bg = bg_surface, fg = border_fg },
    NvimTreeNormal         = { bg = bg_sidebar, fg = '#c0c0c0' },
    NvimTreeNormalNC       = { bg = bg_sidebar, fg = '#c0c0c0' },
    NvimTreeEndOfBuffer    = { fg = bg_sidebar },
    NvimTreeWinSeparator   = { fg = border_fg, bg = bg_sidebar },
    NvimTreeCursorLine     = { bg = bg_surface },
    NvimTreeFolderName     = { fg = '#58a6ff' },
    NvimTreeOpenedFolderName = { fg = '#79c0ff', bold = true },
    NvimTreeEmptyFolderName = { fg = '#707070' },
    DiagnosticError        = { fg = '#ff7b72' },
    DiagnosticWarn         = { fg = '#d29922' },
    DiagnosticInfo         = { fg = '#58a6ff' },
    DiagnosticHint         = { fg = '#39c5cf' },
    TelescopeNormal        = { bg = bg_surface, fg = '#e6e6e6' },
    TelescopeBorder        = { bg = bg_surface, fg = border_fg },
    TelescopeTitle         = { bg = bg_surface, fg = '#58a6ff', bold = true },
    TelescopePromptNormal  = { bg = bg_surface, fg = '#e6e6e6' },
    TelescopePromptBorder  = { bg = bg_surface, fg = border_fg },
    TelescopePromptTitle   = { bg = bg_surface, fg = '#58a6ff', bold = true },
    TelescopePromptPrefix  = { fg = '#58a6ff', bold = true },
    TelescopeResultsNormal = { bg = bg_surface, fg = '#e6e6e6' },
    TelescopeResultsBorder = { bg = bg_surface, fg = border_fg },
    TelescopePreviewNormal = { bg = bg_editor, fg = '#e6e6e6' },
    TelescopePreviewBorder = { bg = bg_editor, fg = border_fg },
    TelescopeSelection     = { bg = bg_select, fg = '#ffffff', bold = true },
    TelescopeMatching      = { fg = '#58a6ff', bold = true },
  }
  for group, hl in pairs(ui) do
    vim.api.nvim_set_hl(0, group, hl)
  end
end

apply_github_dark()

-- ===== EXPLORER (nvim-tree locked to workspace root, everything else built-in) =====
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name = ev.data.spec.name
    local kind = ev.data.kind
    if (kind == 'install' or kind == 'update') and name == 'telescope-fzf-native.nvim' and vim.fn.executable 'make' == 1 then
      local res = vim.system({ 'make' }, { cwd = ev.data.path }):wait()
      if res.code ~= 0 then
        vim.notify('Build failed for ' .. name .. ':\n' .. (res.stderr or res.stdout or ''), vim.log.levels.ERROR)
      end
    end
  end,
})

local pack_specs = {
  'https://github.com/nvim-tree/nvim-tree.lua',
  'https://github.com/windwp/nvim-autopairs',
  { src = 'https://github.com/saghen/blink.cmp', version = vim.version.range '1.*' },
  'https://github.com/nvim-lua/plenary.nvim',
  'https://github.com/nvim-telescope/telescope.nvim',
  'https://github.com/MagicDuck/grug-far.nvim',
}
if vim.fn.executable 'make' == 1 then
  table.insert(pack_specs, 'https://github.com/nvim-telescope/telescope-fzf-native.nvim')
end
vim.pack.add(pack_specs, { confirm = false })

require('telescope').setup {
  defaults = {
    mappings = {
      i = { ['<Esc>'] = require('telescope.actions').close },
    },
  },
}
pcall(require('telescope').load_extension, 'fzf')
local telescope_builtin = require 'telescope.builtin'

require('grug-far').setup {}

require('nvim-autopairs').setup {
  ignored_next_char = '[%w%.%_]',
  fast_wrap = {
    map = '<M-e>',
    highlight = 'Search',
    highlight_grey = 'Comment',
  },
}

require('blink.cmp').setup {
  keymap = {
    preset = 'enter',
    ['<CR>'] = { 'select_and_accept', 'fallback_to_mappings' },
    ['<Tab>'] = { 'select_next', 'snippet_forward', 'fallback' },
    ['<S-Tab>'] = { 'select_prev', 'snippet_backward', 'fallback' },
  },
  appearance = { nerd_font_variant = 'mono' },
  completion = {
    list = { selection = { preselect = true, auto_insert = false } },
    menu = {
      border = 'rounded',
      draw = { columns = { { 'label', 'label_description', gap = 1 }, { 'kind' } } },
    },
    documentation = {
      auto_show = true,
      auto_show_delay_ms = 100,
      window = { border = 'rounded' },
    },
  },
  sources = { default = { 'lsp', 'path', 'buffer' } },
  fuzzy = { implementation = 'lua' },
  signature = { enabled = true, window = { border = 'rounded' } },
}

local explorer_root = vim.fs.normalize(vim.fn.getcwd())

local function is_explorer_win(win)
  local buf = vim.api.nvim_win_get_buf(win)
  return vim.bo[buf].filetype == 'NvimTree'
end

local function find_explorer_win()
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    if is_explorer_win(win) then return win end
  end
  return nil
end

vim.api.nvim_create_augroup('FileExplorer', { clear = false })
require('nvim-tree').setup {
  disable_netrw = true,
  hijack_netrw = true,
  sync_root_with_cwd = false,
  respect_buf_cwd = false,
  view = { side = 'left', width = 30 },
  renderer = {
    root_folder_label = false,
    icons = { show = { file = false, folder = false, folder_arrow = true, git = false } },
  },
  update_focused_file = { enable = true },
  actions = {
    change_dir = { enable = false, restrict_above_cwd = true },
    open_file = { quit_on_open = false },
  },
  on_attach = function(bufnr)
    local api = require 'nvim-tree.api'
    api.config.mappings.default_on_attach(bufnr)
    -- Lock explorer strictly inside explorer_root
    for _, key in ipairs { '-', 'u', '<C-]>' } do
      pcall(vim.keymap.del, 'n', key, { buffer = bufnr })
    end
  end,
}

local tree = require 'nvim-tree.api'

local explorer_group = vim.api.nvim_create_augroup('locked-explorer', { clear = true })
vim.api.nvim_create_autocmd('VimEnter', {
  group = explorer_group,
  callback = function()
    local arg = vim.fn.argv(0)
    if arg ~= '' and vim.fn.isdirectory(arg) == 1 then
      explorer_root = vim.fs.normalize(vim.fn.fnamemodify(arg, ':p'))
      vim.cmd.cd(vim.fn.fnameescape(explorer_root))
      vim.cmd.enew()
      tree.tree.change_root(explorer_root)
    end
  end,
})

local function focus_or_open_explorer()
  local win = find_explorer_win()
  if not win then
    tree.tree.open { path = explorer_root }
  elseif #vim.api.nvim_tabpage_list_wins(0) > 1 then
    vim.cmd.wincmd 'w'
  end
end

local function switch_editor_explorer()
  if vim.bo.filetype == 'NvimTree' then
    local prev = vim.fn.win_getid(vim.fn.winnr '#')
    if prev ~= 0 and prev ~= vim.api.nvim_get_current_win() and vim.api.nvim_win_is_valid(prev) and not is_explorer_win(prev) then
      vim.api.nvim_set_current_win(prev)
      return
    end
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
      if not is_explorer_win(win) then
        vim.api.nvim_set_current_win(win)
        return
      end
    end
  else
    tree.tree.focus()
  end
end

-- ===== BUILT-IN TABLINE (Project path over Explorer + File tabs over Editor) =====
local function fit_width(text, width)
  local w = vim.fn.strdisplaywidth(text)
  if w <= width then return text .. string.rep(' ', width - w) end
  if width <= 1 then return string.rep(' ', math.max(width, 0)) end
  local chars = vim.fn.strchars(text)
  local out = ''
  for i = chars - 1, 0, -1 do
    local ch = vim.fn.strcharpart(text, i, 1)
    if vim.fn.strdisplaywidth(ch .. out) > width - 1 then break end
    out = ch .. out
  end
  local res = '…' .. out
  return res .. string.rep(' ', math.max(0, width - vim.fn.strdisplaywidth(res)))
end

function _G.builtin_tab_click(buf_id, _, _, _)
  if not vim.api.nvim_buf_is_valid(buf_id) then return end
  if vim.bo.filetype == 'NvimTree' then
    for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
      if not is_explorer_win(win) then
        vim.api.nvim_set_current_win(win)
        break
      end
    end
  end
  vim.api.nvim_set_current_buf(buf_id)
end

function _G.builtin_tabline()
  local tree_width = 0
  local visible_bufs = {}
  local cur_buf = vim.api.nvim_get_current_buf()
  local active_editor_buf = vim.bo[cur_buf].filetype ~= 'NvimTree' and cur_buf or nil

  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    local b = vim.api.nvim_win_get_buf(win)
    if vim.bo[b].filetype == 'NvimTree' then
      local pos = vim.api.nvim_win_get_position(win)
      if pos[2] == 0 then tree_width = vim.api.nvim_win_get_width(win) end
    else
      visible_bufs[b] = true
      if not active_editor_buf and vim.bo[b].buflisted then active_editor_buf = b end
    end
  end

  local left = ''
  if tree_width > 0 then
    local raw = vim.fn.fnamemodify(explorer_root, ':~')
    if vim.fn.strdisplaywidth(raw) > tree_width - 2 then raw = vim.fn.pathshorten(raw) end
    left = '%#Title#' .. fit_width(' ' .. raw, tree_width):gsub('%%', '%%%%') .. '%#WinSeparator#│'
  end
  local avail = vim.o.columns - (tree_width > 0 and (tree_width + 1) or 0)

  local bufs, name_counts = {}, {}
  for _, b in ipairs(vim.api.nvim_list_bufs()) do
    if vim.api.nvim_buf_is_valid(b) and vim.bo[b].buflisted and vim.bo[b].filetype ~= 'NvimTree' then
      local full = vim.api.nvim_buf_get_name(b)
      local base = full ~= '' and vim.fn.fnamemodify(full, ':t') or '[No Name]'
      name_counts[base] = (name_counts[base] or 0) + 1
      table.insert(bufs, { buf = b, full = full, base = base })
    end
  end

  local tabs, active_idx = {}, 1
  for i, item in ipairs(bufs) do
    local b, name = item.buf, item.base
    if name_counts[name] > 1 and item.full ~= '' then
      local parent = vim.fn.fnamemodify(item.full, ':h:t')
      if parent ~= '' and parent ~= '.' then name = parent .. '/' .. name end
    end
    local mod = vim.bo[b].modified
    local is_cur = (b == active_editor_buf)
    if is_cur then active_idx = i end
    local hl = is_cur and 'TabLineSel' or (visible_bufs[b] and 'StatusLine' or 'TabLine')
    local label = ' ' .. name .. (mod and ' +' or '') .. ' '
    table.insert(tabs, {
      width = vim.fn.strdisplaywidth(label),
      str = '%#' .. hl .. '#%' .. b .. '@v:lua.builtin_tab_click@' .. label:gsub('%%', '%%%%') .. '%T',
    })
  end

  local right = {}
  if #tabs > 0 then
    local start_i, end_i, used = active_idx, active_idx, tabs[active_idx].width
    while start_i > 1 or end_i < #tabs do
      local expanded = false
      if end_i < #tabs and used + tabs[end_i + 1].width <= avail then
        end_i = end_i + 1
        used = used + tabs[end_i].width
        expanded = true
      end
      if start_i > 1 and used + tabs[start_i - 1].width <= avail then
        start_i = start_i - 1
        used = used + tabs[start_i].width
        expanded = true
      end
      if not expanded then break end
    end
    for i = start_i, end_i do
      table.insert(right, tabs[i].str)
    end
  end
  return left .. table.concat(right) .. '%#TabLineFill#'
end

vim.o.tabline = '%!v:lua.builtin_tabline()'
vim.api.nvim_create_autocmd({ 'WinResized', 'DirChanged', 'BufModifiedSet' }, {
  group = explorer_group,
  callback = function() vim.cmd 'redrawtabline' end,
})

local function close_current_tab()
  local buf = vim.api.nvim_get_current_buf()
  if vim.bo[buf].filetype == 'NvimTree' then return end
  if vim.bo[buf].modified then
    local choice = vim.fn.confirm('Save changes before closing?', '&Yes\n&No\n&Cancel', 1)
    if choice == 1 then
      vim.cmd 'write'
    elseif choice ~= 2 then
      return
    end
  end
  local replacement
  for _, b in ipairs(vim.api.nvim_list_bufs()) do
    if b ~= buf and vim.api.nvim_buf_is_valid(b) and vim.bo[b].buflisted and vim.bo[b].filetype ~= 'NvimTree' then
      replacement = b
      break
    end
  end
  if not replacement then replacement = vim.api.nvim_create_buf(true, false) end
  for _, win in ipairs(vim.api.nvim_list_wins()) do
    if vim.api.nvim_win_get_buf(win) == buf then vim.api.nvim_win_set_buf(win, replacement) end
  end
  vim.api.nvim_buf_delete(buf, { force = true })
end

-- ===== KEYMAPS =====
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>', { desc = 'Clear search highlight' })
vim.keymap.set('n', '<leader>w', '<cmd>w<CR>', { desc = 'Save file' })
vim.keymap.set('n', '<leader>q', '<cmd>confirm q<CR>', { desc = 'Quit window' })
vim.keymap.set('n', '<leader>e', tree.tree.toggle, { silent = true, desc = 'Toggle explorer' })
vim.keymap.set('n', '<F6>', focus_or_open_explorer, { silent = true, desc = 'Focus panel / open explorer' })
vim.keymap.set('n', '<leader><Tab>', switch_editor_explorer, { silent = true, desc = 'Switch Editor <-> Explorer' })
vim.keymap.set('n', '<leader>v', '<cmd>vsplit<CR>', { desc = 'Split right' })
vim.keymap.set('n', '<leader>f', function()
  telescope_builtin.find_files { cwd = explorer_root }
end, { desc = 'Find files (Telescope)' })
vim.keymap.set('n', '<leader>g', function()
  telescope_builtin.live_grep { cwd = explorer_root }
end, { desc = 'Live grep (Telescope)' })

-- Search & Replace: <leader>H (current file), <leader>R (project-wide via grug-far)
vim.keymap.set('n', '<leader>H', [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = 'Replace word in file' })
vim.keymap.set('x', '<leader>H', function()
  local saved = vim.fn.getreg 'z'
  local saved_type = vim.fn.getregtype 'z'
  vim.cmd 'noau normal! "zy'
  local text = vim.fn.escape(vim.fn.getreg 'z', [[/\]]):gsub('\n', '\\n')
  vim.fn.setreg('z', saved, saved_type)
  local keys = vim.api.nvim_replace_termcodes(':%s/\\V' .. text .. '//gI<Left><Left><Left>', true, false, true)
  vim.api.nvim_feedkeys(keys, 'ni', false)
end, { desc = 'Replace selection in file' })
vim.keymap.set('n', '<leader>R', function()
  require('grug-far').open { prefills = { paths = explorer_root } }
end, { desc = 'Find & Replace in project' })
vim.keymap.set('x', '<leader>R', function()
  require('grug-far').with_visual_selection { prefills = { paths = explorer_root } }
end, { desc = 'Find & Replace selection in project' })

-- Tabs (buffers)
vim.keymap.set('n', '<Tab>', '<cmd>bnext<CR>', { desc = 'Next tab' })
vim.keymap.set('n', '<S-Tab>', '<cmd>bprevious<CR>', { desc = 'Prev tab' })
vim.keymap.set('n', ']b', '<cmd>bnext<CR>', { desc = 'Next tab' })
vim.keymap.set('n', '[b', '<cmd>bprevious<CR>', { desc = 'Prev tab' })
vim.keymap.set('n', '<leader>x', close_current_tab, { desc = 'Close tab' })

-- Copy / Paste / Cut (Ctrl+Shift+C/V + Ctrl+C/V + Ctrl+X, Visual-aware)
vim.keymap.set('x', '<C-c>', '"+y', { desc = 'Copy' })
vim.keymap.set('x', '<C-S-c>', '"+y', { desc = 'Copy' })
vim.keymap.set('i', '<C-v>', '<C-r><C-o>+', { desc = 'Paste literally' })
vim.keymap.set('i', '<C-S-v>', '<C-r><C-o>+', { desc = 'Paste literally' })
vim.keymap.set('n', '<C-v>', '"+p', { desc = 'Paste' })
vim.keymap.set('n', '<C-S-v>', '"+p', { desc = 'Paste' })
vim.keymap.set('x', '<C-v>', '"+P', { desc = 'Paste over selection' })
vim.keymap.set('x', '<C-S-v>', '"+P', { desc = 'Paste over selection' })
vim.keymap.set('x', '<C-x>', '"+d', { desc = 'Cut selection' })
vim.keymap.set('n', '<C-x>', '"+dd', { desc = 'Cut line' })

-- Move lines / visual selection up & down (Alt+j / Alt+k)
vim.keymap.set('n', '<A-j>', function()
  if vim.fn.line '.' < vim.fn.line '$' then
    vim.cmd 'm .+1'
    vim.cmd 'normal! =='
  end
end, { silent = true, desc = 'Move line down' })
vim.keymap.set('n', '<A-k>', function()
  if vim.fn.line '.' > 1 then
    vim.cmd 'm .-2'
    vim.cmd 'normal! =='
  end
end, { silent = true, desc = 'Move line up' })
local function move_line_insert(delta)
  local row, col = unpack(vim.api.nvim_win_get_cursor(0))
  local new_row = row + delta
  if new_row < 1 or new_row > vim.fn.line '$' then return end
  local old_indent = vim.fn.indent(row)
  vim.cmd(delta > 0 and 'm .+1' or 'm .-2')
  vim.cmd 'normal! =='
  local new_indent = vim.fn.indent(new_row)
  local line_len = #vim.api.nvim_buf_get_lines(0, new_row - 1, new_row, false)[1]
  local new_col = math.max(0, math.min(col + (new_indent - old_indent), line_len))
  vim.api.nvim_win_set_cursor(0, { new_row, new_col })
end

vim.keymap.set('i', '<A-j>', function() move_line_insert(1) end, { silent = true, desc = 'Move line down' })
vim.keymap.set('i', '<A-k>', function() move_line_insert(-1) end, { silent = true, desc = 'Move line up' })
vim.keymap.set('x', '<A-j>', function()
  if math.max(vim.fn.line 'v', vim.fn.line '.') < vim.fn.line '$' then return ":m '>+1<CR>gv=gv" end
  return ''
end, { expr = true, silent = true, desc = 'Move selection down' })
vim.keymap.set('x', '<A-k>', function()
  if math.min(vim.fn.line 'v', vim.fn.line '.') > 1 then return ":m '<-2<CR>gv=gv" end
  return ''
end, { expr = true, silent = true, desc = 'Move selection up' })

-- Tell Kitty when Neovim is active so Ctrl+Shift+C/V reach Neovim directly
local kitty_group = vim.api.nvim_create_augroup('KittyInEditorVar', { clear = true })
vim.api.nvim_create_autocmd({ 'VimEnter', 'VimResume', 'UIEnter' }, {
  group = kitty_group,
  callback = function()
    if vim.api.nvim_ui_send then vim.api.nvim_ui_send '\x1b]1337;SetUserVar=in_editor=MQ==\007' end
  end,
})
vim.api.nvim_create_autocmd({ 'VimLeave', 'VimSuspend' }, {
  group = kitty_group,
  callback = function()
    if vim.api.nvim_ui_send then vim.api.nvim_ui_send '\x1b]1337;SetUserVar=in_editor\007' end
  end,
})

-- Ctrl+Right jumps to end of line; gg jumps to top line start of text
vim.keymap.set({ 'n', 'x' }, '<C-Right>', '$', { desc = 'End of line' })
vim.keymap.set('i', '<C-Right>', '<End>', { desc = 'End of line' })
vim.keymap.set({ 'n', 'x' }, 'gg', 'gg^', { desc = 'Top line start of text' })

-- Highlight unmatched (), [], {} delimiters so incomplete pairs stand out clearly
do
  local pair_ns = vim.api.nvim_create_namespace 'unmatched-pairs'
  local open_to_close = { ['('] = ')', ['['] = ']', ['{'] = '}' }
  local close_set = { [')'] = true, [']'] = true, ['}'] = true }

  local function in_string_or_comment(buf, row, col, has_ts)
    if has_ts then
      local ok, caps = pcall(vim.treesitter.get_captures_at_pos, buf, row - 1, col - 1)
      if ok and caps then
        for _, cap in ipairs(caps) do
          if cap.capture:find 'string' or cap.capture:find 'comment' then return true end
        end
      end
      return false
    end
    local name = vim.fn.synIDattr(vim.fn.synIDtrans(vim.fn.synID(row, col, 1)), 'name')
    return name == 'String' or name == 'Comment' or name == 'Character'
  end

  local function mark_unmatched(buf, r, c)
    vim.api.nvim_buf_set_extmark(buf, pair_ns, r - 1, c - 1, {
      end_col = c,
      hl_group = 'UnmatchedPair',
      priority = 200,
    })
  end

  local function refresh_pairs(buf)
    if not vim.api.nvim_buf_is_valid(buf) or vim.bo[buf].buftype ~= '' then return end
    vim.api.nvim_buf_clear_namespace(buf, pair_ns, 0, -1)
    local line_count = vim.api.nvim_buf_line_count(buf)
    if line_count > 2000 then return end

    local has_ts = vim.treesitter.highlighter.active[buf] ~= nil
    if has_ts then
      pcall(function()
        local parser = vim.treesitter.get_parser(buf)
        if parser then parser:parse() end
      end)
    end

    local lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
    local stack = {}
    for r, line in ipairs(lines) do
      local pos = 1
      while true do
        local c = line:find('[%(%)%[%]{}]', pos)
        if not c then break end
        pos = c + 1
        local ch = line:sub(c, c)
        if not in_string_or_comment(buf, r, c, has_ts) then
          if open_to_close[ch] then
            table.insert(stack, { r = r, c = c, close = open_to_close[ch] })
          elseif close_set[ch] then
            local match_idx
            for i = #stack, 1, -1 do
              if stack[i].close == ch then
                match_idx = i
                break
              end
            end
            if match_idx then
              while #stack > match_idx do
                local bad = table.remove(stack)
                mark_unmatched(buf, bad.r, bad.c)
              end
              table.remove(stack)
            else
              mark_unmatched(buf, r, c)
            end
          end
        end
      end
    end
    for _, bad in ipairs(stack) do
      mark_unmatched(buf, bad.r, bad.c)
    end
  end

  vim.api.nvim_create_autocmd({ 'BufEnter', 'TextChanged', 'TextChangedI', 'InsertLeave' }, {
    group = vim.api.nvim_create_augroup('unmatched-pairs-hl', { clear = true }),
    callback = function(ev)
      if vim.api.nvim_get_current_buf() == ev.buf then refresh_pairs(ev.buf) end
    end,
  })
end

-- Built-in Treesitter highlighting only when both parser and highlights query exist; otherwise keep built-in :syntax
vim.api.nvim_create_autocmd('FileType', {
  callback = function(ev)
    local lang = vim.treesitter.language.get_lang(ev.match)
    if lang and vim.treesitter.query.get(lang, 'highlights') ~= nil then
      pcall(vim.treesitter.start, ev.buf, lang)
    end
  end,
})

-- Auto-save on edit/leave/focus-loss
vim.api.nvim_create_autocmd({ 'InsertLeave', 'TextChanged', 'CursorHold', 'FocusLost', 'BufLeave', 'VimLeavePre' }, {
  group = vim.api.nvim_create_augroup('auto-save', { clear = true }),
  nested = true,
  callback = function(ev)
    local buf = ev.buf
    if
      vim.api.nvim_buf_is_valid(buf)
      and vim.bo[buf].modified
      and vim.bo[buf].buftype == ''
      and vim.fn.bufname(buf) ~= ''
      and vim.bo[buf].modifiable
      and not vim.bo[buf].readonly
    then
      local ok, err = pcall(vim.api.nvim_buf_call, buf, function() vim.cmd 'silent update' end)
      if not ok then vim.notify('Auto-save failed: ' .. tostring(err), vim.log.levels.ERROR) end
    end
  end,
})

-- ===== BUILT-IN LSP (Neovim 0.12) =====
vim.diagnostic.config {
  virtual_text = true,
  severity_sort = true,
  float = { border = 'rounded' },
}

vim.api.nvim_create_autocmd('LspAttach', {
  callback = function(ev)
    local map = function(lhs, rhs, desc, mode)
      vim.keymap.set(mode or 'n', lhs, rhs, { buffer = ev.buf, desc = desc })
    end
    map('gd', vim.lsp.buf.definition, 'Definition')
    map('<leader>d', vim.lsp.buf.definition, 'Definition')
    map('<leader>h', vim.lsp.buf.hover, 'Hover doc')
    map('<leader>r', vim.lsp.buf.rename, 'Rename symbol')
    map('<leader>a', vim.lsp.buf.code_action, 'Code action', { 'n', 'x' })
    map('<leader>c', function() vim.lsp.buf.format { async = true } end, 'Format buffer')
    map('<leader>i', vim.diagnostic.setloclist, 'Diagnostics list')
  end,
})

local servers = {
  clangd = {
    cmd = { 'clangd' },
    filetypes = { 'c', 'cpp', 'objc', 'objcpp' },
    root_markers = { '.clangd', 'compile_commands.json', '.git' },
  },
  gopls = {
    cmd = { 'gopls' },
    filetypes = { 'go', 'gomod', 'gowork', 'gotmpl' },
    root_markers = { 'go.work', 'go.mod', '.git' },
  },
  pyright = {
    cmd = { 'pyright-langserver', '--stdio' },
    filetypes = { 'python' },
    root_markers = { 'pyproject.toml', 'setup.py', 'requirements.txt', '.git' },
  },
  ruff = {
    cmd = { 'ruff', 'server' },
    filetypes = { 'python' },
    root_markers = { 'pyproject.toml', 'ruff.toml', '.ruff.toml', '.git' },
    on_attach = function(client) client.server_capabilities.hoverProvider = false end,
  },
  rust_analyzer = {
    cmd = { 'rust-analyzer' },
    filetypes = { 'rust' },
    root_markers = { 'Cargo.toml', '.git' },
  },
  ts_ls = {
    cmd = { 'typescript-language-server', '--stdio' },
    filetypes = { 'javascript', 'javascriptreact', 'typescript', 'typescriptreact' },
    root_markers = { 'package.json', 'tsconfig.json', 'jsconfig.json', '.git' },
  },
  lua_ls = {
    cmd = { 'lua-language-server' },
    filetypes = { 'lua' },
    root_markers = { '.luarc.json', '.luarc.jsonc', '.git' },
    settings = {
      Lua = {
        runtime = { version = 'LuaJIT' },
        workspace = { checkThirdParty = false, library = { vim.env.VIMRUNTIME } },
      },
    },
  },
  marksman = {
    cmd = { 'marksman', 'server' },
    filetypes = { 'markdown' },
    root_markers = { '.marksman.toml', '.git' },
  },
  texlab = {
    cmd = { 'texlab' },
    filetypes = { 'tex', 'plaintex', 'bib' },
    root_markers = { '.latexmkrc', '.git' },
  },
  lemminx = {
    cmd = { 'lemminx' },
    filetypes = { 'xml', 'xsd', 'xsl' },
    root_markers = { '.git' },
  },
}

for name, cfg in pairs(servers) do
  if vim.fn.executable(cfg.cmd[1]) == 1 then
    vim.lsp.config(name, cfg)
    vim.lsp.enable(name)
  end
end
