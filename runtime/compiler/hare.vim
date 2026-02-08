vim9script

<<<<<<< HEAD
# Vim compiler file.
# Compiler:    Hare
# Maintainer:  Amelia Clarke <selene@perilune.dev>
# Last Change: 2026 Jan 24
# Upstream:    https://git.sr.ht/~sircmpwn/hare.vim

if exists('g:current_compiler')
||||||| parent of 2ea917e02 (updated to match vim/master)
if exists('current_compiler')
=======
# Vim compiler file.
# Compiler:    Hare
# Maintainer:  Amelia Clarke <selene@perilune.dev>
# Last Change: 2025 Sep 06
# Upstream:    https://git.sr.ht/~sircmpwn/hare.vim

if exists('g:current_compiler')
>>>>>>> 2ea917e02 (updated to match vim/master)
  finish
endif
<<<<<<< HEAD
g:current_compiler = 'hare'
||||||| parent of 2ea917e02 (updated to match vim/master)
let current_compiler = 'hare'

let s:cpo_save = &cpo
set cpo&vim
=======
>>>>>>> 2ea917e02 (updated to match vim/master)

if filereadable('Makefile') || filereadable('makefile')
  CompilerSet makeprg=make
else
<<<<<<< HEAD
  const makeprg = 'hare build ' .. get(g:, 'hare_makeprg_params', '-q')
  execute 'CompilerSet makeprg=' .. escape(makeprg, ' "\|')
||||||| parent of 2ea917e02 (updated to match vim/master)
  CompilerSet makeprg=hare\ build
=======
  const makeprg = 'hare build '
    .. get(b:, 'hare_makeprg_params', get(g:, 'hare_makeprg_params', '-q'))
  execute 'CompilerSet makeprg=' .. escape(makeprg, ' "\|')
>>>>>>> 2ea917e02 (updated to match vim/master)
endif

CompilerSet errorformat=
<<<<<<< HEAD
  \%E%o:%l:%v:\ error:\ %m,
  \%E%o:%l:%v:\ syntax\ error:\ %m,
  \%E%o:%l:%v:\ %\\%%(unexpected\ name\ %\\)%\\@=%m,
  \%C,%C\ %.%#,%C%l\ %.%#,
  \%trror:\ %o:\ %\\%%(%\\h%\\w%\\+%\\%%(::%\\h%\\w%\\+%\\)%#:\ %\\)%\\@=%m,
  \%trror:\ %m,
  \%+EAbort:\ %m%>,
  \%C%.%#,
||||||| parent of 2ea917e02 (updated to match vim/master)
  \%f:%l:%c:\ syntax\ error:\ %m,
  \%f:%l:%c:\ error:\ %m,
=======
  \%o:%l:%v:\ syntax\ error:\ %m,
  \%o:%l:%v:\ error:\ %m,
  \Error:\ %m,
>>>>>>> 2ea917e02 (updated to match vim/master)
  \%-G%.%#

augroup HareQuickFix
  autocmd!
  autocmd QuickFixCmdPost make hare#QuickFixPaths()
  autocmd QuickFixCmdPost lmake hare#QuickFixPaths()
augroup END

<<<<<<< HEAD
# vim: et sts=2 sw=2 ts=8 tw=80
||||||| parent of 2ea917e02 (updated to match vim/master)
" vim: et sts=2 sw=2 ts=8
=======
g:current_compiler = 'hare'

# vim: et sts=2 sw=2 ts=8 tw=80
>>>>>>> 2ea917e02 (updated to match vim/master)
