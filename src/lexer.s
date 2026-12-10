.intel_syntax noprefix

.section .rodata
kw_hi:      .asciz "hi"
kw_bye:     .asciz "bye"
kw_bhai:    .asciz "bhai"
kw_ye:      .asciz "ye"
kw_hai:     .asciz "hai"
kw_bol:     .asciz "bol"
kw_agar:    .asciz "agar"
kw_nahi:    .asciz "nahi"
kw_to:      .asciz "to"
kw_warna:   .asciz "warna"
kw_jab:     .asciz "jab"
kw_tak:     .asciz "tak"
kw_bas:     .asciz "bas"
kw_kar:     .asciz "kar"
kw_agla:    .asciz "agla"
kw_dekh:    .asciz "dekh"
kw_sahi:    .asciz "sahi"
kw_galat:   .asciz "galat"
kw_nalla:   .asciz "nalla"
kw_kaam:    .asciz "kaam"
kw_wapas:   .asciz "wapas"
kw_jagah:   .asciz "jagah"
kw_i8:      .asciz "i8"
kw_i16:     .asciz "i16"
kw_i32:     .asciz "i32"
kw_i64:     .asciz "i64"
kw_ank:     .asciz "ank"
kw_ank8:    .asciz "ank8"
kw_ank16:   .asciz "ank16"
kw_ank32:   .asciz "ank32"
kw_ank64:   .asciz "ank64"
kw_f64:     .asciz "f64"
kw_f32:     .asciz "f32"
kw_sach:    .asciz "sach"
kw_shabd:   .asciz "shabd"
kw_khud:    .asciz "khud"
kw_dhancha: .asciz "dhancha"
kw_niyam:   .asciz "niyam"
kw_mangao:  .asciz "mangao"
kw_bahar:   .asciz "bahar"

err_lex_prefix:     .asciz "Lexer error on line "
err_lex_unterm_str: .asciz ": unterminated string literal\n"
err_lex_unterm_cmt: .asciz ": unterminated block comment\n"
err_lex_unknown:    .asciz ": unexpected character\n"
err_lex_float_exp:  .asciz ": invalid float exponent\n"
err_lex_too_many:   .asciz "Lexer error: too many tokens\n"

.section .text

# is_alpha(al: byte) -> rax: 1 if [a-zA-Z_], 0 otherwise
is_alpha:
    cmp al, '_'
    je .Lia_yes
    cmp al, 'a'
    jl .Lia_chk_upper
    cmp al, 'z'
    jle .Lia_yes
.Lia_chk_upper:
    cmp al, 'A'
    jl .Lia_no
    cmp al, 'Z'
    jle .Lia_yes
.Lia_no:
    xor rax, rax
    ret
.Lia_yes:
    mov rax, 1
    ret

# is_digit(al: byte) -> rax: 1 if [0-9], 0 otherwise
is_digit:
    cmp al, '0'
    jl .Lid_no
    cmp al, '9'
    jg .Lid_no
    mov rax, 1
    ret
.Lid_no:
    xor rax, rax
    ret

# is_alnum(al: byte) -> rax: 1 if [a-zA-Z0-9_], 0 otherwise
is_alnum:
    push rbx
    mov bl, al
    call is_alpha
    test rax, rax
    jnz .Lian_yes
    mov al, bl
    call is_digit
    pop rbx
    ret
.Lian_yes:
    mov rax, 1
    pop rbx
    ret

# add_token(rdi: type, rsi: val_or_ptr, rdx: len)
add_token:
    mov rax, qword ptr [tok_count]
    cmp rax, MAX_TOKENS
    jge .Lat_overflow
    mov rcx, TOKEN_SIZE
    imul rcx, rax
    mov r8, qword ptr [cur_token_buf]
    add r8, rcx
    mov qword ptr [r8], rdi
    mov qword ptr [r8 + 8], rsi
    mov qword ptr [r8 + 16], rdx
    mov r9, qword ptr [cur_line]
    mov qword ptr [r8 + 24], r9
    inc rax
    mov qword ptr [tok_count], rax
    ret
.Lat_overflow:
    lea rdi, [err_lex_too_many]
    call print_cstr_stderr
    mov rax, SYS_EXIT
    mov rdi, 1
    syscall

# lex_error(rdi: msg_cstr)
lex_error:
    push rdi
    lea rdi, [err_lex_prefix]
    call print_cstr_stderr
    mov rdi, qword ptr [cur_line]
    call print_int_stderr
    pop rdi
    call print_cstr_stderr
    mov rax, SYS_EXIT
    mov rdi, 1
    syscall

