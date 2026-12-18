" Vim syntax file
" Language: Oskar

if exists("b:current_syntax")
   finish
endif

sy keyword oskarKeyword if else return fn jump asm extern export switch when until container defer escape again forever readonly
sy keyword oskarType byte word doub quad none

sy keyword oskarHelperWord yes no

sy match oskarNumber "\v<\d+(\.\d+)?>" display
sy match oskarNumberError /[0-9]\([0-9a-zA-Z_]\&[^oxb0-9_]\)\?\([0-9a-zA-Z_]\&[^0-9_]\)\+/ display contains=NONE
sy match oskarHex "\<0x[0-9A-Fa-f_]\+\>" display contains=NONE
sy match oskarBinary "\<0b[01_]\+\>" display contains=NONE
sy match oskarOctal "\<0o[0-7_]\+\>" display contains=NONE

sy region oskarSingleQuote start=/'/ skip=/\\'/ end=/'/
sy region oskarString start=/"/ skip=/\\"/ end=/"/

sy region oskarComment start="\\" end="$" contains=NONE

" TODO: these should be recursive
sy region oskarMultiComment start=/\\(/ end=/)/ contains=NONE,oskarMultiComment

sy match oskarParseNote "@\<\w\+\>" display contains=NONE

sy region oskarBlock start=/{/ end=/}/ contains=ALL

:sy match oskarLabel "\s*[a-zA-Z_][a-zA-Z0-9_]*\s*:" display contains=NONE
:sy match oskarLabel "\s*:" display contains=NONE

sy match oskarConstant "\<[A-Z_]\?[A-Z0-9_]\+\>" display contains=NONE
sy match oskarTypeIdent "\<[A-Z_][a-zA-Z0-9_]\+\>" display contains=NONE,oskarConstant

sy match oskarFnCall "[a-zA-Z_][a-zA-Z0-9_]*\s*(" display contains=ALLBUT,oskarKeyword
sy match oskarDeclName /\zs[a-zA-Z_][a-zA-Z0-9_]*\ze\s*=/ contained display
sy match oskarFnDecl "\v<\w*>(\s*\=\s*)\s*fn" transparent contains=ALLBUT,oskarFnCall,oskarFnDecl

sy region oskarPreProc start=/#/ end=/$/ contains=NONE,oskarString

sy match oskarDelim "[;,.{}()]"
sy match oskarDelim "\["
sy match oskarDelim "\]"
sy match oskarOperator "[+!~^*-/<>=$&%|]"
sy match oskarOperator "\.\$"

hi def link oskarKeyword Keyword
hi def link oskarType Type
hi def link oskarNumber Number
hi def link oskarNumberError Error
hi def link oskarSingleQuote Number
hi def link oskarHex Number
hi def link oskarBinary Number
hi def link oskarOctal Number
hi def link oskarString String
hi def link oskarComment Comment
hi def link oskarMultiComment Comment
hi def link oskarParseNote Special
hi def link oskarLabel Label
hi def link oskarOperator Operator
hi def link oskarDelim Delimiter
hi def link oskarDeclName Function
hi def link oskarFnDecl Function
hi def link oskarFnCall Function
hi def link oskarPreProc PreProc
hi def link oskarTypeIdent Type
hi def link oskarHelperWord Number
hi def link oskarConstant Number

let b:current_syntax = "oskar"
