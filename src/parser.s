.intel_syntax noprefix

.section .rodata
err_parse_pfx:      .asciz "Syntax error on line "
err_expect_hi:      .asciz ": expected 'hi bhai' at start of program\n"
err_expect_bye:     .asciz ": expected 'bye bhai' at end of program\n"
err_expect_semi:    .asciz ": expected ';'\n"
err_expect_ident:   .asciz ": expected identifier\n"
err_expect_lparen:  .asciz ": expected '('\n"
err_expect_rparen:  .asciz ": expected ')'\n"
err_expect_lbrace:  .asciz ": expected '{'\n"
err_expect_rbrace:  .asciz ": expected '}'\n"
err_expect_rbrack:  .asciz ": expected ']'\n"
err_expect_type:    .asciz ": expected type (ank8, ank16, ank32, ank64, i8, i16, i32, i64, f64)\n"
err_f32_reserved:   .asciz ": 'f32' is reserved for a future release; use 'f64'\n"
err_float_range:    .asciz ": float literal out of range\n"
err_unexpected_tok: .asciz ": unexpected token in expression\n"
err_undef_var:      .asciz ": undefined variable\n"
err_undef_fn:       .asciz ": undefined function\n"
err_arg_count:      .asciz ": wrong number of arguments\n"
err_loop_ctrl:      .asciz ": 'bas kar bhai' / 'agla dekh bhai' used outside loop\n"
err_loop_depth:     .asciz ": loop nesting too deep\n"
err_nested_fn:      .asciz ": nested 'kaam bhai' not allowed\n"
err_too_many_params:.asciz ": too many function parameters\n"
err_use_after_free: .asciz ": compile-time memory error: use of variable after its jagah/arena was freed\n"
err_region_escape:  .asciz ": compile-time memory error: inner 'jagah bhai' value cannot escape to outer variable\n"
err_region_depth:   .asciz ": 'jagah bhai' nesting too deep\n"

# Built-in function names
bi_len:             .asciz "len"
bi_argc:            .asciz "argc"
bi_argv:            .asciz "argv"
bi_buf_new:         .asciz "buf_new"
bi_buf_push:        .asciz "buf_push"
bi_buf_to_str:      .asciz "buf_to_str"
bi_file_open:       .asciz "file_open"
bi_file_read:       .asciz "file_read"
bi_file_write:      .asciz "file_write"
bi_file_close:      .asciz "file_close"
bi_file_read_all:   .asciz "file_read_all"
bi_file_write_all:  .asciz "file_write_all"
bi_net_socket:      .asciz "net_socket"
bi_net_bind:        .asciz "net_bind"
bi_net_listen:      .asciz "net_listen"
bi_net_accept:      .asciz "net_accept"
bi_net_connect:     .asciz "net_connect"
bi_net_send:        .asciz "net_send"
bi_net_recv:        .asciz "net_recv"
bi_syscall:         .asciz "syscall"
bi_exit_bhai:       .asciz "exit_bhai"
bi_arena_new:       .asciz "arena_new"
bi_arena_use:       .asciz "arena_use"
bi_arena_reset:     .asciz "arena_reset"
bi_arena_free:      .asciz "arena_free"
bi_arena_used:      .asciz "arena_used"
bi_arena_alloc:     .asciz "arena_alloc"

# Hinglish built-in aliases
hi_lambai:          .asciz "lambai"
hi_ginti_arg:       .asciz "ginti_arg"
hi_arg_dikhao:      .asciz "arg_dikhao"
hi_dabba_banao:     .asciz "dabba_banao"
hi_dabba_daalo:     .asciz "dabba_daalo"
hi_dabba_se_shabd:  .asciz "dabba_se_shabd"
hi_panna_kholo:     .asciz "panna_kholo"
hi_panna_padho:     .asciz "panna_padho"
hi_panna_likho:     .asciz "panna_likho"
hi_panna_band:      .asciz "panna_band"
hi_pura_padho:      .asciz "pura_padho"
hi_pura_likho:      .asciz "pura_likho"
hi_jaal_socket:     .asciz "jaal_socket"
hi_jaal_bandho:     .asciz "jaal_bandho"
hi_jaal_suno:       .asciz "jaal_suno"
hi_jaal_pakdo:      .asciz "jaal_pakdo"
hi_jaal_jodo:       .asciz "jaal_jodo"
hi_jaal_bhejo:      .asciz "jaal_bhejo"
hi_jaal_lo:         .asciz "jaal_lo"
hi_jagah_banao:     .asciz "jagah_banao"
hi_jagah_chun:      .asciz "jagah_chun"
hi_jagah_me_banao:  .asciz "jagah_me_banao"
hi_jagah_kitni:     .asciz "jagah_kitni"
hi_jagah_saaf:      .asciz "jagah_saaf"
hi_jagah_chhodo:    .asciz "jagah_chhodo"
hi_niklo_bhai:      .asciz "niklo_bhai"
hi_hukum:           .asciz "hukum"

.align 8
hinglish_bi_table:
    .quad hi_lambai, 6, 1, ins_call_bi_len
    .quad hi_ginti_arg, 9, 0, ins_call_bi_argc
    .quad hi_arg_dikhao, 10, 1, ins_call_bi_argv
    .quad hi_dabba_banao, 11, 1, ins_call_bi_buf_new
    .quad hi_dabba_daalo, 11, 2, ins_call_bi_buf_push
    .quad hi_dabba_se_shabd, 14, 1, ins_call_bi_buf_to_str
    .quad hi_panna_kholo, 11, 3, ins_call_bi_file_open
    .quad hi_panna_padho, 11, 3, ins_call_bi_file_read
    .quad hi_panna_likho, 11, 3, ins_call_bi_file_write
    .quad hi_panna_band, 10, 1, ins_call_bi_file_close
    .quad hi_pura_padho, 10, 1, ins_call_bi_file_read_all
    .quad hi_pura_likho, 10, 2, ins_call_bi_file_write_all
    .quad hi_jaal_socket, 11, 3, ins_call_bi_net_socket
    .quad hi_jaal_bandho, 11, 3, ins_call_bi_net_bind
    .quad hi_jaal_suno, 9, 2, ins_call_bi_net_listen
    .quad hi_jaal_pakdo, 10, 1, ins_call_bi_net_accept
    .quad hi_jaal_jodo, 9, 3, ins_call_bi_net_connect
    .quad hi_jaal_bhejo, 10, 3, ins_call_bi_net_send
    .quad hi_jaal_lo, 7, 3, ins_call_bi_net_recv
    .quad hi_jagah_banao, 11, 1, ins_call_bi_arena_new
    .quad hi_jagah_chun, 10, 1, ins_call_bi_arena_use
    .quad hi_jagah_me_banao, 14, 2, ins_call_bi_arena_alloc
    .quad hi_jagah_kitni, 11, 1, ins_call_bi_arena_used
    .quad hi_jagah_saaf, 10, 1, ins_call_bi_arena_reset
    .quad hi_jagah_chhodo, 12, 1, ins_call_bi_arena_free
    .quad hi_niklo_bhai, 10, 1, ins_call_bi_exit
    .quad 0, 0, 0, 0