# peek_next_word(rdi: cur_ptr, rsi: end_ptr, rdx: expected_cstr, rcx: expected_len)
# -> rax: new_ptr after word if matched (with r8 = newlines skipped), else 0
peek_next_word:
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov r12, rdi              # cur
    mov r13, rsi              # end
    mov r14, rdx              # expected
    mov r15, rcx              # expected_len
    xor rbx, rbx              # newlines skipped

    # Skip whitespace (at least 1 whitespace char is already guaranteed because previous word ended)
.Lpnw_ws:
    cmp r12, r13
    jge .Lpnw_fail
    mov al, byte ptr [r12]
    cmp al, ' '
    je .Lpnw_ws_adv
    cmp al, '\t'
    je .Lpnw_ws_adv
    cmp al, '\r'
    je .Lpnw_ws_adv
    cmp al, '\n'
    jne .Lpnw_chk_word
    inc rbx
.Lpnw_ws_adv:
    inc r12
    jmp .Lpnw_ws

.Lpnw_chk_word:
    mov rax, r13
    sub rax, r12
    cmp rax, r15
    jl .Lpnw_fail

    # Compare expected_len bytes
    mov rdi, r12
    mov rsi, r15
    mov rdx, r14
    mov rcx, r15
    call streq_len
    test rax, rax
    jz .Lpnw_fail

    # Ensure word boundary after expected_len
    lea rax, [r12 + r15]
    cmp rax, r13
    jge .Lpnw_ok
    mov al, byte ptr [rax]
    call is_alnum
    test rax, rax
    jnz .Lpnw_fail

.Lpnw_ok:
    lea rax, [r12 + r15]
    mov r8, rbx
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.Lpnw_fail:
    xor rax, rax
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# tokenize() - tokenizes src_buffer[0..src_len] into tokens_buf
tokenize:
    lea rax, [tokens_buf]
    mov qword ptr [cur_token_buf], rax
    lea rdi, [src_buffer]
    mov rsi, qword ptr [src_len]
    jmp tokenize_source

# tokenize_into(rdi: source_ptr, rsi: length, rdx: token_buffer)
tokenize_into:
    mov qword ptr [cur_token_buf], rdx
    jmp tokenize_source

# tokenize_source(rdi: source_ptr, rsi: length)
tokenize_source:
    push rbx
    push r12
    push r13
    push r14
    push r15

    mov qword ptr [tok_count], 0
    mov qword ptr [cur_line], 1

    mov r12, rdi              # cur ptr
    lea r13, [rdi + rsi]      # end ptr

.Llex_loop:
    cmp r12, r13
    jge .Llex_eof

    mov al, byte ptr [r12]

    # Whitespace
    cmp al, ' '
    je .Llex_ws
    cmp al, '\t'
    je .Llex_ws
    cmp al, '\r'
    je .Llex_ws
    cmp al, '\n'
    je .Llex_nl

    # Comments
    cmp al, '/'
    jne .Llex_not_slash
    lea rax, [r12 + 1]
    cmp rax, r13
    jge .Llex_not_slash
    mov bl, byte ptr [rax]
    cmp bl, '/'
    je .Llex_line_comment
    cmp bl, '*'
    je .Llex_block_comment
    jmp .Llex_not_slash

.Llex_ws:
    inc r12
    jmp .Llex_loop

.Llex_nl:
    inc qword ptr [cur_line]
    inc r12
    jmp .Llex_loop

.Llex_line_comment:
    add r12, 2
.Llex_lc_loop:
    cmp r12, r13
    jge .Llex_eof
    cmp byte ptr [r12], '\n'
    je .Llex_loop
    inc r12
    jmp .Llex_lc_loop

.Llex_block_comment:
    add r12, 2
.Llex_bc_loop:
    cmp r12, r13
    jge .Llex_bc_unterm
    mov al, byte ptr [r12]
    cmp al, '\n'
    jne .Llex_bc_chk_end
    inc qword ptr [cur_line]
    inc r12
    jmp .Llex_bc_loop
.Llex_bc_chk_end:
    cmp al, '*'
    jne .Llex_bc_next
    lea rax, [r12 + 1]
    cmp rax, r13
    jge .Llex_bc_unterm
    cmp byte ptr [rax], '/'
    jne .Llex_bc_next
    add r12, 2
    jmp .Llex_loop
.Llex_bc_next:
    inc r12
    jmp .Llex_bc_loop
