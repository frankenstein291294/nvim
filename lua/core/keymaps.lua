--[[-- MAP LEADER --]]
vim.g.mapleader = ';'

--[[-- FUNTION TO MAPPING --]]
local mapper = function(mode, key, result)
    vim.keymap.set(mode, key, result, {noremap = true, silent = true})
  --vim.api.nvim_set_keymap(mode, key, result, {noremap = true, silent = true})
end


--[[-- GLOBAL MAPPING --]]
--Save File
mapper("n", "<Leader>w", ":w<CR>")
--Quit file
mapper("n", "<Leader>q", ":q<CR>")
--Quit all files
mapper("n", "<Leader>z", ":qa<CR>")
--Clear nohlsearch
mapper("n", "<Leader>ch", ":nohlsearch<CR>")


--[[-- GLOBAL TO DELETE WITHOUT AFFECT CLIPBOARD --]]
-- vim.keymap.set({'n', 'v'}, 'd', '"_d', { noremap = true })
-- vim.keymap.set({'n', 'v'}, 'dd', '"_dd', { noremap = true })
-- vim.keymap.set({'n', 'v'}, 'D', '"_D', { noremap = true })
-- vim.keymap.set({'n', 'v'}, 'x', '"_x', { noremap = true })

-- Mapea 'y' y 'Y' para que copien al portapapeles del sistema setting in global config clipboard = ""
-- vim.keymap.set({'n', 'v'}, 'y', '"+y', { noremap = true })
-- vim.keymap.set('n', 'Y', '"+Y', { noremap = true })

--[[-- TABS --]]
--Next tab
--mapper("n", "<TAB>", "gt")
--Prev tab
--mapper("n", "<S-TAB>", "gT")
--Move next tab
mapper("n", "<Leader>.", ":tabmove +<CR>")
--Move prev tab
mapper("n", "<Leader>,", ":tabmove -<CR>")
--New tab
mapper("n", "<Leader>nt", ":tabnew<CR>")
mapper("n", "<Leader>tc", ":tabclose<CR>")
mapper('n', 't[', '<Cmd>tabprevious<CR>')
mapper('n', 't]', '<Cmd>tabnext<CR>')


--[[-- BUFFERS --]]
--Delete buffers
mapper("n", "<Leader>bd", ":bd<CR>")
--List buffers
mapper("n", "<Leader>bl", ":buffers<CR>")
--Buffer next
--mapper("n", "<Leader>bn", ":bnext<CR>")
mapper("n", "<TAB>", ":BufferLineCycleNext<CR>")
--Buffer previous
--mapper("n", "<Leader>bp", ":bprevious<CR>")
mapper("n", "<S-TAB>", ":BufferLineCyclePrev<CR>")
--Move next buffer
mapper("n", "<Leader>.", ":BufferLineMoveNext<CR>")
--Move prev buffer
mapper("n", "<Leader>,", ":BufferLineMovePrev<CR>")


--[[-- TODO COMMENTS --]]
--Opens all todos
mapper("n", "<Leader>tl", ":TodoLocList<CR>")


--[[-- TOGGLETERM --]]
mapper("n", "<Leader>sh", ":ToggleTerm<CR>")
--vim.api.nvim_set_keymap('t', '<Esc>', '<C-\\><C-n>', {noremap = true})
vim.api.nvim_create_autocmd("TermOpen", {
    callback = function(args)
        -- Solo actúa si el buffer es de ToggleTerm
        if vim.bo[args.buf].filetype == "toggleterm" then
            vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", {
                buffer = args.buf,
                noremap = true,
                silent = true,
            })
        end
    end,
})


--[[-- FLOATERM --]]
mapper('n', '<Leader>r', ':FloatermToggle<CR>')


--[[-- SPLITS --]]
--Open split vertical
mapper("n", "<Leader>v", ":vsp<CR>")
--Open split horizontal
mapper("n", "<Leader>x", ":sp<CR>")
--Open split konsole
--mapper("n", "<Leader>sh", ":split<CR>:ter<CR>:resize 10<CR>")


--[[-- RESIZE AREAS --]]
mapper("n", "<S-h>", ":vertical resize -2<CR>")
mapper("n", "<S-l>", ":vertical resize +2<CR>")
mapper("n", "<S-k>", ":resize -2<CR>")
mapper("n", "<S-j>", ":resize +2<CR>")


