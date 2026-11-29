" Vim syntax file
" Language: Oskar

if exists("b:current_syntax")
  finish
endif

syntax keyword oskarKeyword if else return fn jump asm extern export switch when until
syntax keyword oskarType byte word doub quad none

syntax match oskarNumber "\v<\d+(\.\d+)?>" display
syntax match oskarHex "\<0x[0-9A-Fa-f]\+\>" display
syntax region oskarString start=/"/ skip=/\\"/ end=/"/

syntax region oskarComment start="\\" end="$" contains=NONE

syntax region oskarMultiComment start=/\\(/ end=/\\)/ contains=NONE,oskarMultiComment

syntax match oskarParseNote "@\<\w\+\>" display contains=NONE

syntax region oskarBlock start=/{/ end=/}/ contains=ALL

syntax match oskarLabel "\s*[a-zA-Z_][a-zA-Z0-9_]*\s*:" display contains=NONE

syntax match oskarFnCall "[a-zA-Z_][a-zA-Z0-9_]*\s*(" display contains=ALLBUT,oskarKeyword
syntax match oskarDeclName /\zs[a-zA-Z_][a-zA-Z0-9_]*\ze\s*=/ contained display
syntax match oskarFnDecl "\v<\w*>(\s*\=\s*)\s*fn" transparent contains=ALLBUT,oskarFnCall

syntax region oskarPreProc start=/^#/ end=/$/ contains=NONE,oskarString

syntax match oskarDelim "[;,.{}()]"
syntax match oskarDelim "\["
syntax match oskarDelim "\]"
syntax match oskarOperator "[+!~^*-/<>=$&%|]"
syntax match oskarOperator "\.\$"

highlight default link oskarKeyword Keyword
highlight default link oskarType Type
highlight default link oskarNumber Number
highlight default link oskarHex Number
highlight default link oskarString String
highlight default link oskarComment Comment
highlight default link oskarMultiComment Comment
highlight default link oskarParseNote Special
highlight default link oskarLabel Label
highlight default link oskarOperator Operator
highlight default link oskarDelim Delimiter
highlight default link oskarDeclName Function
highlight default link oskarFnDecl Function
highlight default link oskarFnCall Function
highlight default link oskarPreProc PreProc

let b:current_syntax = "oskar"