.Llex_bc_unterm:
    lea rdi, [err_lex_unterm_cmt]
    call lex_error

.Llex_not_slash:
    # Reload the current byte: the comment lookahead above clobbers al.
    mov al, byte ptr [r12]

    # String literal ("..." or '...')
    cmp al, '"'
    je .Llex_string
    cmp al, '\''
    je .Llex_string

    # Float literal beginning with '.'
    cmp al, '.'
    je .Llex_float_dot

    # Integer or float literal beginning with a digit
    call is_digit
    test rax, rax
    jnz .Llex_int

    # Identifier / Keyword
    mov al, byte ptr [r12]
    call is_alpha
    test rax, rax
    jnz .Llex_ident

    # Operators & punctuation
    mov al, byte ptr [r12]
    cmp al, '('
    je .Llex_lparen
    cmp al, ')'
    je .Llex_rparen
    cmp al, '{'
    je .Llex_lbrace
    cmp al, '}'
    je .Llex_rbrace
    cmp al, ','
    je .Llex_comma
    cmp al, ';'
    je .Llex_semi
    cmp al, '['
    je .Llex_lbracket
    cmp al, ']'
    je .Llex_rbracket
    cmp al, ':'
    je .Llex_colon
    cmp al, '^'
    je .Llex_bit_xor
    cmp al, '~'
    je .Llex_bit_not

    cmp al, '+'
    je .Llex_plus
    cmp al, '-'
    je .Llex_minus
    cmp al, '*'
    je .Llex_star
    cmp al, '/'
    je .Llex_slash
    cmp al, '%'
    je .Llex_percent
    cmp al, '='
    je .Llex_eq_or_assign
    cmp al, '!'
    je .Llex_not_or_neq
    cmp al, '<'
    je .Llex_lt_or_lte
    cmp al, '>'
    je .Llex_gt_or_gte
    cmp al, '&'
    je .Llex_amp
    cmp al, '|'
    je .Llex_pipe

    lea rdi, [err_lex_unknown]
    call lex_error

.Llex_string:
    mov bl, al                # quote char
    inc r12
    mov r14, r12              # start of string content
.Llex_str_loop:
    cmp r12, r13
    jge .Llex_str_unterm
    mov al, byte ptr [r12]
    cmp al, '\\'
    je .Llex_str_esc
    cmp al, bl
    je .Llex_str_done
    cmp al, '\n'
    jne .Llex_str_next
    inc qword ptr [cur_line]
.Llex_str_next:
    inc r12
    jmp .Llex_str_loop
.Llex_str_esc:
    add r12, 2
    jmp .Llex_str_loop
.Llex_str_done:
    mov rdx, r12
    sub rdx, r14              # len
    mov rsi, r14              # ptr
    mov rdi, TOK_STR
    call add_token
    inc r12                   # skip closing quote
    jmp .Llex_loop
.Llex_str_unterm:
    lea rdi, [err_lex_unterm_str]
    call lex_error

.Llex_int:
    # Check 0x / 0X hex literal
    cmp byte ptr [r12], '0'
    jne .Llex_dec
    lea rax, [r12 + 1]
    cmp rax, r13
    jge .Llex_dec
    mov bl, byte ptr [rax]
    cmp bl, 'x'
    je .Llex_hex
    cmp bl, 'X'
    je .Llex_hex

.Llex_dec:
    mov r14, r12              # start of literal text
    xor r15, r15              # accumulated integer value
.Llex_dec_loop:
    cmp r12, r13
    jge .Llex_dec_done
    movzx rax, byte ptr [r12]
    cmp al, '0'
    jl .Llex_dec_marker
    cmp al, '9'
    jg .Llex_dec_marker
    sub rax, '0'
    imul r15, r15, 10
    add r15, rax
    inc r12
    jmp .Llex_dec_loop
.Llex_dec_marker:
    cmp al, '.'
    je .Llex_float_after_digits
    cmp al, 'e'
    je .Llex_float_exp
    cmp al, 'E'
    je .Llex_float_exp
.Llex_dec_done:
    mov rdi, TOK_INT
    mov rsi, r15
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Llex_float_after_digits:
    inc r12                   # consume '.'
.Llex_float_frac:
    cmp r12, r13
    jge .Llex_float_emit
    movzx rax, byte ptr [r12]
    cmp al, '0'
    jl .Llex_float_exp_chk
    cmp al, '9'
    jg .Llex_float_exp_chk
    inc r12
    jmp .Llex_float_frac
