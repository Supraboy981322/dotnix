" Vim syntax file
" Language: kb-asm

if exists("b:current_syntax")
  finish
endif

syntax match kb_asmDelim "[,.]" contains=NONE

syntax match kb_asmNestedLabelUse "\.[0-9A-Za-z_]*" contains=NONE
syntax match kb_asmNestedLabelDecl "\s*.[0-9A-Za-z_]*\s*:" contains=NONE
syntax match kb_asmIdentifier "\<[_A-Za-z][0-9A-Za-z_]\+\>" contains=NONE
syntax match kb_asmLabel "\s*[a-zA-Z_][a-zA-Z0-9_]*\s*:" display contains=NONE

syntax keyword kb_asmTodo TODO FIXME XXX NOTE contained

syntax keyword kb_asmInstruction range mv omit emit rmap set rfn ret rpas ert isdn remt omf once ofn erf jmp eql lt gt iter skip ocbk ncbk
syntax keyword kb_asmType byte half word
syntax keyword kb_asmKeyword strict pass slice

syntax match kb_asmNumber "\v<\d+(\.\d+)?>" contains=NONE
syntax match kb_asmHex "\<0x[0-9A-Fa-f]\+\>" contains=NONE

syntax match kb_asmRegister "\<r[0-9a-fA-F][0-9a-fA-F]\>" contains=NONE
syntax keyword kb_asmSpecialRegister rK rSP rPC rKC rX rI

syntax match kb_asmByteNumber /'\(\\'\|[^'\n]\)\{1,4\}'/ contains=NONE
syntax match kb_asmByteNumberError /'[^'\n]\{5,\}'/ contains=NONE
syntax match kb_asmByteNumberError /'[^'\n]\{0,0\}'/ contains=NONE

syntax region kb_asmComment start="\\" end="$" contains=NONE,kb_asmTodo

highlight default link kb_asmKeyword Keyword
highlight default link kb_asmInstruction Function
highlight default link kb_asmType Type

highlight default link kb_asmDelim Delimiter
highlight default link kb_asmTodo Todo

highlight default link kb_asmSpecialRegister Constant
highlight default link kb_asmRegister Constant

highlight default link kb_asmLabel Identifier
highlight default link kb_asmNestedLabelUse Label
highlight default link kb_asmNestedLabelDecl Label
highlight default link kb_asmIdentifier Identifier

highlight default link kb_asmNumber Number
highlight default link kb_asmHex Number
highlight default link kb_asmByteNumber Number

highlight default link kb_asmByteNumberError Error

highlight default link kb_asmComment Comment

let b:current_syntax = "kb-asm"
