
" hook_add {{{

" config ファイルの場所(nvimとvimで共通にするため)
let g:coc_config_home = expand('~/dotfiles/config/nvim')

" https://raw.githubusercontent.com/neoclide/coc.nvim/master/doc/coc-example-config.vim

" May need for Vim (not Neovim) since coc.nvim calculates byte offset by count
" utf-8 byte sequence
set encoding=utf-8
" Some servers have issues with backup files, see #649
set nobackup
set nowritebackup

" Having longer updatetime (default is 4000 ms = 4s) leads to noticeable
" delays and poor user experience
set updatetime=300

" Always show the signcolumn, otherwise it would shift the text each time
" diagnostics appear/become resolved
set signcolumn=yes

" Use tab for trigger completion with characters ahead and navigate
" NOTE: There's always complete item selected by default, you may want to enable
" no select by `"suggest.noselect": true` in your configuration file
" NOTE: Use command ':verbose imap <tab>' to make sure tab is not mapped by
" other plugin before putting this into your config
inoremap <silent><expr> <TAB>
      \ coc#pum#visible() ? coc#pum#next(1) :
      \ CheckBackspace() ? "\<Tab>" :
      \ coc#refresh()
inoremap <expr><S-TAB> coc#pum#visible() ? coc#pum#prev(1) : "\<C-h>"

" Make <CR> to accept selected completion item or notify coc.nvim to format
" <C-g>u breaks current undo, please make your own choice
inoremap <silent><expr> <CR> coc#pum#visible() ? coc#pum#confirm()
                              \: "\<C-g>u\<CR>\<c-r>=coc#on_enter()\<CR>"

function! CheckBackspace() abort
  let col = col('.') - 1
  return !col || getline('.')[col - 1]  =~# '\s'
endfunction

" Use <c-space> to trigger completion
if has('nvim')
  inoremap <silent><expr> <c-space> coc#refresh()
else
  inoremap <silent><expr> <c-@> coc#refresh()
  inoremap <silent><expr> <c-space> coc#refresh()
endif

" Use `[g` and `]g` to navigate diagnostics
" Use `:CocDiagnostics` to get all diagnostics of current buffer in location list
nmap <silent><nowait> [g <Plug>(coc-diagnostic-prev)
nmap <silent><nowait> ]g <Plug>(coc-diagnostic-next)

" Use K to show documentation in preview window
nnoremap <silent> K :call ShowDocumentation()<CR>

function! ShowDocumentation()
  if CocAction('hasProvider', 'hover')
    call CocActionAsync('doHover')
  else
    call feedkeys('K', 'in')
  endif
endfunction

" Highlight the symbol and its references when holding the cursor
autocmd CursorHold * silent call CocActionAsync('highlight')

augroup mygroup
  autocmd!
  " Setup formatexpr specified filetype(s)
  autocmd FileType typescript,json setl formatexpr=CocAction('formatSelected')
augroup end

" Map function and class text objects
" NOTE: Requires 'textDocument.documentSymbol' support from the language server
xmap if <Plug>(coc-funcobj-i)
omap if <Plug>(coc-funcobj-i)
xmap af <Plug>(coc-funcobj-a)
omap af <Plug>(coc-funcobj-a)
xmap ic <Plug>(coc-classobj-i)
omap ic <Plug>(coc-classobj-i)
xmap ac <Plug>(coc-classobj-a)
omap ac <Plug>(coc-classobj-a)

" Remap <C-f> and <C-b> to scroll float windows/popups
if has('nvim-0.4.0') || has('patch-8.2.0750')
  nnoremap <silent><nowait><expr> <C-f> coc#float#has_scroll() ? coc#float#scroll(1) : "\<C-f>"
  nnoremap <silent><nowait><expr> <C-b> coc#float#has_scroll() ? coc#float#scroll(0) : "\<C-b>"
  inoremap <silent><nowait><expr> <C-f> coc#float#has_scroll() ? "\<c-r>=coc#float#scroll(1)\<cr>" : "\<Right>"
  inoremap <silent><nowait><expr> <C-b> coc#float#has_scroll() ? "\<c-r>=coc#float#scroll(0)\<cr>" : "\<Left>"
  vnoremap <silent><nowait><expr> <C-f> coc#float#has_scroll() ? coc#float#scroll(1) : "\<C-f>"
  vnoremap <silent><nowait><expr> <C-b> coc#float#has_scroll() ? coc#float#scroll(0) : "\<C-b>"