.Llex_float_exp_chk:
    cmp al, 'e'
    je .Llex_float_exp
    cmp al, 'E'
    je .Llex_float_exp
    jmp .Llex_float_emit

# Float literal starting with '.', e.g. .5 or .5e-2
.Llex_float_dot:
    mov r14, r12              # start of literal text
    lea rax, [r12 + 1]
    cmp rax, r13
    jge .Llex_dot
    mov bl, byte ptr [rax]
    cmp bl, '0'
    jl .Llex_dot
    cmp bl, '9'
    jg .Llex_dot
    inc r12                   # consume '.'
.Llex_dot_digits:
    cmp r12, r13
    jge .Llex_float_emit
    movzx rax, byte ptr [r12]
    cmp al, '0'
    jl .Llex_dot_exp_chk
    cmp al, '9'
    jg .Llex_dot_exp_chk
    inc r12
    jmp .Llex_dot_digits
.Llex_dot_exp_chk:
    cmp al, 'e'
    je .Llex_float_exp
    cmp al, 'E'
    je .Llex_float_exp
    jmp .Llex_float_emit

.Llex_float_exp:
    inc r12                   # consume e/E
    cmp r12, r13
    jge .Llex_float_exp_err
    mov al, byte ptr [r12]
    cmp al, '+'
    je .Llex_float_exp_sign
    cmp al, '-'
    jne .Llex_float_exp_digits
.Llex_float_exp_sign:
    inc r12
    cmp r12, r13
    jge .Llex_float_exp_err
.Llex_float_exp_digits:
    movzx rax, byte ptr [r12]
    cmp al, '0'
    jl .Llex_float_exp_err
    cmp al, '9'
    jg .Llex_float_exp_err
.Llex_float_exp_loop:
    inc r12
    cmp r12, r13
    jge .Llex_float_emit
    movzx rax, byte ptr [r12]
    cmp al, '0'
    jl .Llex_float_emit
    cmp al, '9'
    jg .Llex_float_emit
    jmp .Llex_float_exp_loop

.Llex_float_emit:
    mov rdi, TOK_FLOAT
    mov rsi, r14
    mov rdx, r12
    sub rdx, r14
    call add_token
    jmp .Llex_loop

.Llex_float_exp_err:
    lea rdi, [err_lex_float_exp]
    call lex_error

.Llex_hex:
    xor r14, r14              # accumulated value
    add r12, 2
.Llex_hex_loop:
    cmp r12, r13
    jge .Llex_hex_done
    mov al, byte ptr [r12]
    cmp al, '0'
    jl .Llex_hex_done
    cmp al, '9'
    jle .Llex_hex_dig
    cmp al, 'a'
    jl .Llex_hex_up
    cmp al, 'f'
    jg .Llex_hex_done
    sub al, 'a'
    add al, 10
    jmp .Llex_hex_acc
.Llex_hex_up:
    cmp al, 'A'
    jl .Llex_hex_done
    cmp al, 'F'
    jg .Llex_hex_done
    sub al, 'A'
    add al, 10
    jmp .Llex_hex_acc
.Llex_hex_dig:
    sub al, '0'
.Llex_hex_acc:
    movzx rax, al
    shl r14, 4
    add r14, rax
    inc r12
    jmp .Llex_hex_loop
.Llex_hex_done:
    mov rdi, TOK_INT
    mov rsi, r14
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Llex_ident:
    mov r14, r12              # start of ident
.Llex_id_loop:
    inc r12
    cmp r12, r13
    jge .Llex_id_done
    mov al, byte ptr [r12]
    call is_alnum
    test rax, rax
    jnz .Llex_id_loop