# Emitted assembly snippets
ins_mov_rax_tag_nalla: .asciz "    xor rax, rax\n    xor rdx, rdx\n"
ins_mov_rax_int_1:     .asciz "    mov rax, 1\n    mov rdx, "
ins_mov_rax_f64_1:     .asciz "    mov rax, 9\n    mov rdx, "
ins_mov_rax_bool_1:    .asciz "    mov rax, 2\n    mov rdx, "
ins_mov_rax_str_1:     .asciz "    mov rax, 3\n    lea rdx, [.Lstr_"
ins_rip_end:           .asciz " + rip]\n"
ins_push_pair:         .asciz "    push rax\n    push rdx\n"
ins_push_arg_pair:     .asciz "    push rdx\n    push rax\n"
ins_pop_lhs_mov_rhs:   .asciz "    mov rcx, rdx\n    mov rdx, rax\n    pop rsi\n    pop rdi\n"
ins_mov_unary_args:    .asciz "    mov rdi, rax\n    mov rsi, rdx\n"
ins_load_neg_1:        .asciz "    mov rax, qword ptr [rbp - "
ins_load_neg_2:        .asciz "]\n    mov rdx, qword ptr [rbp - "
ins_load_neg_3:        .asciz " + 8]\n"
ins_load_pos_1:        .asciz "    mov rax, qword ptr [rbp + "
ins_load_pos_2:        .asciz "]\n    mov rdx, qword ptr [rbp + "
ins_load_pos_3:        .asciz " + 8]\n"
ins_store_neg_1:       .asciz "    mov qword ptr [rbp - "
ins_store_neg_2:       .asciz "], rax\n    mov qword ptr [rbp - "
ins_store_neg_3:       .asciz " + 8], rdx\n"
ins_store_pos_1:       .asciz "    mov qword ptr [rbp + "
ins_store_pos_2:       .asciz "], rax\n    mov qword ptr [rbp + "
ins_store_pos_3:       .asciz " + 8], rdx\n"
ins_call_add:          .asciz "    call __bhai_add\n"
ins_call_sub:          .asciz "    call __bhai_sub\n"
ins_call_mul:          .asciz "    call __bhai_mul\n"
ins_call_div:          .asciz "    call __bhai_div\n"
ins_call_mod:          .asciz "    call __bhai_mod\n"
ins_call_eq:           .asciz "    call __bhai_eq\n"
ins_call_neq:          .asciz "    call __bhai_neq\n"
ins_call_lt:           .asciz "    call __bhai_lt\n"
ins_call_lte:          .asciz "    call __bhai_lte\n"
ins_call_gt:           .asciz "    call __bhai_gt\n"
ins_call_gte:          .asciz "    call __bhai_gte\n"
ins_call_bit_and:      .asciz "    call __bhai_bit_and\n"
ins_call_bit_or:       .asciz "    call __bhai_bit_or\n"
ins_call_bit_xor:      .asciz "    call __bhai_bit_xor\n"
ins_call_bit_not:      .asciz "    call __bhai_bit_not\n"
ins_call_shl:          .asciz "    call __bhai_shl\n"
ins_call_shr:          .asciz "    call __bhai_shr\n"
ins_call_neg:          .asciz "    call __bhai_neg\n"
ins_call_not:          .asciz "    call __bhai_not\n"
ins_call_truthy:       .asciz "    call __bhai_truthy\n"
ins_call_print_val:    .asciz "    call __bhai_print_val\n"
ins_call_print_sp:     .asciz "    call __bhai_print_space\n"
ins_call_print_nl:     .asciz "    call __bhai_print_newline\n"
ins_call_cast_i8:      .asciz "    call __bhai_cast_i8\n"
ins_call_cast_i16:     .asciz "    call __bhai_cast_i16\n"
ins_call_cast_i32:     .asciz "    call __bhai_cast_i32\n"
ins_call_cast_i64:     .asciz "    call __bhai_cast_i64\n"
ins_call_cast_f64:     .asciz "    call __bhai_cast_f64\n"
ins_call_idx_get:      .asciz "    call __bhai_index_get\n"
ins_call_idx_set:      .asciz "    call __bhai_index_set\n"
ins_call_fn_pfx:       .asciz "    call __bfn_"
ins_fn_lbl_pfx:        .asciz "\n__bfn_"
ins_fn_pro_1:          .asciz ":\n    push rbp\n    mov rbp, rsp\n    sub rsp, "
ins_fn_epi:            .asciz "    xor rax, rax\n    xor rdx, rdx\n    mov rsp, rbp\n    pop rbp\n    ret\n"
ins_ret_epi:           .asciz "    mov rsp, rbp\n    pop rbp\n    ret\n"
ins_add_rsp:           .asciz "    add rsp, "
ins_mov_rdi_imm:       .asciz "    mov rdi, "
ins_call_syscall:      .asciz "    call __bhai_syscall\n"
ins_test_rax_jz:       .asciz "    test rax, rax\n    jz "
ins_test_rax_jnz:      .asciz "    test rax, rax\n    jnz "
ins_jmp:               .asciz "    jmp "
ins_bool_false:        .asciz "    mov rax, 2\n    xor rdx, rdx\n"
ins_bool_true:         .asciz "    mov rax, 2\n    mov rdx, 1\n"
cg_pop_rhs:            .asciz "    pop rcx\n    pop rdx\n"
cg_pop_idx_set:        .asciz "    mov r8, rax\n    mov r9, rdx\n    pop rcx\n    pop rdx\n    pop rsi\n    pop rdi\n"

# Built-in call instructions
ins_call_bi_len:           .asciz "    call __bhai_len\n"
ins_call_bi_argc:          .asciz "    call __bhai_argc\n"
ins_call_bi_argv:          .asciz "    call __bhai_argv\n"
ins_call_bi_buf_new:       .asciz "    call __bhai_buf_new\n"
ins_call_bi_buf_push:      .asciz "    call __bhai_buf_push\n"
ins_call_bi_buf_to_str:    .asciz "    call __bhai_buf_to_str\n"
ins_call_bi_file_open:     .asciz "    call __bhai_file_open\n"
ins_call_bi_file_read:     .asciz "    call __bhai_file_read\n"
ins_call_bi_file_write:    .asciz "    call __bhai_file_write\n"
ins_call_bi_file_close:    .asciz "    call __bhai_file_close\n"
ins_call_bi_file_read_all: .asciz "    call __bhai_file_read_all\n"
ins_call_bi_file_write_all:.asciz "    call __bhai_file_write_all\n"
ins_call_bi_net_socket:    .asciz "    call __bhai_net_socket\n"
ins_call_bi_net_bind:      .asciz "    call __bhai_net_bind\n"
ins_call_bi_net_listen:    .asciz "    call __bhai_net_listen\n"
ins_call_bi_net_accept:    .asciz "    call __bhai_net_accept\n"
ins_call_bi_net_connect:   .asciz "    call __bhai_net_connect\n"
ins_call_bi_net_send:      .asciz "    call __bhai_net_send\n"
ins_call_bi_net_recv:      .asciz "    call __bhai_net_recv\n"
ins_call_bi_exit:          .asciz "    call __bhai_exit\n"
ins_call_bi_arena_new:     .asciz "    call __bhai_arena_new\n"
ins_call_bi_arena_use:     .asciz "    call __bhai_arena_use\n"
ins_call_bi_arena_reset:   .asciz "    call __bhai_arena_reset\n"
ins_call_bi_arena_free:    .asciz "    call __bhai_arena_free\n"
ins_call_bi_arena_used:    .asciz "    call __bhai_arena_used\n"
ins_call_bi_arena_alloc:   .asciz "    call __bhai_arena_alloc\n"
ins_call_promote:          .asciz "    call __bhai_promote\n"
ins_pop_pair:              .asciz "    pop rdx\n    pop rax\n"
ins_init_arena_64k:        .asciz "    mov rdi, 1\n    mov rsi, 65536\n    call __bhai_arena_new\n"

.section .text

peek_tok:
    mov rax, qword ptr [cur_tok_idx]
    imul rax, TOKEN_SIZE
    lea r9, [tokens_buf + rax]
    mov rax, qword ptr [r9]
    mov rdx, qword ptr [r9 + 8]
    mov rcx, qword ptr [r9 + 16]
    mov r8, qword ptr [r9 + 24]
    ret

peek_tok_at:
    mov rax, qword ptr [cur_tok_idx]
    add rax, rdi
    cmp rax, qword ptr [tok_count]
    jge .Lpta_eof
    imul rax, TOKEN_SIZE
    mov rax, qword ptr [tokens_buf + rax]
    ret
.Lpta_eof:
    xor rax, rax
    ret

advance_tok:
    mov rax, qword ptr [cur_tok_idx]
    inc rax
    cmp rax, qword ptr [tok_count]
    jge .Latk_done
    mov qword ptr [cur_tok_idx], rax
.Latk_done:
    ret

parse_error:
    push rdi
    lea rdi, [err_parse_pfx]
    call print_cstr_stderr
    call peek_tok
    mov rdi, r8
    call print_int_stderr
    pop rdi
    call print_cstr_stderr
    mov rax, SYS_EXIT
    mov rdi, 1
    syscall

expect_tok:
    push rsi
    push rdi
    call peek_tok
    pop rdi
    cmp rax, rdi
    jne .Let_fail
    pop rsi
    call advance_tok
    ret
.Let_fail:
    pop rdi
    call parse_error

# emit_load_var(rdi: signed_stack_offset)
emit_load_var:
    push rbx
    mov rbx, rdi
    cmp rbx, 0
    jl .Lelv_pos
    lea rdi, [ins_load_neg_1]
    call emit_cstr
    mov rdi, rbx
    call emit_int
    lea rdi, [ins_load_neg_2]
    call emit_cstr
    mov rdi, rbx
    call emit_int
    lea rdi, [ins_load_neg_3]
    call emit_cstr
    pop rbx
    ret
.Lelv_pos:
    neg rbx
    lea rdi, [ins_load_pos_1]
    call emit_cstr
    mov rdi, rbx
    call emit_int
    lea rdi, [ins_load_pos_2]
    call emit_cstr
    mov rdi, rbx
    call emit_int
    lea rdi, [ins_load_pos_3]
    call emit_cstr
    pop rbx
    ret

# emit_store_var(rdi: signed_stack_offset)
emit_store_var:
    push rbx
    mov rbx, rdi
    cmp rbx, 0
    jl .Lesv_pos
    lea rdi, [ins_store_neg_1]
    call emit_cstr
    mov rdi, rbx
    call emit_int
    lea rdi, [ins_store_neg_2]
    call emit_cstr
    mov rdi, rbx
    call emit_int
    lea rdi, [ins_store_neg_3]
    call emit_cstr
    pop rbx
    ret