--[[-- MOVE LINES OF CODE --]]
mapper("n", "_", ":m .-2<CR>==")
mapper("n", "+", ":m .+1<CR>==")
mapper("v", "_", ":m '<-2<CR>gv=gv'")
mapper("v", "+", ":m '>+1<CR>gv=gv'")

--[[-- DUPPLY LINE --]]
mapper("n", "<Leader>dl", ":t.<CR>")


--[[-- OPEN BROWSERS --]]
--Open Firefox
mapper("n", "<F12>f", ":exe ':silent !firefox % &'<CR>")
--Open Firefox developer edition
mapper("n", "<F12>d", ":exe ':silent !/opt/firefox-developer-edition/firefox % &'<CR>")
--Open Google chrome
mapper("n", "<F12>g", ":exe ':silent !google-chrome % &'<CR>")
--Open brave
mapper("n", "<F12>b", ":exe ':silent !brave-browser-stable % &'<CR>")


--[[-- OPEN FILES CONF --]]
--Open file conf of lua
mapper("n", "<F4>", ":e ~/.config/nvim/init.lua<CR>")


--[[-- FZF --]]
mapper("n", "<Leader>f", ":FzfLua files<CR>")


--[[-- NVIM TREE --]]
mapper("n", "<Leader>e", ":NvimTreeToggle<CR>")
mapper("n", "<Leader>nf", ":NvimTreeFindFile<CR>")
mapper("n", "<Leader>nc", ":NvimTreeCollapse<CR>")
mapper("n", "<Leader>nr", ":NvimTreeFocus<CR>")


--[[-- RANGER --]]
--mapper("n", "<Leader>r", ":RnvimrToggle<CR>")


--[[-- VIMSTARTIFY --]]
--Main screen
mapper("n", "<Leader>ms", ":Startify<CR>");
--Save session
mapper("n", "<Leader>ss", ":SSave<CR>");
--Load session
mapper("n", "<Leader>sl", ":SLoad<CR>");
--Close session
mapper("n", "<Leader>sc", ":SClose<CR>");
--Delete session
mapper("n", "<Leader>sd", ":SDelete<CR>");



--[[-- BOOKMARKS --]]
vim.g.bookmark_no_default_key_mappings = 0
mapper('n', '<Leader>bm', '<Plug>BookmarkToggle')
mapper('n', '<Leader>bi', '<Plug>BookmarkAnnotate')
mapper('n', '<Leader>ba', '<Plug>BookmarkShowAll')
mapper('n', '<Leader>bj', '<Plug>BookmarkNext')
mapper('n', '<Leader>bk', '<Plug>BookmarkPrev')
mapper('n', '<Leader>bc', '<Plug>BookmarkClear')
mapper('n', '<Leader>bx', '<Plug>BookmarkClearAll')
mapper('n', '<Leader>kk', '<Plug>BookmarkMoveUp')
mapper('n', '<Leader>jj', '<Plug>BookmarkMoveDown')
mapper('n', '<Leader>gg', '<Plug>BookmarkMoveToLine')


--[[-- NERD COMMENT --]]
-- *** Comment actual line or selected
mapper('n', '<Leader>cc', 'NERDCommenterComment<CR>')
-- *** Equal of cc but anidate
mapper('n', '<Leader>cn', 'NERDCommenterNested<CR>')
-- *** Comment selected line with a pretty design with block format
mapper('n', '<Leader>cy', 'NERDCommenterYank<CR>')
-- *** Comment the actual line since cursor to final
mapper('n', '<Leader>c$', 'NERDCommenterToEOL<CR>')
-- *** Add delimiter of comment to final of line and go mode of insert
mapper('n', '<Leader>cA', 'NERDCommenterAppend<CR>')
-- *** Delete comment of lineDCommenterComment
mapper('n', '<Leader>cu', 'NERDCommenterUncomment<CR>')


--[[-- COC MARKDOWN --]]
mapper("n", "<Leader>om", ":CocCommand markdown-preview-enhanced.openPreview<CR>");


--[[ Comfortable motion --]]
vim.g.comfortable_motion_scroll_down_key = "j"
vim.g.comfortable_motion_scroll_up_key = "k"
mapper({'n', 'v'}, '<ScrollWheelDown>', ':call comfortable_motion#flick(30)<CR>')
mapper({'n', 'v'}, '<ScrollWheelUp>', ':call comfortable_motion#flick(-30)<CR>')