.Llex_id_done:
    mov r15, r12
    sub r15, r14              # len of first word

    # Single-word keywords: sahi, galat, nalla
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_sahi]
    mov rcx, 4
    call streq_len
    test rax, rax
    jnz .Lkw_sahi

    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_galat]
    mov rcx, 5
    call streq_len
    test rax, rax
    jnz .Lkw_galat

    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_nalla]
    mov rcx, 5
    call streq_len
    test rax, rax
    jnz .Lkw_nalla

    # Type keywords: i8, i16, i32, i64
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_i8]
    mov rcx, 2
    call streq_len
    test rax, rax
    jnz .Lkw_i8

    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_i16]
    mov rcx, 3
    call streq_len
    test rax, rax
    jnz .Lkw_i16

    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_i32]
    mov rcx, 3
    call streq_len
    test rax, rax
    jnz .Lkw_i32

    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_i64]
    mov rcx, 3
    call streq_len
    test rax, rax
    jnz .Lkw_i64

    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_ank8]
    mov rcx, 4
    call streq_len
    test rax, rax
    jnz .Lkw_i8

    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_ank16]
    mov rcx, 5
    call streq_len
    test rax, rax
    jnz .Lkw_i16

    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_ank32]
    mov rcx, 5
    call streq_len
    test rax, rax
    jnz .Lkw_i32

    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_ank64]
    mov rcx, 5
    call streq_len
    test rax, rax
    jnz .Lkw_i64

    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_ank]
    mov rcx, 3
    call streq_len
    test rax, rax
    jnz .Lkw_i64

    # Float type keywords: f64 (implemented), f32 (reserved)
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_f64]
    mov rcx, 3
    call streq_len
    test rax, rax
    jnz .Lkw_f64

    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_f32]
    mov rcx, 3
    call streq_len
    test rax, rax
    jnz .Lkw_f32

    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_sach]
    mov rcx, 4
    call streq_len
    test rax, rax
    jnz .Lkw_sach

    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_shabd]
    mov rcx, 5
    call streq_len
    test rax, rax
    jnz .Lkw_shabd

    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_khud]
    mov rcx, 4
    call streq_len
    test rax, rax
    jnz .Lkw_khud

    # Multi-word keywords:
    # "hi bhai"
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_hi]
    mov rcx, 2
    call streq_len
    test rax, rax
    jz .Lchk_bye
    mov rdi, r12
    mov rsi, r13
    lea rdx, [kw_bhai]
    mov rcx, 4
    call peek_next_word
    test rax, rax
    jz .Lemit_ident
    add qword ptr [cur_line], r8
    mov r12, rax
    mov rdi, TOK_HI_BHAI
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lchk_bye:
    # "bye bhai"
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_bye]
    mov rcx, 3
    call streq_len
    test rax, rax
    jz .Lchk_bhai_ye_hai
    mov rdi, r12
    mov rsi, r13
    lea rdx, [kw_bhai]
    mov rcx, 4
    call peek_next_word
    test rax, rax
    jz .Lemit_ident
    add qword ptr [cur_line], r8
    mov r12, rax
    mov rdi, TOK_BYE_BHAI
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lchk_bhai_ye_hai:
    # "bhai ye hai"
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_bhai]
    mov rcx, 4
    call streq_len
    test rax, rax
    jz .Lchk_bol
    mov rdi, r12
    mov rsi, r13
    lea rdx, [kw_ye]
    mov rcx, 2
    call peek_next_word
    test rax, rax
    jz .Lemit_ident
    mov rbx, rax              # after "ye"
    push r8
    mov rdi, rbx
    mov rsi, r13
    lea rdx, [kw_hai]
    mov rcx, 3
    call peek_next_word
    pop r9
    test rax, rax
    jz .Lemit_ident
    add r8, r9
    add qword ptr [cur_line], r8
    mov r12, rax
    mov rdi, TOK_BHAI_YE_HAI
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lchk_bol:
    # "bol bhai"
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_bol]
    mov rcx, 3
    call streq_len
    test rax, rax
    jz .Lchk_agar
    mov rdi, r12
    mov rsi, r13
    lea rdx, [kw_bhai]
    mov rcx, 4
    call peek_next_word
    test rax, rax
    jz .Lemit_ident
    add qword ptr [cur_line], r8
    mov r12, rax
    mov rdi, TOK_BOL_BHAI
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lchk_agar:
    # "agar bhai"
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_agar]
    mov rcx, 4
    call streq_len
    test rax, rax
    jz .Lchk_nahi_to
    mov rdi, r12
    mov rsi, r13
    lea rdx, [kw_bhai]
    mov rcx, 4
    call peek_next_word
    test rax, rax
    jz .Lemit_ident
    add qword ptr [cur_line], r8
    mov r12, rax
    mov rdi, TOK_AGAR_BHAI
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lchk_nahi_to:
    # "nahi to bhai"
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_nahi]
    mov rcx, 4
    call streq_len
    test rax, rax
    jz .Lchk_warna
    mov rdi, r12
    mov rsi, r13
    lea rdx, [kw_to]
    mov rcx, 2
    call peek_next_word
    test rax, rax
    jz .Lemit_ident
    mov rbx, rax
    push r8
    mov rdi, rbx
    mov rsi, r13
    lea rdx, [kw_bhai]
    mov rcx, 4
    call peek_next_word
    pop r9
    test rax, rax
    jz .Lemit_ident
    add r8, r9
    add qword ptr [cur_line], r8
    mov r12, rax
    mov rdi, TOK_NAHI_TO_BHAI
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lchk_warna:
    # "warna bhai"
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_warna]
    mov rcx, 5
    call streq_len
    test rax, rax
    jz .Lchk_jab_tak
    mov rdi, r12
    mov rsi, r13
    lea rdx, [kw_bhai]
    mov rcx, 4
    call peek_next_word
    test rax, rax
    jz .Lemit_ident
    add qword ptr [cur_line], r8
    mov r12, rax
    mov rdi, TOK_WARNA_BHAI
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lchk_jab_tak:
    # "jab tak bhai"
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_jab]
    mov rcx, 3
    call streq_len
    test rax, rax
    jz .Lchk_bas_kar
    mov rdi, r12
    mov rsi, r13
    lea rdx, [kw_tak]
    mov rcx, 3
    call peek_next_word
    test rax, rax
    jz .Lemit_ident
    mov rbx, rax
    push r8
    mov rdi, rbx
    mov rsi, r13
    lea rdx, [kw_bhai]
    mov rcx, 4
    call peek_next_word
    pop r9
    test rax, rax
    jz .Lemit_ident
    add r8, r9
    add qword ptr [cur_line], r8
    mov r12, rax
    mov rdi, TOK_JAB_TAK_BHAI
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lchk_bas_kar:
    # "bas kar bhai"
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_bas]
    mov rcx, 3
    call streq_len
    test rax, rax
    jz .Lchk_agla_dekh
    mov rdi, r12
    mov rsi, r13
    lea rdx, [kw_kar]
    mov rcx, 3
    call peek_next_word
    test rax, rax
    jz .Lemit_ident
    mov rbx, rax
    push r8
    mov rdi, rbx
    mov rsi, r13
    lea rdx, [kw_bhai]
    mov rcx, 4
    call peek_next_word
    pop r9
    test rax, rax
    jz .Lemit_ident
    add r8, r9
    add qword ptr [cur_line], r8
    mov r12, rax
    mov rdi, TOK_BAS_KAR_BHAI
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lchk_agla_dekh:
    # "agla dekh bhai"
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_agla]
    mov rcx, 4
    call streq_len
    test rax, rax
    jz .Lchk_kaam
    mov rdi, r12
    mov rsi, r13
    lea rdx, [kw_dekh]
    mov rcx, 4
    call peek_next_word
    test rax, rax
    jz .Lemit_ident
    mov rbx, rax
    push r8
    mov rdi, rbx
    mov rsi, r13
    lea rdx, [kw_bhai]
    mov rcx, 4
    call peek_next_word
    pop r9
    test rax, rax
    jz .Lemit_ident
    add r8, r9
    add qword ptr [cur_line], r8
    mov r12, rax
    mov rdi, TOK_AGLA_DEKH_BHAI
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lchk_kaam:
    # "kaam bhai"
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_kaam]
    mov rcx, 4
    call streq_len
    test rax, rax
    jz .Lchk_wapas
    mov rdi, r12
    mov rsi, r13
    lea rdx, [kw_bhai]
    mov rcx, 4
    call peek_next_word
    test rax, rax
    jz .Lemit_ident
    add qword ptr [cur_line], r8
    mov r12, rax
    mov rdi, TOK_KAAM_BHAI
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lchk_wapas:
    # "wapas bhai"
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_wapas]
    mov rcx, 5
    call streq_len
    test rax, rax
    jz .Lchk_jagah
    mov rdi, r12
    mov rsi, r13
    lea rdx, [kw_bhai]
    mov rcx, 4
    call peek_next_word
    test rax, rax
    jz .Lemit_ident
    add qword ptr [cur_line], r8
    mov r12, rax
    mov rdi, TOK_WAPAS_BHAI
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lchk_jagah:
    # "jagah bhai"
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_jagah]
    mov rcx, 5
    call streq_len
    test rax, rax
    jz .Lchk_dhancha
    mov rdi, r12
    mov rsi, r13
    lea rdx, [kw_bhai]
    mov rcx, 4
    call peek_next_word
    test rax, rax
    jz .Lemit_ident
    add qword ptr [cur_line], r8
    mov r12, rax
    mov rdi, TOK_JAGAH_BHAI
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lchk_dhancha:
    # "dhancha bhai"
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_dhancha]
    mov rcx, 7
    call streq_len
    test rax, rax
    jz .Lchk_niyam
    mov rdi, r12
    mov rsi, r13
    lea rdx, [kw_bhai]
    mov rcx, 4
    call peek_next_word
    test rax, rax
    jz .Lemit_ident
    add qword ptr [cur_line], r8
    mov r12, rax
    mov rdi, TOK_DHANCHA_BHAI
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lchk_niyam:
    # "niyam bhai"
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_niyam]
    mov rcx, 5
    call streq_len
    test rax, rax
    jz .Lchk_mangao
    mov rdi, r12
    mov rsi, r13
    lea rdx, [kw_bhai]
    mov rcx, 4
    call peek_next_word
    test rax, rax
    jz .Lemit_ident
    add qword ptr [cur_line], r8
    mov r12, rax
    mov rdi, TOK_NIYAM_BHAI
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lchk_mangao:
    # "mangao bhai"
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_mangao]
    mov rcx, 6
    call streq_len
    test rax, rax
    jz .Lchk_bahar
    mov rdi, r12
    mov rsi, r13
    lea rdx, [kw_bhai]
    mov rcx, 4
    call peek_next_word
    test rax, rax
    jz .Lemit_ident
    add qword ptr [cur_line], r8
    mov r12, rax
    mov rdi, TOK_MANGAO_BHAI
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lchk_bahar:
    # "bahar kaam bhai"
    mov rdi, r14
    mov rsi, r15
    lea rdx, [kw_bahar]
    mov rcx, 5
    call streq_len
    test rax, rax
    jz .Lemit_ident
    mov rdi, r12
    mov rsi, r13
    lea rdx, [kw_kaam]
    mov rcx, 4
    call peek_next_word
    test rax, rax
    jz .Lemit_ident
    push r8
    mov rdi, rax
    mov rsi, r13
    lea rdx, [kw_bhai]
    mov rcx, 4
    call peek_next_word
    pop r9
    test rax, rax
    jz .Lemit_ident
    add qword ptr [cur_line], r9
    add qword ptr [cur_line], r8
    mov r12, rax
    mov rdi, TOK_BAHAR_KAAM_BHAI
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lkw_sach:
    mov rdi, TOK_SACH
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lkw_shabd:
    mov rdi, TOK_SHABD
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lkw_khud:
    mov rdi, TOK_KHUD
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lkw_i8:
    mov rdi, TOK_I8
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lkw_i16:
    mov rdi, TOK_I16
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lkw_i32:
    mov rdi, TOK_I32
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lkw_i64:
    mov rdi, TOK_I64
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lkw_f64:
    mov rdi, TOK_F64
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lkw_f32:
    mov rdi, TOK_F32
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lkw_sahi:
    mov rdi, TOK_SAHI
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lkw_galat:
    mov rdi, TOK_GALAT
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lkw_nalla:
    mov rdi, TOK_NALLA
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    jmp .Llex_loop

