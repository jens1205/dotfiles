" Commit with the existing commit message in COMMIT_EDITMSG
" see https://github.com/tpope/vim-fugitive/issues/2242
nnoremap <buffer> ctc :<C-U>Git commit --edit -F <C-R>=fnameescape(FugitiveGitPath(FugitiveFind('.git/COMMIT_EDITMSG')))<CR><CR>