.Lesv_pos:
    neg rbx
    lea rdi, [ins_store_pos_1]
    call emit_cstr
    mov rdi, rbx
    call emit_int
    lea rdi, [ins_store_pos_2]
    call emit_cstr
    mov rdi, rbx
    call emit_int
    lea rdi, [ins_store_pos_3]
    call emit_cstr
    pop rbx
    ret

# emit_type_cast(rdi: var_type) - if var_type in {TAG_I8, TAG_I16, TAG_I32, TAG_I64}, casts (rax, rdx)
emit_type_cast:
    test rdi, rdi
    jz .Letc_done
    push rdi
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    pop rdi
    cmp rdi, TAG_I8
    je .Letc_i8
    cmp rdi, TAG_I16
    je .Letc_i16
    cmp rdi, TAG_I32
    je .Letc_i32
    cmp rdi, TAG_F64
    je .Letc_f64
    lea rdi, [ins_call_cast_i64]
    call emit_cstr
    ret
.Letc_f64:
    lea rdi, [ins_call_cast_f64]
    call emit_cstr
    ret
.Letc_i8:
    lea rdi, [ins_call_cast_i8]
    call emit_cstr
    ret
.Letc_i16:
    lea rdi, [ins_call_cast_i16]
    call emit_cstr
    ret
.Letc_i32:
    lea rdi, [ins_call_cast_i32]
    call emit_cstr
.Letc_done:
    ret

# parse_program() -> parses hi bhai ... bye bhai
# Emits user functions into all_fns_buf and main body into fn_body_buf
parse_program:
    mov qword ptr [cur_tok_idx], 0
    mov qword ptr [label_counter], 0
    mov qword ptr [loop_depth], 0
    mov qword ptr [user_fn_count], 0
    mov qword ptr [all_fns_len], 0
    mov qword ptr [in_function], 0
    call sym_init

    mov rdi, TOK_HI_BHAI
    lea rsi, [err_expect_hi]
    call expect_tok

.Lpp_loop:
    call peek_tok
    cmp rax, TOK_BYE_BHAI
    je .Lpp_done
    cmp rax, TOK_EOF
    je .Lpp_missing_bye
    cmp rax, TOK_KAAM_BHAI
    je .Lpp_fn_def
    call parse_stmt
    jmp .Lpp_loop

.Lpp_fn_def:
    call parse_fn_def
    jmp .Lpp_loop

.Lpp_missing_bye:
    lea rdi, [err_expect_bye]
    call parse_error

.Lpp_done:
    call advance_tok
    ret

# parse_fn_def() -> parses 'kaam bhai name(p1, p2, ...) { ... }'
parse_fn_def:
    push rbx
    push r12
    push r13
    push r14
    push r15

    cmp qword ptr [in_function], 0
    je .Lpfd_ok
    lea rdi, [err_nested_fn]
    call parse_error
.Lpfd_ok:
    mov qword ptr [in_function], 1
    call advance_tok          # consume 'kaam bhai'

    call peek_tok
    cmp rax, TOK_IDENT
    jne .Lpfd_err_id
    mov r12, rdx              # fn_name_ptr
    mov r13, rcx              # fn_name_len
    call advance_tok

    mov rdi, TOK_LPAREN
    lea rsi, [err_expect_lparen]
    call expect_tok

    # Parse parameter list into fn_params_buf (each 16 bytes: ptr, len)
    xor r14, r14              # param_count
    call peek_tok
    cmp rax, TOK_RPAREN
    je .Lpfd_params_done
.Lpfd_param_loop:
    cmp r14, MAX_PARAMS
    jge .Lpfd_too_many_params
    call peek_tok
    cmp rax, TOK_IDENT
    jne .Lpfd_err_id
    mov rax, r14
    shl rax, 4
    mov qword ptr [fn_params_buf + rax], rdx
    mov qword ptr [fn_params_buf + rax + 8], rcx
    inc r14
    call advance_tok
    call peek_tok
    cmp rax, TOK_COMMA
    jne .Lpfd_params_done
    call advance_tok
    jmp .Lpfd_param_loop

.Lpfd_params_done:
    mov rdi, TOK_RPAREN
    lea rsi, [err_expect_rparen]
    call expect_tok

    # Register function before parsing body (enables recursion!)
    mov rdi, r12
    mov rsi, r13
    mov rdx, r14
    call fn_add

    # Save main's symtab & emit state
    mov rax, qword ptr [sym_count]
    push rax
    mov rax, qword ptr [cur_stack_offset]
    push rax
    mov rax, qword ptr [max_stack_offset]
    push rax
    mov rax, qword ptr [scope_depth]
    push rax

    # Copy main's symtab_buf? No, main's locals are before/after, but sym_init resets symtab!
    # Wait: if kaam bhai appears between main statements, main's symtab would be wiped!
    # So save main's symtab_buf[0 .. sym_count * SYMBOL_SIZE] to saved_symtab_buf!
    mov rdi, qword ptr [sym_count]
    imul rdi, SYMBOL_SIZE
    mov rdx, rdi
    lea rdi, [saved_symtab_buf]
    lea rsi, [symtab_buf]
    call memcpy_bytes

    # Switch emit target to single_fn_buf
    lea rax, [single_fn_buf]
    mov qword ptr [emit_buf_ptr], rax
    lea rax, [single_fn_len]
    mov qword ptr [emit_len_ptr], rax
    mov qword ptr [single_fn_len], 0

    call sym_init
    # Add parameters to function's symtab:
    # Last pushed param (idx = r14 - 1) is at [rbp + 16] -> offset = -16
    # Param i is at [rbp + 16 + (r14 - 1 - i) * 16] -> offset = -(16 + (r14 - 1 - i) * 16)
    xor rbx, rbx
.Lpfd_add_params:
    cmp rbx, r14
    jge .Lpfd_body
    mov rax, r14
    dec rax
    sub rax, rbx
    shl rax, 4
    add rax, 16
    neg rax                   # negative offset -> [rbp + pos]
    mov rdx, rax
    mov rcx, rbx
    shl rcx, 4
    mov rdi, qword ptr [fn_params_buf + rcx]
    mov rsi, qword ptr [fn_params_buf + rcx + 8]
    call sym_add_param
    inc rbx
    jmp .Lpfd_add_params

.Lpfd_body:
    call parse_block

    # Now append function prologue + single_fn_buf + epilogue into all_fns_buf
    lea rax, [all_fns_buf]
    mov qword ptr [emit_buf_ptr], rax
    lea rax, [all_fns_len]
    mov qword ptr [emit_len_ptr], rax

    lea rdi, [ins_fn_lbl_pfx]
    call emit_cstr
    mov rdi, r12
    mov rsi, r13
    call emit_to_cur_bytes
    lea rdi, [ins_fn_pro_1]
    call emit_cstr
    mov rdi, qword ptr [max_stack_offset]
    add rdi, 15
    and rdi, -16
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr

    lea rdi, [single_fn_buf]
    mov rsi, qword ptr [single_fn_len]
    call emit_to_cur_bytes

    lea rdi, [ins_fn_epi]
    call emit_cstr

    # Restore emit target to fn_body_buf (main)
    lea rax, [fn_body_buf]
    mov qword ptr [emit_buf_ptr], rax
    lea rax, [fn_body_len]
    mov qword ptr [emit_len_ptr], rax

    # Restore main's symtab
    pop rax
    mov qword ptr [scope_depth], rax
    pop rax
    mov qword ptr [max_stack_offset], rax
    pop rax
    mov qword ptr [cur_stack_offset], rax
    pop rax
    mov qword ptr [sym_count], rax

    imul rdx, rax, SYMBOL_SIZE
    lea rdi, [symtab_buf]
    lea rsi, [saved_symtab_buf]
    call memcpy_bytes

    mov qword ptr [in_function], 0
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.Lpfd_err_id:
    lea rdi, [err_expect_ident]
    call parse_error
.Lpfd_too_many_params:
    lea rdi, [err_too_many_params]
    call parse_error

parse_block:
    mov rdi, TOK_LBRACE
    lea rsi, [err_expect_lbrace]
    call expect_tok
    call scope_push

.Lpb_loop:
    call peek_tok
    cmp rax, TOK_RBRACE
    je .Lpb_done
    cmp rax, TOK_EOF
    je .Lpb_err
    call parse_stmt
    jmp .Lpb_loop

.Lpb_err:
    lea rdi, [err_expect_rbrace]
    call parse_error

.Lpb_done:
    call advance_tok
    call scope_pop
    ret