.Lemit_ident:
    mov rdi, TOK_IDENT
    mov rsi, r14
    mov rdx, r15
    call add_token
    jmp .Llex_loop

# Single/double-char operators
.Llex_lparen:
    mov rdi, TOK_LPAREN
    jmp .Llex_op1
.Llex_rparen:
    mov rdi, TOK_RPAREN
    jmp .Llex_op1
.Llex_lbrace:
    mov rdi, TOK_LBRACE
    jmp .Llex_op1
.Llex_rbrace:
    mov rdi, TOK_RBRACE
    jmp .Llex_op1
.Llex_comma:
    mov rdi, TOK_COMMA
    jmp .Llex_op1
.Llex_semi:
    mov rdi, TOK_SEMICOLON
    jmp .Llex_op1
.Llex_lbracket:
    mov rdi, TOK_LBRACKET
    jmp .Llex_op1
.Llex_rbracket:
    mov rdi, TOK_RBRACKET
    jmp .Llex_op1
.Llex_colon:
    mov rdi, TOK_COLON
    jmp .Llex_op1
.Llex_dot:
    mov rdi, TOK_DOT
    jmp .Llex_op1
.Llex_bit_xor:
    mov rdi, TOK_BIT_XOR
    jmp .Llex_op1
.Llex_bit_not:
    mov rdi, TOK_BIT_NOT
    jmp .Llex_op1