endif

" Use CTRL-S for selections ranges
" Requires 'textDocument/selectionRange' support of language server
nmap <silent> <C-s> <Plug>(coc-range-select)
xmap <silent> <C-s> <Plug>(coc-range-select)

" Add (Neo)Vim's native statusline support
" NOTE: Please see `:h coc-status` for integrations with external plugins that
" provide custom statusline: lightline.vim, vim-airline
set statusline^=%{coc#status()}%{get(b:,'coc_current_function','')}


" Add `:Fold` command to fold current buffer
command! -nargs=? Fold :call     CocAction('fold', <f-args>)

let g:which_key_map = {
  \  'a' : {
  \    'name' : '+action',
  \    '*':  ['<Plug>(coc-codeaction-selected)', 'code action'],
  \    'c' : ['<Plug>(coc-codeaction-cursor)', 'code action at cursor'],
  \    's' : ['<Plug>(coc-codeaction-source)', 'code action for buffer'],
  \    'l' : ['<Plug>(coc-codelens-action)', 'code lens'],
  \    'f' : ['<Plug>(coc-fix-current)', 'code fix'],
  \  },
  \  'r' : {
  \    'name' : '+refactor',
  \    '*' : ['<Plug>(coc-codeaction-refactor-selected)', 'refactor selected'],
  \    'e' : ['<Plug>(coc-codeaction-refactor)', 'refactor'],
  \    'n' : ['<Plug>(coc-rename)', 'rename'],
  \    's' : ['<Plug>(coc-format-selected)', 'format selected'],
  \    'f' : [':call CocActionAsync("format")', 'format all'],
  \    'i' : [':call CocActionAsync("runCommand", "editor.action.organizeImport")', 'organize import'],
  \  },
  \  'g' : {
  \    'name' : '+navigation',
  \    'd' : ['<Plug>(coc-definition)', 'goto definition'],
  \    'y' : ['<Plug>(coc-type-definition)', 'goto type definition'],
  \    'i' : ['<Plug>(coc-implementation)', 'goto implementation'],
  \    'r' : ['<Plug>(coc-references)', 'goto references'],
  \  }
  \}
let g:which_key_map.l = {
  \ 'name' : '+list',
  \  '<CR>' : [':CocList', 'Show list'],
  \  'a' : [':CocList diagnostics', 'Show all diagnostics'],
  \  'e' : [':CocList extensions', 'Manage extensions'],
  \  'c' : [':CocList commands', 'Show commands'],
  \  'o' : [':CocList outline', 'Find symbol of current document'],
  \  'y' : [':CocList -I symbols', 'Search workspace symbols'],
  \  'g' : [':CocList grep', 'Grep'],
  \  'j' : [':CocNext', 'Do default action for next item'],
  \  'k' : [':CocPrev', 'Do default action for previous item'],
  \  'p' : [':CocListResume', 'Resume latest coc list'],
  \ }
call which_key#register('<Space>', "g:which_key_map")

nnoremap <silent> <Space>ls :CocSearch<space>

"nmap <silent> <Space>f <Cmd>call ddu#start({})<CR>
nmap <silent> <Space>b <Cmd>call ddu#start({ 'ui': 'ff', 'sources': [{'name': 'buffer'}] })<CR>

nnoremap <silent><nowait> <Space> :<c-u>WhichKey '<Space>'<CR>
vnoremap <silent><nowait> <Space> :<c-u>WhichKeyVisual '<Space>'<CR>

"nnoremap <silent><nowait> g :<c-u>WhichKey 'g'<CR>
"vnoremap <silent><nowait> g :<c-u>WhichKeyVisual 'g'<CR>
" }}}

