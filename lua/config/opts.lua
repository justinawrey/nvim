-- Use PowerShell for :terminal on Windows. Prefer PowerShell 7 when installed.
if vim.fn.has('win32') == 1 then
  local has_pwsh = vim.fn.executable('pwsh') == 1
  vim.opt.shell = has_pwsh and 'pwsh' or 'powershell'

  -- Use PowerShell syntax and UTF-8 for :!, filters, and :make as well.
  local cmdflag = '-NoLogo -NoProfile -Command '
    .. '[Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();'
    .. "$PSDefaultParameterValues['Out-File:Encoding']='utf8';"
  if has_pwsh then
    cmdflag = cmdflag .. "$PSStyle.OutputRendering='PlainText';"
  end
  vim.opt.shellcmdflag = cmdflag
  vim.opt.shellpipe = '> %s 2>&1'
  vim.opt.shellquote = ''
  vim.opt.shellxquote = ''
  vim.opt.shelltemp = false
end

-- Get line numbers.
vim.opt.number = true

-- vim.opt.messagesopt = 'wait:0,history:500'

-- Folds should start open.
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99

-- Use spaces instead of tabs, and make them not huge.
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
vim.opt.expandtab = true

-- Force vertical split panes to split to the right.
vim.opt.splitright = true

-- Force horizontal split panes to split below.
vim.opt.splitbelow = true

-- Never auto-equalize windows. A split then divides only the window it came from
-- (perfectly in half), and closing a window hands its space back to its sibling,
-- so other panes keep their sizes no matter how splits are opened or closed.
vim.opt.equalalways = false

-- Don't auto-widen the window being entered (default is 20 columns, which steals
-- space from neighbours and skews the halves above). Navigation no longer resizes.
vim.opt.winwidth = 1

-- Rounded diagnostic window borders that are easier to see.
vim.opt.winborder = 'rounded'

-- Make clipboard operations universal, e.g. work with yanking.
vim.opt.clipboard = 'unnamedplus'

-- Disable keystroke flashing in the bottom right.
vim.opt.showcmd = false

-- Ignore casing while searching, UNLESS
-- \C or one or more capital letters in the search term.
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- Keep signcolumn on by default,
-- which prevents 'width flashing'.
vim.opt.signcolumn = 'yes'

-- Decrease update time and mapped sequence wait time.
vim.opt.updatetime = 250
vim.opt.timeoutlen = 250

-- Minimal number of screen lines to keep above and below the cursor.
vim.opt.scrolloff = 10

-- :))))))
vim.opt.swapfile = false

-- Force a global statusbar.
vim.opt.laststatus = 3

vim.cmd('colorscheme gruvbox')

-- NOTE: WinBar/WinBarNC are set in config.winbar.
-- Match signcolumn background to the editor background.
vim.api.nvim_set_hl(0, 'SignColumn', { bg = '#282828' })

-- Virtual text diagnostics to the right of problematic lines.
vim.diagnostic.config({ virtual_text = true })

-- Control line numbers and signcolumn based on buffer type.
local no_number = { terminal = true, nofile = true, prompt = true }
vim.api.nvim_create_autocmd({ 'BufEnter', 'WinEnter', 'TermOpen' }, {
  callback = function()
    vim.schedule(function()
      if no_number[vim.bo.buftype] then
        vim.opt_local.number = false
        vim.opt_local.signcolumn = 'no'
      else
        vim.opt_local.number = true
        vim.opt_local.signcolumn = 'yes'
      end
    end)
  end,
})