.Llex_plus:
    lea rax, [r12 + 1]
    cmp rax, r13
    jge .Llex_plus1
    cmp byte ptr [rax], '='
    jne .Llex_plus1
    mov rdi, TOK_PLUS_ASSIGN
    jmp .Llex_op2
.Llex_plus1:
    mov rdi, TOK_PLUS
    jmp .Llex_op1

.Llex_minus:
    lea rax, [r12 + 1]
    cmp rax, r13
    jge .Llex_minus1
    cmp byte ptr [rax], '='
    jne .Llex_minus1
    mov rdi, TOK_MINUS_ASSIGN
    jmp .Llex_op2
.Llex_minus1:
    mov rdi, TOK_MINUS
    jmp .Llex_op1

.Llex_star:
    lea rax, [r12 + 1]
    cmp rax, r13
    jge .Llex_star1
    cmp byte ptr [rax], '='
    jne .Llex_star1
    mov rdi, TOK_STAR_ASSIGN
    jmp .Llex_op2
.Llex_star1:
    mov rdi, TOK_STAR
    jmp .Llex_op1

.Llex_slash:
    lea rax, [r12 + 1]
    cmp rax, r13
    jge .Llex_slash1
    cmp byte ptr [rax], '='
    jne .Llex_slash1
    mov rdi, TOK_SLASH_ASSIGN
    jmp .Llex_op2