parse_stmt:
    call peek_tok
    cmp rax, TOK_BHAI_YE_HAI
    je .Lps_var_decl
    cmp rax, TOK_BOL_BHAI
    je .Lps_print
    cmp rax, TOK_AGAR_BHAI
    je .Lps_if
    cmp rax, TOK_JAB_TAK_BHAI
    je .Lps_while
    cmp rax, TOK_BAS_KAR_BHAI
    je .Lps_break
    cmp rax, TOK_AGLA_DEKH_BHAI
    je .Lps_continue
    cmp rax, TOK_WAPAS_BHAI
    je .Lps_return
    cmp rax, TOK_LBRACE
    je .Lps_block
    cmp rax, TOK_JAGAH_BHAI
    je .Lps_jagah_block
    cmp rax, TOK_SEMICOLON
    je .Lps_empty

    cmp rax, TOK_IDENT
    jne .Lps_expr_stmt
    mov rdi, 1
    call peek_tok_at
    cmp rax, TOK_ASSIGN
    je .Lps_assign
    cmp rax, TOK_PLUS_ASSIGN
    je .Lps_assign
    cmp rax, TOK_MINUS_ASSIGN
    je .Lps_assign
    cmp rax, TOK_STAR_ASSIGN
    je .Lps_assign
    cmp rax, TOK_SLASH_ASSIGN
    je .Lps_assign
    cmp rax, TOK_PERCENT_ASSIGN
    je .Lps_assign
    cmp rax, TOK_LBRACKET
    je .Lps_check_idx_assign

.Lps_expr_stmt:
    call parse_expr
    mov rdi, TOK_SEMICOLON
    lea rsi, [err_expect_semi]
    call expect_tok
    ret

.Lps_empty:
    call advance_tok
    ret

.Lps_block:
    call parse_block
    ret

# emit_region_cleanup(rdi: arena_off, rsi: prev_off)
emit_region_cleanup:
    push rbx
    push r12
    mov rbx, rdi
    mov r12, rsi
    mov rdi, r12
    call emit_load_var
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_bi_arena_use]
    call emit_cstr
    mov rdi, rbx
    call emit_load_var
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_bi_arena_free]
    call emit_cstr
    pop r12
    pop rbx
    ret

.Lps_jagah_block:
    push rbx
    push r12
    push r13
    push r14
    call advance_tok          # consume 'jagah bhai'

    mov rax, qword ptr [region_depth]
    cmp rax, MAX_REGIONS
    jge .Lpj_depth_err

    call sym_alloc_hidden
    mov rbx, rax              # arena_off
    call sym_alloc_hidden
    mov r12, rax              # prev_off

    mov r13, qword ptr [next_region_id]
    inc qword ptr [next_region_id]
    mov r14, qword ptr [cur_region_id]
    mov qword ptr [cur_region_id], r13

    mov rax, qword ptr [region_depth]
    shl rax, 5                # * 32 bytes
    lea rcx, [region_stack + rax]
    mov qword ptr [rcx], r13
    mov qword ptr [rcx + 8], rbx
    mov qword ptr [rcx + 16], r12
    mov rdx, qword ptr [loop_depth]
    mov qword ptr [rcx + 24], rdx
    inc qword ptr [region_depth]

    # Emit: arena = arena_new(65536); prev = arena_use(arena);
    lea rdi, [ins_init_arena_64k]
    call emit_cstr
    mov rdi, rbx
    call emit_store_var
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_bi_arena_use]
    call emit_cstr
    mov rdi, r12
    call emit_store_var

    call parse_block

    dec qword ptr [region_depth]
    mov qword ptr [cur_region_id], r14

    mov rdi, rbx
    mov rsi, r12
    call emit_region_cleanup

    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.Lpj_depth_err:
    lea rdi, [err_region_depth]
    call parse_error

.Lps_return:
    call advance_tok          # consume 'wapas bhai'
    call peek_tok
    cmp rax, TOK_SEMICOLON
    je .Lps_ret_void
    call parse_expr
    jmp .Lps_ret_emit
.Lps_ret_void:
    lea rdi, [ins_mov_rax_tag_nalla]
    call emit_cstr
.Lps_ret_emit:
    mov rdi, TOK_SEMICOLON
    lea rsi, [err_expect_semi]
    call expect_tok

    # If inside jagah bhai region(s), restore outermost prev_arena, promote (rax, rdx), then free all regions
    mov rax, qword ptr [region_depth]
    test rax, rax
    jz .Lps_ret_done

    lea rdi, [ins_push_pair]
    call emit_cstr

    # Restore prev_arena of outermost region (index 0) so __bhai_promote allocates in caller's arena
    mov rdi, qword ptr [region_stack + 16]
    call emit_load_var
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_bi_arena_use]
    call emit_cstr

    lea rdi, [ins_pop_pair]
    call emit_cstr
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_promote]
    call emit_cstr
    lea rdi, [ins_push_pair]
    call emit_cstr

    # Free all active regions from inner to outer
    push rbx
    mov rbx, qword ptr [region_depth]
    dec rbx
.Lps_ret_free_loop:
    cmp rbx, 0
    jl .Lps_ret_free_done
    mov rax, rbx
    shl rax, 5
    mov rdi, qword ptr [region_stack + rax + 8]
    call emit_load_var
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_bi_arena_free]
    call emit_cstr
    dec rbx
    jmp .Lps_ret_free_loop
.Lps_ret_free_done:
    pop rbx
    lea rdi, [ins_pop_pair]
    call emit_cstr

.Lps_ret_done:
    lea rdi, [ins_ret_epi]
    call emit_cstr
    ret

.Lps_var_decl:
    push rbx
    call advance_tok          # consume 'bhai ye hai'
    call peek_tok
    cmp rax, TOK_IDENT
    jne .Lps_vd_err
    push rdx                  # name_ptr
    push rcx                  # name_len
    call advance_tok

    xor rbx, rbx              # var_type = 0 (dynamic)
    call peek_tok
    cmp rax, TOK_COLON
    jne .Lps_vd_chk_eq
    call advance_tok          # consume ':'
    call peek_tok
    cmp rax, TOK_I8
    je .Lps_vd_t_i8
    cmp rax, TOK_I16
    je .Lps_vd_t_i16
    cmp rax, TOK_I32
    je .Lps_vd_t_i32
    cmp rax, TOK_I64
    je .Lps_vd_t_i64
    cmp rax, TOK_F64
    je .Lps_vd_t_f64
    cmp rax, TOK_F32
    je .Lps_vd_t_f32
    lea rdi, [err_expect_type]
    call parse_error
.Lps_vd_t_i8:
    mov rbx, TAG_I8
    jmp .Lps_vd_t_adv
.Lps_vd_t_i16:
    mov rbx, TAG_I16
    jmp .Lps_vd_t_adv
.Lps_vd_t_i32:
    mov rbx, TAG_I32
    jmp .Lps_vd_t_adv
.Lps_vd_t_i64:
    mov rbx, TAG_I64
    jmp .Lps_vd_t_adv
.Lps_vd_t_f64:
    mov rbx, TAG_F64
    jmp .Lps_vd_t_adv
.Lps_vd_t_f32:
    lea rdi, [err_f32_reserved]
    call parse_error
.Lps_vd_t_adv:
    call advance_tok

.Lps_vd_chk_eq:
    call peek_tok
    cmp rax, TOK_ASSIGN
    jne .Lps_vd_no_init
    call advance_tok
    call parse_expr
    mov rdi, rbx
    call emit_type_cast
    jmp .Lps_vd_store

.Lps_vd_no_init:
    lea rdi, [ins_mov_rax_tag_nalla]
    call emit_cstr

.Lps_vd_store:
    pop rsi                   # name_len
    pop rdi                   # name_ptr
    mov rdx, rbx              # var_type
    call sym_add
    mov rdi, rax
    call emit_store_var

    mov rdi, TOK_SEMICOLON
    lea rsi, [err_expect_semi]
    call expect_tok
    pop rbx
    ret

.Lps_vd_err:
    lea rdi, [err_expect_ident]
    call parse_error

# Check if ident[...] = expr; vs expression statement ident[...];
.Lps_check_idx_assign:
    push rbx
    mov rax, qword ptr [cur_tok_idx]
    push rax
    call advance_tok          # ident
    call advance_tok          # '['
    mov rbx, 1
.Lcia_scan:
    call peek_tok
    cmp rax, TOK_EOF
    je .Lcia_not_assign
    cmp rax, TOK_LBRACKET
    jne .Lcia_chk_r
    inc rbx
    jmp .Lcia_adv
.Lcia_chk_r:
    cmp rax, TOK_RBRACKET
    jne .Lcia_adv
    dec rbx
    jz .Lcia_after_r
.Lcia_adv:
    call advance_tok
    jmp .Lcia_scan
.Lcia_after_r:
    call advance_tok          # consume ']'
    call peek_tok
    cmp rax, TOK_ASSIGN
    je .Lcia_is_assign
.Lcia_not_assign:
    pop rax
    mov qword ptr [cur_tok_idx], rax
    pop rbx
    jmp .Lps_expr_stmt

