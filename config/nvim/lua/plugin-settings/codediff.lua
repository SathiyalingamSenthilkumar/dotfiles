local status_ok, cd = pcall(require, 'codediff')
if not status_ok then
  return
end

cd.setup({
  keymaps = {
    view = {
      -- Keep <Leader>b and <Leader>h free for bufferline and window moves
      toggle_explorer = '<Leader>cde',
      focus_explorer = '<Leader>cdE',
      -- Same keys as the gitsigns hunk maps
      stage_hunk = '<Leader>gs',
      unstage_hunk = '<Leader>gu',
      discard_hunk = '<Leader>gr',
    },
  },
})

local h = require('helpers')
local keys = {
  { 'n', '<Leader>cdd', ':CodeDiff<CR>' },
  { 'n', '<Leader>cdl', ':CodeDiff HEAD~1<CR>' },
  { 'n', '<Leader>cdL', ':CodeDiff HEAD~1 HEAD<CR>' },
  { 'n', '<Leader>cdm', ':CodeDiff main...<CR>' },
  { 'n', '<Leader>cdr', ':CodeDiff ', { silent = false } },
  { 'n', '<Leader>cdh', ':CodeDiff history<CR>' },
  { 'n', '<Leader>cdH', ':CodeDiff history main..HEAD<CR>' },
  { 'n', '<Leader>cdf', ':CodeDiff history %<CR>' },
}
h.map_keys(keys)
