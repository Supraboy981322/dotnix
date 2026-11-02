" Vim syntax file
" Language: tbd (UNIX VM thing)

if exists("b:current_syntax")
  finish
endif

syntax keyword eeKeyword if else return fn jump asm extern export switch when
syntax keyword eeType byte word doub quad none

syntax match eeNumber "\v<\d+(\.\d+)?>" display
syntax match eeHex "\<0x[0-9A-Fa-f]\+\>" display
syntax region eeString start=/"/ skip=/\\"/ end=/"/

syntax region eeComment start="\\" end="$" contains=NONE

syntax region eeMultiComment start=/\\(/ end=/\\)/ contains=NONE,eeMultiComment

syntax match eeParseNote "@\<\w\+\>" display contains=NONE

syntax region eeBlock start=/{/ end=/}/ contains=ALL

syntax match eeLabel "\s*[a-zA-Z_][a-zA-Z0-9_]*\s*:" display contains=NONE

syntax match eeFnCall "[a-zA-Z_][a-zA-Z0-9_]*\s*(" display contains=ALLBUT,eeKeyword
syntax match eeDeclName /\zs[a-zA-Z_][a-zA-Z0-9_]*\ze\s*=/ contained display
syntax match eeFnDecl "\v<\w*>(\s*\=\s*)\s*fn" transparent contains=ALLBUT,eeFnCall

syntax region eePreProc start=/^#/ end=/$/ contains=NONE,eeString

syntax match eeDelim "[;,.{}()]"
syntax match eeDelim "\["
syntax match eeDelim "\]"
syntax match eeOperator "[+!~^*-/<>=$&%|]"
syntax match eeOperator "\.\$"

highlight default link eeKeyword Keyword
highlight default link eeType Type
highlight default link eeNumber Number
highlight default link eeHex Number
highlight default link eeString String
highlight default link eeComment Comment
highlight default link eeMultiComment Comment
highlight default link eeParseNote Special
highlight default link eeLabel Label
highlight default link eeOperator Operator
highlight default link eeDelim Delimiter
highlight default link eeDeclName Function
highlight default link eeFnDecl Function
highlight default link eeFnCall Function
highlight default link eePreProc PreProc

let b:current_syntax = "ee"
