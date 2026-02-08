<<<<<<< HEAD
vim9script

# Vim filetype plugin.
# Language:    Hare
# Maintainer:  Amelia Clarke <selene@perilune.dev>
# Last Change: 2026 Jan 24
# Upstream:    https://git.sr.ht/~sircmpwn/hare.vim
||||||| parent of 2ea917e02 (updated to match vim/master)
" Vim filetype plugin.
" Language:     Hare
" Maintainer:   Amelia Clarke <selene@perilune.dev>
" Last Updated: 2024 Oct 04
" Upstream:     https://git.sr.ht/~sircmpwn/hare.vim
=======
vim9script

# Vim filetype plugin.
# Language:     Hare
# Maintainer:   Amelia Clarke <selene@perilune.dev>
# Last Updated: 2025 Sep 06
# Upstream:     https://git.sr.ht/~sircmpwn/hare.vim
>>>>>>> 2ea917e02 (updated to match vim/master)

if exists('b:did_ftplugin')
  finish
endif
b:did_ftplugin = 1

# Use the Hare compiler.
compiler hare
b:undo_ftplugin = 'compiler make'

# Formatting settings.
setlocal comments=://
setlocal commentstring=//\ %s
<<<<<<< HEAD
setlocal formatlistpat=^\\s*-\\s\\+
||||||| parent of 2ea917e02 (updated to match vim/master)
setlocal formatlistpat=^\ \\?-\ 
=======
setlocal formatlistpat=^\\s*-\ 
>>>>>>> 2ea917e02 (updated to match vim/master)
setlocal formatoptions+=croqnlj/ formatoptions-=t
b:undo_ftplugin ..= ' | setl cms< com< flp< fo<'

<<<<<<< HEAD
# Locate Hare modules.
&l:include = '\v^\s*use\s+%(\h\w*\s*\=)?'
&l:includeexpr = 'trim(v:fname, ":", 2)->substitute("::", "/", "g")'
||||||| parent of 2ea917e02 (updated to match vim/master)
" Search for Hare modules.
setlocal include=^\\s*use\\>
setlocal includeexpr=hare#FindModule(v:fname)
=======
# Locate Hare modules.
&l:include = '\v^\s*use\s+%(\h\w*\s*\=)?'
setlocal includeexpr=hare#IncludeExpr()
>>>>>>> 2ea917e02 (updated to match vim/master)
setlocal isfname+=:
<<<<<<< HEAD
&l:path = ',,' .. hare#GetPath()
b:undo_ftplugin ..= ' | setl inc< inex< isf< pa<'
||||||| parent of 2ea917e02 (updated to match vim/master)
setlocal suffixesadd=.ha
=======
&l:path = ',,' .. hare#GetPath()
setlocal suffixesadd=.ha
b:undo_ftplugin ..= ' | setl inc< inex< isf< pa< sua<'
>>>>>>> 2ea917e02 (updated to match vim/master)

# Follow the official style guide by default.
if get(g:, 'hare_recommended_style', 1)
  setlocal noexpandtab
  setlocal shiftwidth=8
  setlocal softtabstop=0
  setlocal tabstop=8
  setlocal textwidth=80
  b:undo_ftplugin ..= ' | setl et< sts< sw< ts< tw<'
endif

# Highlight incorrect whitespace outside of insert mode.
if get(g:, 'hare_space_error', 1)
  augroup HareSpaceError
    autocmd!
    autocmd InsertEnter * hi link hareSpaceError NONE
    autocmd InsertLeave * hi link hareSpaceError Error
  augroup END
endif

# vim: et sts=2 sw=2 ts=8 tw=80