.Lcia_is_assign:
    pop rax
    mov qword ptr [cur_tok_idx], rax
    pop rbx
    call peek_tok
    mov rdi, rdx
    mov rsi, rcx
    call sym_lookup_full
    test rax, rax
    jz .Lps_assign_undef
    cmp qword ptr [rax + 96], 0
    jne .Lps_use_after_free
    mov rax, qword ptr [rax + 72]
    push rax                  # stack_offset
    call advance_tok          # ident
    call advance_tok          # '['
    pop rdi
    call emit_load_var
    lea rdi, [ins_push_pair]
    call emit_cstr
    call parse_expr           # index -> (rax, rdx)
    mov rdi, TOK_RBRACKET
    lea rsi, [err_expect_rbrack]
    call expect_tok
    mov rdi, TOK_ASSIGN
    lea rsi, [err_unexpected_tok]
    call expect_tok
    lea rdi, [ins_push_pair]
    call emit_cstr
    call parse_expr           # value -> (rax, rdx)
    lea rdi, [cg_pop_idx_set]
    call emit_cstr
    lea rdi, [ins_call_idx_set]
    call emit_cstr
    mov rdi, TOK_SEMICOLON
    lea rsi, [err_expect_semi]
    call expect_tok
    ret

.Lps_assign:
    push rbx
    push r12
    push r13
    call peek_tok
    mov rdi, rdx
    mov rsi, rcx
    call sym_lookup_full
    test rax, rax
    jz .Lps_assign_undef
    cmp qword ptr [rax + 96], 0
    jne .Lps_use_after_free
    mov r13, rax              # lhs sym_ptr
    mov rbx, qword ptr [rax + 72] # stack_offset
    mov r12, qword ptr [rax + 80] # var_type
    call advance_tok          # consume ident

    call peek_tok
    push rax                  # assign op
    call advance_tok          # consume op

    # Escape check: if op == '=' and rhs is a single TOK_IDENT followed by ';'
    cmp qword ptr [rsp], TOK_ASSIGN
    jne .Lps_assign_eval
    call peek_tok
    cmp rax, TOK_IDENT
    jne .Lps_assign_eval
    mov rdi, 1
    call peek_tok_at
    cmp rax, TOK_SEMICOLON
    jne .Lps_assign_eval
    call peek_tok
    mov rdi, rdx
    mov rsi, rcx
    call sym_lookup_full
    test rax, rax
    jz .Lps_assign_eval
    mov r8, qword ptr [rax + 88]  # rhs.region_id
    cmp r8, qword ptr [r13 + 88]  # rhs.region_id > lhs.region_id?
    jle .Lps_assign_eval
    cmp qword ptr [r13 + 80], 0   # typed int?
    jne .Lps_assign_eval
    cmp qword ptr [rax + 80], 0
    jne .Lps_assign_eval
    lea rdi, [err_region_escape]
    call parse_error

.Lps_assign_eval:
    call parse_expr           # rhs -> (rax, rdx)
    pop rcx                   # assign op

    cmp rcx, TOK_ASSIGN
    je .Lps_assign_store

    push rcx
    lea rdi, [ins_push_pair]
    call emit_cstr
    mov rdi, rbx
    call emit_load_var
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [cg_pop_rhs]
    call emit_cstr
    pop rcx

    cmp rcx, TOK_PLUS_ASSIGN
    je .Lps_ca_add
    cmp rcx, TOK_MINUS_ASSIGN
    je .Lps_ca_sub
    cmp rcx, TOK_STAR_ASSIGN
    je .Lps_ca_mul
    cmp rcx, TOK_SLASH_ASSIGN
    je .Lps_ca_div
    lea rdi, [ins_call_mod]
    call emit_cstr
    jmp .Lps_assign_store
.Lps_ca_add:
    lea rdi, [ins_call_add]
    call emit_cstr
    jmp .Lps_assign_store
.Lps_ca_sub:
    lea rdi, [ins_call_sub]
    call emit_cstr
    jmp .Lps_assign_store
.Lps_ca_mul:
    lea rdi, [ins_call_mul]
    call emit_cstr
    jmp .Lps_assign_store
.Lps_ca_div:
    lea rdi, [ins_call_div]
    call emit_cstr

.Lps_assign_store:
    mov rdi, r12
    call emit_type_cast
    mov rdi, rbx
    call emit_store_var
    mov rdi, TOK_SEMICOLON
    lea rsi, [err_expect_semi]
    call expect_tok
    pop r13
    pop r12
    pop rbx
    ret

.Lps_use_after_free:
    lea rdi, [err_use_after_free]
    call parse_error

.Lps_assign_undef:
    lea rdi, [err_undef_var]
    call parse_error

.Lps_print:
    call advance_tok
.Lps_print_loop:
    call parse_expr
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_print_val]
    call emit_cstr

    call peek_tok
    cmp rax, TOK_COMMA
    jne .Lps_print_done
    call advance_tok
    lea rdi, [ins_call_print_sp]
    call emit_cstr
    jmp .Lps_print_loop

.Lps_print_done:
    lea rdi, [ins_call_print_nl]
    call emit_cstr
    mov rdi, TOK_SEMICOLON
    lea rsi, [err_expect_semi]
    call expect_tok
    ret

.Lps_if:
    push rbx
    push r12
    call new_label
    mov rbx, rax

.Lps_if_branch:
    call advance_tok
    mov rdi, TOK_LPAREN
    lea rsi, [err_expect_lparen]
    call expect_tok
    call parse_expr
    mov rdi, TOK_RPAREN
    lea rsi, [err_expect_rparen]
    call expect_tok

    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_truthy]
    call emit_cstr

    call new_label
    mov r12, rax
    lea rdi, [ins_test_rax_jz]
    call emit_cstr
    mov rdi, r12
    call emit_label_ref
    lea rdi, [cg_nl]
    call emit_cstr

    call parse_block

    lea rdi, [ins_jmp]
    call emit_cstr
    mov rdi, rbx
    call emit_label_ref
    lea rdi, [cg_nl]
    call emit_cstr

    mov rdi, r12
    call emit_label_def

    call peek_tok
    cmp rax, TOK_NAHI_TO_BHAI
    je .Lps_if_branch
    cmp rax, TOK_WARNA_BHAI
    jne .Lps_if_end

    call advance_tok
    call parse_block

.Lps_if_end:
    mov rdi, rbx
    call emit_label_def
    pop r12
    pop rbx
    ret

.Lps_while:
    push rbx
    push r12
    call new_label
    mov rbx, rax
    call new_label
    mov r12, rax

    mov rax, qword ptr [loop_depth]
    cmp rax, MAX_LOOP_DEPTH
    jge .Lps_loop_overflow
    mov qword ptr [continue_label_stack + rax * 8], rbx
    mov qword ptr [break_label_stack + rax * 8], r12
    inc rax
    mov qword ptr [loop_depth], rax

    mov rdi, rbx
    call emit_label_def

    call advance_tok
    mov rdi, TOK_LPAREN
    lea rsi, [err_expect_lparen]
    call expect_tok
    call parse_expr
    mov rdi, TOK_RPAREN
    lea rsi, [err_expect_rparen]
    call expect_tok

    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_truthy]
    call emit_cstr
    lea rdi, [ins_test_rax_jz]
    call emit_cstr
    mov rdi, r12
    call emit_label_ref
    lea rdi, [cg_nl]
    call emit_cstr

    call parse_block

    lea rdi, [ins_jmp]
    call emit_cstr
    mov rdi, rbx
    call emit_label_ref
    lea rdi, [cg_nl]
    call emit_cstr

    mov rdi, r12
    call emit_label_def

    dec qword ptr [loop_depth]
    pop r12
    pop rbx
    ret

.Lps_loop_overflow:
    lea rdi, [err_loop_depth]
    call parse_error

# emit_loop_region_cleanup() - cleans up any jagah bhai regions opened inside current loop
emit_loop_region_cleanup:
    push rbx
    mov rbx, qword ptr [region_depth]
    dec rbx
.Lelrc_loop:
    cmp rbx, 0
    jl .Lelrc_done
    mov rax, rbx
    shl rax, 5
    mov rcx, qword ptr [region_stack + rax + 24] # loop_depth at entry
    cmp rcx, qword ptr [loop_depth]
    jl .Lelrc_done
    mov rdi, qword ptr [region_stack + rax + 8]
    mov rsi, qword ptr [region_stack + rax + 16]
    call emit_region_cleanup
    dec rbx
    jmp .Lelrc_loop
.Lelrc_done:
    pop rbx
    ret

.Lps_break:
    mov rax, qword ptr [loop_depth]
    test rax, rax
    jz .Lps_loop_ctrl_err
    push rbx
    dec rax
    mov rbx, qword ptr [break_label_stack + rax * 8]
    call advance_tok
    mov rdi, TOK_SEMICOLON
    lea rsi, [err_expect_semi]
    call expect_tok
    call emit_loop_region_cleanup
    lea rdi, [ins_jmp]
    call emit_cstr
    mov rdi, rbx
    call emit_label_ref
    lea rdi, [cg_nl]
    call emit_cstr
    pop rbx
    ret

.Lps_continue:
    mov rax, qword ptr [loop_depth]
    test rax, rax
    jz .Lps_loop_ctrl_err
    push rbx
    dec rax
    mov rbx, qword ptr [continue_label_stack + rax * 8]
    call advance_tok
    mov rdi, TOK_SEMICOLON
    lea rsi, [err_expect_semi]
    call expect_tok
    call emit_loop_region_cleanup
    lea rdi, [ins_jmp]
    call emit_cstr
    mov rdi, rbx
    call emit_label_ref
    lea rdi, [cg_nl]
    call emit_cstr
    pop rbx
    ret