.Llex_slash1:
    mov rdi, TOK_SLASH
    jmp .Llex_op1

.Llex_percent:
    lea rax, [r12 + 1]
    cmp rax, r13
    jge .Llex_percent1
    cmp byte ptr [rax], '='
    jne .Llex_percent1
    mov rdi, TOK_PERCENT_ASSIGN
    jmp .Llex_op2
.Llex_percent1:
    mov rdi, TOK_PERCENT
    jmp .Llex_op1

.Llex_eq_or_assign:
    lea rax, [r12 + 1]
    cmp rax, r13
    jge .Llex_assign1
    cmp byte ptr [rax], '='
    jne .Llex_assign1
    mov rdi, TOK_EQ
    jmp .Llex_op2
.Llex_assign1:
    mov rdi, TOK_ASSIGN
    jmp .Llex_op1

.Llex_not_or_neq:
    lea rax, [r12 + 1]
    cmp rax, r13
    jge .Llex_not1
    cmp byte ptr [rax], '='
    jne .Llex_not1
    mov rdi, TOK_NEQ
    jmp .Llex_op2
.Llex_not1:
    mov rdi, TOK_NOT
    jmp .Llex_op1

.Llex_lt_or_lte:
    lea rax, [r12 + 1]
    cmp rax, r13
    jge .Llex_lt1
    cmp byte ptr [rax], '='
    je .Llex_lte2
    cmp byte ptr [rax], '<'
    je .Llex_shl2
    jmp .Llex_lt1
.Llex_lte2:
    mov rdi, TOK_LTE
    jmp .Llex_op2
.Llex_shl2:
    mov rdi, TOK_SHL
    jmp .Llex_op2
.Llex_lt1:
    mov rdi, TOK_LT
    jmp .Llex_op1

.Llex_gt_or_gte:
    lea rax, [r12 + 1]
    cmp rax, r13
    jge .Llex_gt1
    cmp byte ptr [rax], '='
    je .Llex_gte2
    cmp byte ptr [rax], '>'
    je .Llex_shr2
    jmp .Llex_gt1
.Llex_gte2:
    mov rdi, TOK_GTE
    jmp .Llex_op2
.Llex_shr2:
    mov rdi, TOK_SHR
    jmp .Llex_op2
.Llex_gt1:
    mov rdi, TOK_GT
    jmp .Llex_op1

.Llex_amp:
    lea rax, [r12 + 1]
    cmp rax, r13
    jge .Llex_bit_and1
    cmp byte ptr [rax], '&'
    jne .Llex_bit_and1
    mov rdi, TOK_AND
    jmp .Llex_op2
.Llex_bit_and1:
    mov rdi, TOK_BIT_AND
    jmp .Llex_op1

.Llex_pipe:
    lea rax, [r12 + 1]
    cmp rax, r13
    jge .Llex_bit_or1
    cmp byte ptr [rax], '|'
    jne .Llex_bit_or1
    mov rdi, TOK_OR
    jmp .Llex_op2
.Llex_bit_or1:
    mov rdi, TOK_BIT_OR
    jmp .Llex_op1

.Llex_unk:
    lea rdi, [err_lex_unknown]
    call lex_error

.Llex_op1:
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    inc r12
    jmp .Llex_loop

.Llex_op2:
    xor rsi, rsi
    xor rdx, rdx
    call add_token
    add r12, 2
    jmp .Llex_loop

.Llex_eof:
    mov rdi, TOK_EOF
    xor rsi, rsi
    xor rdx, rdx
    call add_token

    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
