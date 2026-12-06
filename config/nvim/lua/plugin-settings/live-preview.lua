local h = require('helpers')
local keys = {
  { 'n', '<Leader>mps', ':LivePreview start<CR>' },
  { 'n', '<Leader>mpc', ':LivePreview close<CR>' },
  { 'n', '<Leader>mpp', ':LivePreview pick<CR>' },
}
h.map_keys(keys)
