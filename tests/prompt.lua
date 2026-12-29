-- Run from the repository root with nvim --headless -u NONE -i NONE -l tests/prompt.lua
vim.opt.runtimepath:prepend(vim.fn.getcwd())
require('fastaction').setup { register_ui_select = true }

local api = vim.api
local items = { 'Fix\nmore', 'Skip' }
local choice, index
vim.ui.select(items, { prompt = 'Project found\r\nLoad this project?\nChoose:' }, function(item, i)
    choice, index = item, i
end)

local lines = api.nvim_buf_get_lines(0, 0, -1, true)
assert(lines[1] == ' Project found')
assert(lines[2] == ' Load this project?')
assert(lines[3] == ' Choose:')
local width = vim.fn.strdisplaywidth(lines[2]) + 1
assert(api.nvim_win_get_width(0) == width)
assert(lines[4] == string.rep('─', width))
assert(api.nvim_win_get_height(0) == 7)
assert(lines[6] == '     more')

local key = assert(lines[7]:match '^ %[(.)%] Skip')
api.nvim_feedkeys(key, 'mx', false)
assert(choice == items[2] and index == 2)