.Lps_loop_ctrl_err:
    lea rdi, [err_loop_ctrl]
    call parse_error

# ==========================================================
# Expression Parser
# ==========================================================
parse_expr:
    jmp parse_or

parse_or:
    push rbx
    push r12
    call parse_and
.Lpo_loop:
    call peek_tok
    cmp rax, TOK_OR
    jne .Lpo_done
    call advance_tok
    call new_label
    mov rbx, rax
    call new_label
    mov r12, rax
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_truthy]
    call emit_cstr
    lea rdi, [ins_test_rax_jnz]
    call emit_cstr
    mov rdi, rbx
    call emit_label_ref
    lea rdi, [cg_nl]
    call emit_cstr
    call parse_and
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_truthy]
    call emit_cstr
    lea rdi, [ins_test_rax_jnz]
    call emit_cstr
    mov rdi, rbx
    call emit_label_ref
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_bool_false]
    call emit_cstr
    lea rdi, [ins_jmp]
    call emit_cstr
    mov rdi, r12
    call emit_label_ref
    lea rdi, [cg_nl]
    call emit_cstr
    mov rdi, rbx
    call emit_label_def
    lea rdi, [ins_bool_true]
    call emit_cstr
    mov rdi, r12
    call emit_label_def
    jmp .Lpo_loop
.Lpo_done:
    pop r12
    pop rbx
    ret

parse_and:
    push rbx
    push r12
    call parse_bitor
.Lpa_loop:
    call peek_tok
    cmp rax, TOK_AND
    jne .Lpa_done
    call advance_tok
    call new_label
    mov rbx, rax
    call new_label
    mov r12, rax
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_truthy]
    call emit_cstr
    lea rdi, [ins_test_rax_jz]
    call emit_cstr
    mov rdi, rbx
    call emit_label_ref
    lea rdi, [cg_nl]
    call emit_cstr
    call parse_bitor
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_truthy]
    call emit_cstr
    lea rdi, [ins_test_rax_jz]
    call emit_cstr
    mov rdi, rbx
    call emit_label_ref
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_bool_true]
    call emit_cstr
    lea rdi, [ins_jmp]
    call emit_cstr
    mov rdi, r12
    call emit_label_ref
    lea rdi, [cg_nl]
    call emit_cstr
    mov rdi, rbx
    call emit_label_def
    lea rdi, [ins_bool_false]
    call emit_cstr
    mov rdi, r12
    call emit_label_def
    jmp .Lpa_loop
.Lpa_done:
    pop r12
    pop rbx
    ret

parse_bitor:
    call parse_bitxor
.Lpbo_loop:
    call peek_tok
    cmp rax, TOK_BIT_OR
    jne .Lpbo_done
    call advance_tok
    lea rdi, [ins_push_pair]
    call emit_cstr
    call parse_bitxor
    lea rdi, [ins_pop_lhs_mov_rhs]
    call emit_cstr
    lea rdi, [ins_call_bit_or]
    call emit_cstr
    jmp .Lpbo_loop
.Lpbo_done:
    ret

parse_bitxor:
    call parse_bitand
.Lpbx_loop:
    call peek_tok
    cmp rax, TOK_BIT_XOR
    jne .Lpbx_done
    call advance_tok
    lea rdi, [ins_push_pair]
    call emit_cstr
    call parse_bitand
    lea rdi, [ins_pop_lhs_mov_rhs]
    call emit_cstr
    lea rdi, [ins_call_bit_xor]
    call emit_cstr
    jmp .Lpbx_loop
.Lpbx_done:
    ret

parse_bitand:
    call parse_eq
.Lpba_loop:
    call peek_tok
    cmp rax, TOK_BIT_AND
    jne .Lpba_done
    call advance_tok
    lea rdi, [ins_push_pair]
    call emit_cstr
    call parse_eq
    lea rdi, [ins_pop_lhs_mov_rhs]
    call emit_cstr
    lea rdi, [ins_call_bit_and]
    call emit_cstr
    jmp .Lpba_loop
.Lpba_done:
    ret

parse_eq:
    push rbx
    call parse_rel
.Lpe_loop:
    call peek_tok
    cmp rax, TOK_EQ
    je .Lpe_op
    cmp rax, TOK_NEQ
    je .Lpe_op
    pop rbx
    ret
.Lpe_op:
    mov rbx, rax
    call advance_tok
    lea rdi, [ins_push_pair]
    call emit_cstr
    call parse_rel
    lea rdi, [ins_pop_lhs_mov_rhs]
    call emit_cstr
    cmp rbx, TOK_EQ
    je .Lpe_eq
    lea rdi, [ins_call_neq]
    call emit_cstr
    jmp .Lpe_loop
.Lpe_eq:
    lea rdi, [ins_call_eq]
    call emit_cstr
    jmp .Lpe_loop

parse_rel:
    push rbx
    call parse_shift
.Lpr_loop:
    call peek_tok
    cmp rax, TOK_LT
    je .Lpr_op
    cmp rax, TOK_LTE
    je .Lpr_op
    cmp rax, TOK_GT
    je .Lpr_op
    cmp rax, TOK_GTE
    je .Lpr_op
    pop rbx
    ret
.Lpr_op:
    mov rbx, rax
    call advance_tok
    lea rdi, [ins_push_pair]
    call emit_cstr
    call parse_shift
    lea rdi, [ins_pop_lhs_mov_rhs]
    call emit_cstr
    cmp rbx, TOK_LT
    je .Lpr_lt
    cmp rbx, TOK_LTE
    je .Lpr_lte
    cmp rbx, TOK_GT
    je .Lpr_gt
    lea rdi, [ins_call_gte]
    call emit_cstr
    jmp .Lpr_loop
.Lpr_lt:
    lea rdi, [ins_call_lt]
    call emit_cstr
    jmp .Lpr_loop
.Lpr_lte:
    lea rdi, [ins_call_lte]
    call emit_cstr
    jmp .Lpr_loop
.Lpr_gt:
    lea rdi, [ins_call_gt]
    call emit_cstr
    jmp .Lpr_loop

parse_shift:
    push rbx
    call parse_add
.Lps_loop:
    call peek_tok
    cmp rax, TOK_SHL
    je .Lps_op
    cmp rax, TOK_SHR
    je .Lps_op
    pop rbx
    ret
.Lps_op:
    mov rbx, rax
    call advance_tok
    lea rdi, [ins_push_pair]
    call emit_cstr
    call parse_add
    lea rdi, [ins_pop_lhs_mov_rhs]
    call emit_cstr
    cmp rbx, TOK_SHL
    je .Lps_shl
    lea rdi, [ins_call_shr]
    call emit_cstr
    jmp .Lps_loop
.Lps_shl:
    lea rdi, [ins_call_shl]
    call emit_cstr
    jmp .Lps_loop

parse_add:
    push rbx
    call parse_mul
.Lpad_loop:
    call peek_tok
    cmp rax, TOK_PLUS
    je .Lpad_op
    cmp rax, TOK_MINUS
    je .Lpad_op
    pop rbx
    ret
.Lpad_op:
    mov rbx, rax
    call advance_tok
    lea rdi, [ins_push_pair]
    call emit_cstr
    call parse_mul
    lea rdi, [ins_pop_lhs_mov_rhs]
    call emit_cstr
    cmp rbx, TOK_PLUS
    je .Lpad_plus
    lea rdi, [ins_call_sub]
    call emit_cstr
    jmp .Lpad_loop
.Lpad_plus:
    lea rdi, [ins_call_add]
    call emit_cstr
    jmp .Lpad_loop

parse_mul:
    push rbx
    call parse_unary
.Lpm_loop:
    call peek_tok
    cmp rax, TOK_STAR
    je .Lpm_op
    cmp rax, TOK_SLASH
    je .Lpm_op
    cmp rax, TOK_PERCENT
    je .Lpm_op
    pop rbx
    ret
.Lpm_op:
    mov rbx, rax
    call advance_tok
    lea rdi, [ins_push_pair]
    call emit_cstr
    call parse_unary
    lea rdi, [ins_pop_lhs_mov_rhs]
    call emit_cstr
    cmp rbx, TOK_STAR
    je .Lpm_mul
    cmp rbx, TOK_SLASH
    je .Lpm_div
    lea rdi, [ins_call_mod]
    call emit_cstr
    jmp .Lpm_loop
.Lpm_mul:
    lea rdi, [ins_call_mul]
    call emit_cstr
    jmp .Lpm_loop
.Lpm_div:
    lea rdi, [ins_call_div]
    call emit_cstr
    jmp .Lpm_loop

parse_unary:
    call peek_tok
    cmp rax, TOK_MINUS
    je .Lpu_neg
    cmp rax, TOK_NOT
    je .Lpu_not
    cmp rax, TOK_BIT_NOT
    je .Lpu_bitnot
    cmp rax, TOK_PLUS
    je .Lpu_pos
    jmp parse_postfix
