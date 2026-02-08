<<<<<<< HEAD
vim9script

# Vim filetype plugin.
# Language:    Haredoc (Hare documentation format)
# Maintainer:  Amelia Clarke <selene@perilune.dev>
# Last Change: 2026 Jan 24
# Upstream:    https://git.sr.ht/~sircmpwn/hare.vim
||||||| parent of 2ea917e02 (updated to match vim/master)
" Vim filetype plugin.
" Language:     Haredoc (Hare documentation format)
" Maintainer:   Amelia Clarke <selene@perilune.dev>
" Last Updated: 2024-05-02
" Upstream:     https://git.sr.ht/~selene/hare.vim
=======
vim9script

# Vim filetype plugin.
# Language:     Haredoc (Hare documentation format)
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
setlocal comments=:\	
<<<<<<< HEAD
setlocal commentstring=\	%s
setlocal formatlistpat=^\\s*-\\s\\+
||||||| parent of 2ea917e02 (updated to match vim/master)
setlocal formatlistpat=^\ \\?-\ 
=======
setlocal commentstring=\	%s
setlocal formatlistpat=^-\ 
>>>>>>> 2ea917e02 (updated to match vim/master)
setlocal formatoptions+=tnlj formatoptions-=c formatoptions-=q
b:undo_ftplugin ..= ' | setl cms< com< flp< fo<'

<<<<<<< HEAD
# Locate Hare modules.
&l:includeexpr = 'trim(v:fname, ":", 2)->substitute("::", "/", "g")'
||||||| parent of 2ea917e02 (updated to match vim/master)
" Search for Hare modules.
setlocal includeexpr=hare#FindModule(v:fname)
=======
# Locate Hare modules.
setlocal includeexpr=hare#IncludeExpr()
>>>>>>> 2ea917e02 (updated to match vim/master)
setlocal isfname+=:
<<<<<<< HEAD
&l:path = ',,' .. hare#GetPath()
b:undo_ftplugin ..= ' | setl inex< isf< pa<'
||||||| parent of 2ea917e02 (updated to match vim/master)
setlocal suffixesadd=.ha
=======
&l:path = ',,' .. hare#GetPath()
setlocal suffixesadd=.ha
b:undo_ftplugin ..= ' | setl inex< isf< pa< sua<'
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
  augroup HaredocSpaceError
    autocmd!
    autocmd InsertEnter * hi link haredocSpaceError NONE
    autocmd InsertLeave * hi link haredocSpaceError Error
  augroup END
endif

# vim: et sts=2 sw=2 ts=8 tw=80
