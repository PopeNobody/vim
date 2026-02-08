<<<<<<< HEAD
vim9script

# Vim syntax file.
# Language:    Haredoc (Hare documentation format)
# Maintainer:  Amelia Clarke <selene@perilune.dev>
# Last Change: 2026 Jan 24
# Upstream:    https://git.sr.ht/~sircmpwn/hare.vim
||||||| parent of 2ea917e02 (updated to match vim/master)
" Vim syntax file.
" Language:    Haredoc (Hare documentation format)
" Maintainer:  Amelia Clarke <selene@perilune.dev>
" Last Change: 2024-05-10
" Upstream:    https://git.sr.ht/~selene/hare.vim
=======
vim9script

# Vim syntax file.
# Language:    Haredoc (Hare documentation format)
# Maintainer:  Amelia Clarke <selene@perilune.dev>
# Last Change: 2025 Aug 14
# Upstream:    https://git.sr.ht/~sircmpwn/hare.vim
>>>>>>> 2ea917e02 (updated to match vim/master)

if exists('b:current_syntax')
  finish
endif

# Syntax {{{1
syn case match
syn iskeyword @,48-57,_

<<<<<<< HEAD
# Embedded code samples.
syn region haredocCode excludenl start='\v%(^\s*\t)@<=' end='$' contains=@NoSpell display
||||||| parent of 2ea917e02 (updated to match vim/master)
" Code samples.
syn region haredocCodeSample excludenl start='\t\zs' end='$' contains=@NoSpell display
=======
# Embedded code samples.
syn region haredocCode start='\t\zs' end='$' contains=@NoSpell display
>>>>>>> 2ea917e02 (updated to match vim/master)

<<<<<<< HEAD
# References to other declarations and modules.
syn match haredocSpecial '\v\[\[\h\w*%(::\h\w*)*%(::)?]]' contains=@NoSpell display
||||||| parent of 2ea917e02 (updated to match vim/master)
" References to other declarations and modules.
syn region haredocRef start='\[\[' end=']]' contains=haredocRefValid,@NoSpell display keepend oneline
syn match haredocRefValid '\v\[\[\h\w*%(::\h\w*)*%(::)?]]' contained contains=@NoSpell display
=======
# References to other declarations and modules.
syn match haredocRef '\v\[\[\h\w*%(::\h\w*)*%(::)?]]' contains=@NoSpell display
>>>>>>> 2ea917e02 (updated to match vim/master)

# Miscellaneous.
syn keyword haredocTodo FIXME TODO XXX

<<<<<<< HEAD
# Default highlighting {{{1
hi def link haredocCode Comment
hi def link haredocSpecial Special
||||||| parent of 2ea917e02 (updated to match vim/master)
" Default highlighting {{{1
hi def link haredocCodeSample Comment
hi def link haredocRef Error
hi def link haredocRefValid Special
=======
# Default highlighting {{{1
hi def link haredocCode Comment
hi def link haredocRef Special
>>>>>>> 2ea917e02 (updated to match vim/master)
hi def link haredocTodo Todo

<<<<<<< HEAD
# Highlight incorrect whitespace by default.
syn match haredocSpaceError excludenl '\s\+$' containedin=ALL display
syn match haredocSpaceError '.\zs \+\ze\t' containedin=ALL display
if get(g:, 'hare_space_error', 1)
  hi! def link haredocSpaceError Error
else
  hi! def link haredocSpaceError NONE
endif

b:current_syntax = 'haredoc'

# vim: fdm=marker et sts=2 sw=2 ts=8 tw=80
||||||| parent of 2ea917e02 (updated to match vim/master)
" vim: et sts=2 sw=2 ts=8
=======
# Highlight incorrect whitespace by default.
syn match haredocSpaceError '\s\+$' containedin=ALL display
syn match haredocSpaceError '^ \zs \+\ze\t' containedin=ALL display
syn match haredocSpaceError '[^ ]\zs \+\ze\t' containedin=ALL display
if get(g:, 'hare_space_error', 1)
  hi! def link haredocSpaceError Error
else
  hi! def link haredocSpaceError NONE
endif

b:current_syntax = 'haredoc'

# vim: fdm=marker et sts=2 sw=2 ts=8 tw=80
>>>>>>> 2ea917e02 (updated to match vim/master)