.Lpu_pos:
    call advance_tok
    jmp parse_unary
.Lpu_neg:
    call advance_tok
    call parse_unary
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_neg]
    call emit_cstr
    ret
.Lpu_not:
    call advance_tok
    call parse_unary
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_not]
    call emit_cstr
    ret
.Lpu_bitnot:
    call advance_tok
    call parse_unary
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_bit_not]
    call emit_cstr
    ret

parse_postfix:
    call parse_primary
.Lppf_loop:
    call peek_tok
    cmp rax, TOK_LBRACKET
    jne .Lppf_done
    call advance_tok
    lea rdi, [ins_push_pair]
    call emit_cstr
    call parse_expr
    mov rdi, TOK_RBRACKET
    lea rsi, [err_expect_rbrack]
    call expect_tok
    lea rdi, [ins_pop_lhs_mov_rhs]
    call emit_cstr
    lea rdi, [ins_call_idx_get]
    call emit_cstr
    jmp .Lppf_loop
.Lppf_done:
    ret

# parse_call_args() -> pushes each (rdx, rax) pair onto stack, returns rax = arg_count
parse_call_args:
    push rbx
    xor rbx, rbx
    call peek_tok
    cmp rax, TOK_RPAREN
    je .Lpca_done
.Lpca_loop:
    call parse_expr
    lea rdi, [ins_push_arg_pair]
    call emit_cstr
    inc rbx
    call peek_tok
    cmp rax, TOK_COMMA
    jne .Lpca_done
    call advance_tok
    jmp .Lpca_loop
.Lpca_done:
    mov rdi, TOK_RPAREN
    lea rsi, [err_expect_rparen]
    call expect_tok
    mov rax, rbx
    pop rbx
    ret

# emit_cleanup_args(rdi: arg_count)
emit_cleanup_args:
    test rdi, rdi
    jz .Leca_done
    push rdi
    lea rdi, [ins_add_rsp]
    call emit_cstr
    pop rdi
    shl rdi, 4
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
.Leca_done:
    ret

parse_primary:
    call peek_tok
    cmp rax, TOK_INT
    je .Lp_int
    cmp rax, TOK_FLOAT
    je .Lp_float
    cmp rax, TOK_STR
    je .Lp_str
    cmp rax, TOK_SAHI
    je .Lp_sahi
    cmp rax, TOK_GALAT
    je .Lp_galat
    cmp rax, TOK_NALLA
    je .Lp_nalla
    cmp rax, TOK_I8
    je .Lp_cast_i8
    cmp rax, TOK_I16
    je .Lp_cast_i16
    cmp rax, TOK_I32
    je .Lp_cast_i32
    cmp rax, TOK_I64
    je .Lp_cast_i64
    cmp rax, TOK_F64
    je .Lp_cast_f64
    cmp rax, TOK_F32
    je .Lp_cast_f32
    cmp rax, TOK_IDENT
    je .Lp_ident_or_call
    cmp rax, TOK_LPAREN
    je .Lp_paren

    lea rdi, [err_unexpected_tok]
    call parse_error

.Lp_cast_i8:
    mov rdi, TAG_I8
    jmp .Lp_cast_common
.Lp_cast_i16:
    mov rdi, TAG_I16
    jmp .Lp_cast_common
.Lp_cast_i32:
    mov rdi, TAG_I32
    jmp .Lp_cast_common
.Lp_cast_i64:
    mov rdi, TAG_I64
    jmp .Lp_cast_common
.Lp_cast_f64:
    mov rdi, TAG_F64
    jmp .Lp_cast_common
.Lp_cast_f32:
    lea rdi, [err_f32_reserved]
    call parse_error
.Lp_cast_common:
    push rdi
    call advance_tok
    mov rdi, TOK_LPAREN
    lea rsi, [err_expect_lparen]
    call expect_tok
    call parse_expr
    mov rdi, TOK_RPAREN
    lea rsi, [err_expect_rparen]
    call expect_tok
    pop rdi
    call emit_type_cast
    ret

.Lp_int:
    push rdx
    call advance_tok
    lea rdi, [ins_mov_rax_int_1]
    call emit_cstr
    pop rdi
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    ret

.Lp_float:
    # peek_tok gave us the raw text in rdx/rcx. Parse it before advancing so a
    # range error still reports the literal's own line.
    mov rdi, rdx
    mov rsi, rcx
    call f64_parse_literal
    test rdx, rdx
    jnz .Lp_float_range

    push rbx
    mov rbx, rax
    call advance_tok
    lea rdi, [ins_mov_rax_f64_1]
    call emit_cstr
    mov rdi, rbx
    call emit_hex_u64
    lea rdi, [cg_nl]
    call emit_cstr
    pop rbx
    ret

.Lp_float_range:
    lea rdi, [err_float_range]
    call parse_error

.Lp_str:
    push rdx
    push rcx
    call advance_tok
    pop rsi
    pop rdi
    call emit_rodata_str
    push rax
    lea rdi, [ins_mov_rax_str_1]
    call emit_cstr
    pop rdi
    call emit_int
    lea rdi, [ins_rip_end]
    call emit_cstr
    ret

.Lp_sahi:
    call advance_tok
    lea rdi, [ins_mov_rax_bool_1]
    call emit_cstr
    mov rdi, 1
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    ret

.Lp_galat:
    call advance_tok
    lea rdi, [ins_mov_rax_bool_1]
    call emit_cstr
    xor rdi, rdi
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    ret

.Lp_nalla:
    call advance_tok
    lea rdi, [ins_mov_rax_tag_nalla]
    call emit_cstr
    ret

.Lp_ident_or_call:
    push rdx
    push rcx
    mov rdi, 1
    call peek_tok_at
    cmp rax, TOK_LPAREN
    je .Lp_call
    pop rcx
    pop rdx
    mov rdi, rdx
    mov rsi, rcx
    call sym_lookup_full
    test rax, rax
    jz .Lp_undef
    cmp qword ptr [rax + 96], 0
    jne .Lps_use_after_free
    mov rax, qword ptr [rax + 72]
    push rax
    call advance_tok
    pop rdi
    call emit_load_var
    ret
.Lp_undef:
    lea rdi, [err_undef_var]
    call parse_error

.Lp_call:
    call advance_tok          # consume ident
    call advance_tok          # consume '('
    mov rax, qword ptr [cur_tok_idx]
    mov qword ptr [last_call_arg_tok], rax
    call parse_call_args      # rax = arg_count
    pop rcx                   # name_len
    pop rdx                   # name_ptr
    push rbx
    push r12
    push r13
    mov rbx, rax              # arg_count
    mov r12, rdx              # name_ptr
    mov r13, rcx              # name_len

    # Check user-defined functions first
    mov rdi, r12
    mov rsi, r13
    call fn_lookup
    test rax, rax
    jnz .Lp_call_user

    # Check built-in functions
    # 0-arg: argc
    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_argc]
    mov rcx, 4
    call streq_len
    test rax, rax
    jnz .Lp_bi_argc

    # 1-arg: len, argv, buf_new, buf_to_str, file_close, file_read_all, net_accept, exit_bhai
    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_len]
    mov rcx, 3
    call streq_len
    test rax, rax
    jnz .Lp_bi_len

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_argv]
    mov rcx, 4
    call streq_len
    test rax, rax
    jnz .Lp_bi_argv

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_buf_new]
    mov rcx, 7
    call streq_len
    test rax, rax
    jnz .Lp_bi_buf_new

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_buf_to_str]
    mov rcx, 10
    call streq_len
    test rax, rax
    jnz .Lp_bi_buf_to_str

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_file_close]
    mov rcx, 10
    call streq_len
    test rax, rax
    jnz .Lp_bi_file_close

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_file_read_all]
    mov rcx, 13
    call streq_len
    test rax, rax
    jnz .Lp_bi_file_read_all

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_net_accept]
    mov rcx, 10
    call streq_len
    test rax, rax
    jnz .Lp_bi_net_accept

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_exit_bhai]
    mov rcx, 9
    call streq_len
    test rax, rax
    jnz .Lp_bi_exit

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_arena_new]
    mov rcx, 9
    call streq_len
    test rax, rax
    jnz .Lp_bi_arena_new

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_arena_use]
    mov rcx, 9
    call streq_len
    test rax, rax
    jnz .Lp_bi_arena_use

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_arena_reset]
    mov rcx, 11
    call streq_len
    test rax, rax
    jnz .Lp_bi_arena_reset

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_arena_free]
    mov rcx, 10
    call streq_len
    test rax, rax
    jnz .Lp_bi_arena_free

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_arena_used]
    mov rcx, 10
    call streq_len
    test rax, rax
    jnz .Lp_bi_arena_used

    # 2-arg: buf_push, file_write_all, net_listen, arena_alloc
    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_buf_push]
    mov rcx, 8
    call streq_len
    test rax, rax
    jnz .Lp_bi_buf_push

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_file_write_all]
    mov rcx, 14
    call streq_len
    test rax, rax
    jnz .Lp_bi_file_write_all

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_net_listen]
    mov rcx, 10
    call streq_len
    test rax, rax
    jnz .Lp_bi_net_listen

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_arena_alloc]
    mov rcx, 11
    call streq_len
    test rax, rax
    jnz .Lp_bi_arena_alloc

    # 3-arg: file_open, file_read, file_write, net_socket, net_bind, net_connect, net_send, net_recv
    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_file_open]
    mov rcx, 9
    call streq_len
    test rax, rax
    jnz .Lp_bi_file_open

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_file_read]
    mov rcx, 9
    call streq_len
    test rax, rax
    jnz .Lp_bi_file_read

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_file_write]
    mov rcx, 10
    call streq_len
    test rax, rax
    jnz .Lp_bi_file_write

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_net_socket]
    mov rcx, 10
    call streq_len
    test rax, rax
    jnz .Lp_bi_net_socket

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_net_bind]
    mov rcx, 8
    call streq_len
    test rax, rax
    jnz .Lp_bi_net_bind

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_net_connect]
    mov rcx, 11
    call streq_len
    test rax, rax
    jnz .Lp_bi_net_connect

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_net_send]
    mov rcx, 8
    call streq_len
    test rax, rax
    jnz .Lp_bi_net_send

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_net_recv]
    mov rcx, 8
    call streq_len
    test rax, rax
    jnz .Lp_bi_net_recv

    # Variadic: syscall(num, ...) / hukum(num, ...)
    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_syscall]
    mov rcx, 7
    call streq_len
    test rax, rax
    jnz .Lp_bi_syscall

    mov rdi, r12
    mov rsi, r13
    lea rdx, [hi_hukum]
    mov rcx, 5
    call streq_len
    test rax, rax
    jnz .Lp_bi_syscall

    # Check Hinglish built-in table
    push r14
    lea r14, [hinglish_bi_table]
