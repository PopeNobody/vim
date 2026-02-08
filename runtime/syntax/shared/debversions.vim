" Vim syntax file
" Language:     Debian version information
" Maintainer:   Debian Vim Maintainers
<<<<<<< HEAD
" Last Change:  2026 Jan 01
||||||| parent of 2ea917e02 (updated to match vim/master)
" Last Change:  2025 Apr 24
=======
" Last Change:  2025 Oct 26
>>>>>>> 2ea917e02 (updated to match vim/master)
" URL: https://salsa.debian.org/vim-team/vim-debian/blob/main/syntax/shared/debversions.vim

let s:cpo = &cpo
set cpo-=C

" Version names that are upcoming or released and still within the standard support window
let g:debSharedSupportedVersions = [
      \ 'oldstable', 'stable', 'testing', 'unstable', 'experimental', 'sid', 'rc-buggy',
      \ 'bookworm', 'trixie', 'forky', 'duke',
      \
<<<<<<< HEAD
      \ 'jammy', 'noble', 'questing', 'resolute',
||||||| parent of 2ea917e02 (updated to match vim/master)
      \ 'focal', 'jammy', 'noble', 'oracular', 'plucky', 'questing',
=======
      \ 'jammy', 'noble', 'plucky', 'questing', 'resolute',
>>>>>>> 2ea917e02 (updated to match vim/master)
      \ 'devel'
      \ ]
" Historic version names, no longer under standard support
let g:debSharedUnsupportedVersions = [
      \ 'buzz', 'rex', 'bo', 'hamm', 'slink', 'potato',
      \ 'woody', 'sarge', 'etch', 'lenny', 'squeeze', 'wheezy',
      \ 'jessie', 'stretch', 'buster', 'bullseye',
      \
      \ 'warty', 'hoary', 'breezy', 'dapper', 'edgy', 'feisty',
      \ 'gutsy', 'hardy', 'intrepid', 'jaunty', 'karmic', 'lucid',
      \ 'maverick', 'natty', 'oneiric', 'precise', 'quantal', 'raring', 'saucy',
      \ 'trusty', 'utopic', 'vivid', 'wily', 'xenial', 'yakkety', 'zesty',
<<<<<<< HEAD
      \ 'artful', 'bionic', 'cosmic', 'disco', 'eoan', 'focal', 'groovy',
      \ 'hirsute', 'impish', 'kinetic', 'lunar', 'mantic', 'oracular',
      \ 'plucky', ]
||||||| parent of 2ea917e02 (updated to match vim/master)
      \ 'artful', 'bionic', 'cosmic', 'disco', 'eoan', 'groovy',
      \ 'hirsute', 'impish', 'kinetic', 'lunar', 'mantic',
      \ ]
=======
      \ 'artful', 'bionic', 'cosmic', 'disco', 'eoan', 'focal', 'groovy',
      \ 'hirsute', 'impish', 'kinetic', 'lunar', 'mantic', 'oracular',
      \ ]
>>>>>>> 2ea917e02 (updated to match vim/master)

let &cpo=s:cpo