.Lp_hi_tbl_loop:
    mov rdx, qword ptr [r14]
    test rdx, rdx
    jz .Lp_hi_tbl_none
    mov rcx, qword ptr [r14 + 8]
    mov rdi, r12
    mov rsi, r13
    call streq_len
    test rax, rax
    jnz .Lp_hi_tbl_hit
    add r14, 32
    jmp .Lp_hi_tbl_loop
.Lp_hi_tbl_hit:
    mov rax, qword ptr [r14 + 16]
    mov rdi, qword ptr [r14 + 24]
    pop r14
    cmp rax, 0
    je .Lp_bi_emit0
    cmp rax, 1
    je .Lp_bi_emit1
    cmp rax, 2
    je .Lp_bi_emit2
    jmp .Lp_bi_emit3
.Lp_hi_tbl_none:
    pop r14

    lea rdi, [err_undef_fn]
    call parse_error

.Lp_call_user:
    cmp rbx, rdx
    jne .Lp_call_arg_err
    lea rdi, [ins_call_fn_pfx]
    call emit_cstr
    mov rdi, r12
    mov rsi, r13
    call emit_to_cur_bytes
    lea rdi, [cg_nl]
    call emit_cstr
    mov rdi, rbx
    call emit_cleanup_args
    pop r13
    pop r12
    pop rbx
    ret

.Lp_call_arg_err:
    lea rdi, [err_arg_count]
    call parse_error

.Lp_bi_argc:
    lea rdi, [ins_call_bi_argc]
    jmp .Lp_bi_emit0
.Lp_bi_len:
    lea rdi, [ins_call_bi_len]
    jmp .Lp_bi_emit1
.Lp_bi_argv:
    lea rdi, [ins_call_bi_argv]
    jmp .Lp_bi_emit1
.Lp_bi_buf_new:
    lea rdi, [ins_call_bi_buf_new]
    jmp .Lp_bi_emit1
.Lp_bi_buf_to_str:
    lea rdi, [ins_call_bi_buf_to_str]
    jmp .Lp_bi_emit1
.Lp_bi_file_close:
    lea rdi, [ins_call_bi_file_close]
    jmp .Lp_bi_emit1
.Lp_bi_file_read_all:
    lea rdi, [ins_call_bi_file_read_all]
    jmp .Lp_bi_emit1
.Lp_bi_net_accept:
    lea rdi, [ins_call_bi_net_accept]
    jmp .Lp_bi_emit1
.Lp_bi_exit:
    lea rdi, [ins_call_bi_exit]
    jmp .Lp_bi_emit1
.Lp_bi_arena_new:
    lea rdi, [ins_call_bi_arena_new]
    jmp .Lp_bi_emit1
.Lp_bi_arena_use:
    lea rdi, [ins_call_bi_arena_use]
    jmp .Lp_bi_emit1
.Lp_bi_arena_reset:
    lea rdi, [ins_call_bi_arena_reset]
    jmp .Lp_bi_emit1
.Lp_bi_arena_free:
    lea rdi, [ins_call_bi_arena_free]
    jmp .Lp_bi_emit1
.Lp_bi_arena_used:
    lea rdi, [ins_call_bi_arena_used]
    jmp .Lp_bi_emit1

.Lp_bi_buf_push:
    lea rdi, [ins_call_bi_buf_push]
    jmp .Lp_bi_emit2
.Lp_bi_file_write_all:
    lea rdi, [ins_call_bi_file_write_all]
    jmp .Lp_bi_emit2
.Lp_bi_net_listen:
    lea rdi, [ins_call_bi_net_listen]
    jmp .Lp_bi_emit2
.Lp_bi_arena_alloc:
    lea rdi, [ins_call_bi_arena_alloc]
    jmp .Lp_bi_emit2

.Lp_bi_file_open:
    lea rdi, [ins_call_bi_file_open]
    jmp .Lp_bi_emit3
.Lp_bi_file_read:
    lea rdi, [ins_call_bi_file_read]
    jmp .Lp_bi_emit3
.Lp_bi_file_write:
    lea rdi, [ins_call_bi_file_write]
    jmp .Lp_bi_emit3
.Lp_bi_net_socket:
    lea rdi, [ins_call_bi_net_socket]
    jmp .Lp_bi_emit3
.Lp_bi_net_bind:
    lea rdi, [ins_call_bi_net_bind]
    jmp .Lp_bi_emit3
.Lp_bi_net_connect:
    lea rdi, [ins_call_bi_net_connect]
    jmp .Lp_bi_emit3
.Lp_bi_net_send:
    lea rdi, [ins_call_bi_net_send]
    jmp .Lp_bi_emit3
.Lp_bi_net_recv:
    lea rdi, [ins_call_bi_net_recv]
    jmp .Lp_bi_emit3

.Lp_bi_emit0:
    cmp rbx, 0
    jne .Lp_call_arg_err
    call emit_cstr
    pop r13
    pop r12
    pop rbx
    ret

.Lp_bi_emit1:
    cmp rbx, 1
    jne .Lp_call_arg_err
    push rdi
    lea rax, [ins_call_bi_arena_free]
    cmp rdi, rax
    jne .Lp_bi_emit1_go
    mov rax, qword ptr [last_call_arg_tok]
    imul rax, TOKEN_SIZE
    lea r8, [tokens_buf + rax]
    cmp qword ptr [r8], TOK_IDENT
    jne .Lp_bi_emit1_go
    mov rdi, qword ptr [r8 + 8]
    mov rsi, qword ptr [r8 + 16]
    call sym_lookup_full
    test rax, rax
    jz .Lp_bi_emit1_go
    mov qword ptr [rax + 96], 1
.Lp_bi_emit1_go:
    lea rdi, [ins_pop_unary]
    call emit_cstr
    pop rdi
    call emit_cstr
    pop r13
    pop r12
    pop rbx
    ret

.Lp_bi_emit2:
    cmp rbx, 2
    jne .Lp_call_arg_err
    push rdi
    lea rdi, [ins_pop_2args]
    call emit_cstr
    pop rdi
    call emit_cstr
    pop r13
    pop r12
    pop rbx
    ret

.Lp_bi_emit3:
    cmp rbx, 3
    jne .Lp_call_arg_err
    push rdi
    lea rdi, [ins_pop_3args]
    call emit_cstr
    pop rdi
    call emit_cstr
    pop r13
    pop r12
    pop rbx
    ret

.Lp_bi_syscall:
    cmp rbx, 1
    jl .Lp_call_arg_err
    lea rdi, [ins_mov_rdi_imm]
    call emit_cstr
    mov rdi, rbx
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_call_syscall]
    call emit_cstr
    mov rdi, rbx
    call emit_cleanup_args
    pop r13
    pop r12
    pop rbx
    ret

.Lp_paren:
    call advance_tok
    call parse_expr
    mov rdi, TOK_RPAREN
    lea rsi, [err_expect_rparen]
    call expect_tok
    ret

.section .rodata
ins_pop_unary: .asciz "    pop rdi\n    pop rsi\n"
ins_pop_2args: .asciz "    pop rdx\n    pop rcx\n    pop rdi\n    pop rsi\n"
ins_pop_3args: .asciz "    pop r8\n    pop r9\n    pop rdx\n    pop rcx\n    pop rdi\n    pop rsi\n"
