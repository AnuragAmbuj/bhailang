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
err_unknown_type:   .asciz ": unknown type\n"
err_expect_struct_name: .asciz ": expected struct name\n"
err_struct_init:    .asciz ": struct variable must be initialized\n"
err_struct_literal: .asciz ": invalid struct literal\n"
err_struct_empty:   .asciz ": struct must declare at least one field\n"
err_struct_var_name:.asciz ": variable name collides with a struct type\n"
err_struct_dup_field:.asciz ": duplicate struct field\n"
err_struct_field_ty:.asciz ": invalid struct field type\n"
err_struct_context: .asciz ": struct value not allowed here\n"
err_struct_assign:  .asciz ": struct types do not match\n"
err_khud_outside:   .asciz ": 'khud' is only valid inside a method\n"
err_unknown_method: .asciz ": unknown method\n"
err_method_recv:    .asciz ": method receiver is not a struct\n"
err_method_field:   .asciz ": method name collides with a struct field\n"
err_unknown_field:  .asciz ": unknown struct field\n"
err_struct_collide: .asciz ": name already used\n"
err_uninit_local:   .asciz ": struct variable must be initialized\n"
err_missing_field:  .asciz ": missing struct field in literal\n"
err_expect_colon:   .asciz ": expected ':'\n"
err_expect_comma:   .asciz ": expected ','\n"
err_dup_field_init: .asciz ": duplicate struct field in literal\n"
err_proto_ctx:      .asciz ": protocol value not allowed here\n"
err_proto_impl:     .asciz ": struct does not implement protocol\n"
err_proto_structmax: .asciz "Semantic error: struct implements too many protocols\n"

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
bi_mem_alloc:       .asciz "mem_alloc"
bi_mem_realloc:     .asciz "mem_realloc"
bi_mem_get_i64:     .asciz "mem_get_i64"
bi_mem_set_i64:     .asciz "mem_set_i64"
bi_mem_get_u8:      .asciz "mem_get_u8"
bi_mem_set_u8:      .asciz "mem_set_u8"
bi_mem_get_str:     .asciz "mem_get_str"
bi_mem_set_str:     .asciz "mem_set_str"
bi_mem_copy:        .asciz "mem_copy"
bi_buf_set_len:     .asciz "buf_set_len"
bi_buf_slice_to_str:.asciz "buf_slice_to_str"
bi_net_sendto:      .asciz "net_sendto"
bi_net_recvfrom:    .asciz "net_recvfrom"
bi_net_accept_addr: .asciz "net_accept_addr"
bi_str_ptr:         .asciz "str_ptr"
bi_mem_free:        .asciz "mem_free"
bi_atomic_load:     .asciz "atomic_load"
bi_atomic_store:    .asciz "atomic_store"
bi_atomic_add:      .asciz "atomic_add"
bi_atomic_cas:      .asciz "atomic_cas"
bi_futex_wait:      .asciz "futex_wait"
bi_futex_wake:      .asciz "futex_wake"
bi_dhaga_spawn:     .asciz "dhaga_spawn"
bi_thread_join:     .asciz "thread_join"
bi_thread_detach:   .asciz "thread_detach"
bi_thread_tid:      .asciz "thread_tid"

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
ins_pop_arg_pair:      .asciz "    pop rax\n    pop rdx\n"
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
ins_mov_rsi_imm:       .asciz "    mov rsi, "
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
ins_call_bi_mem_alloc:     .asciz "    call __bhai_mem_alloc\n"
ins_call_bi_mem_realloc:   .asciz "    call __bhai_mem_realloc\n"
ins_call_bi_mem_get_i64:   .asciz "    call __bhai_mem_get_i64\n"
ins_call_bi_mem_set_i64:   .asciz "    call __bhai_mem_set_i64\n"
ins_call_bi_mem_get_u8:    .asciz "    call __bhai_mem_get_u8\n"
ins_call_bi_mem_set_u8:    .asciz "    call __bhai_mem_set_u8\n"
ins_call_bi_mem_get_str:   .asciz "    call __bhai_mem_get_str\n"
ins_call_bi_mem_set_str:   .asciz "    call __bhai_mem_set_str\n"
ins_call_bi_mem_copy:      .asciz "    call __bhai_bi_mem_copy\n"
ins_call_bi_buf_set_len:   .asciz "    call __bhai_buf_set_len\n"
ins_call_bi_buf_slice_to_str: .asciz "    call __bhai_buf_slice_to_str\n"
ins_call_bi_net_sendto:    .asciz "    call __bhai_net_sendto\n"
ins_call_bi_net_recvfrom:  .asciz "    call __bhai_net_recvfrom\n"
ins_call_bi_net_accept_addr: .asciz "    call __bhai_net_accept_addr\n"
ins_call_bi_str_ptr:       .asciz "    call __bhai_str_ptr\n"
ins_call_bi_mem_free:      .asciz "    call __bhai_mem_free\n"
ins_call_bi_atomic_load:   .asciz "    call __bhai_atomic_load\n"
ins_call_bi_atomic_store:  .asciz "    call __bhai_atomic_store\n"
ins_call_bi_atomic_add:    .asciz "    call __bhai_atomic_add\n"
ins_call_bi_atomic_cas:    .asciz "    call __bhai_atomic_cas\n"
ins_call_bi_futex_wait:    .asciz "    call __bhai_futex_wait\n"
ins_call_bi_futex_wake:    .asciz "    call __bhai_futex_wake\n"
ins_call_bi_thread_join:   .asciz "    call __bhai_thread_join\n"
ins_call_bi_thread_detach: .asciz "    call __bhai_thread_detach\n"
ins_call_bi_thread_tid:    .asciz "    call __bhai_thread_self_tid\n"
ins_ds_mov_rsi_rax:        .asciz "    mov rsi, rax\n"
ins_ds_lea_rdi_1:          .asciz "    lea rdi, ["
ins_ds_lea_rdi_2:          .asciz " + rip]\n    call __bhai_thread_spawn\n"
ins_glob_load_1:           .asciz "    mov rax, qword ptr [__g_"
ins_glob_load_2:           .asciz " + rip]\n    mov rdx, qword ptr [__g_"
ins_glob_load_3:           .asciz " + 8 + rip]\n"
ins_glob_store_1:          .asciz "    mov qword ptr [__g_"
ins_glob_store_2:          .asciz " + rip], rax\n    mov qword ptr [__g_"
ins_glob_store_3:          .asciz " + 8 + rip], rdx\n"
ins_glob_store_rax_1:      .asciz "    mov qword ptr [__g_"
ins_glob_store_rax_2:      .asciz " + rip], rax\n"
ins_lea_rdx_glob:          .asciz "    lea rdx, [__g_"
ins_lea_rdi_glob:          .asciz "    lea rdi, [__g_"
ins_lea_rsi_glob:          .asciz "    lea rsi, [__g_"
ins_lea_r10_glob:          .asciz "    lea r10, [__g_"
ins_lea_r11_glob:          .asciz "    lea r11, [__g_"
ins_glob_plus:             .asciz " + "
ins_glob_rip_nl:           .asciz " + rip]\n"
ins_call_promote:          .asciz "    call __bhai_promote\n"
ins_pop_pair:              .asciz "    pop rdx\n    pop rax\n"
ins_init_arena_64k:        .asciz "    mov rdi, 1\n    mov rsi, 65536\n    call __bhai_arena_new\n"
ins_mov_rax_ref:           .asciz "    mov rax, 11\n"
ins_mov_rax_imm:           .asciz "    mov rax, "
ins_call_pfx:              .asciz "    call "
ins_ext_ld_tag_1:          .asciz "    mov rax, qword ptr [rsp + "
ins_ext_ld_tag_2:          .asciz "]\n    mov r10, qword ptr [rsp + "
ins_ext_ld_tag_3:          .asciz "]\n"
ins_ext_f_chk:             .asciz "    cmp rax, 9\n    je .L"
ins_ext_f_cvt_1:           .asciz "    cvtsi2sd xmm"
ins_ext_f_cvt_2:           .asciz ", r10\n    jmp .L"
ins_ext_f_movq_1:          .asciz "    movq xmm"
ins_ext_f_movq_2:          .asciz ", r10\n"
ins_ext_gp_chk_1:          .asciz "    cmp rax, 3\n    je .L"
ins_ext_gp_chk_2:          .asciz "    cmp rax, 7\n    je .L"
ins_ext_gp_s_body:         .asciz "    add r10, 8\n    jmp .L"
ins_ext_gp_b_body:         .asciz "    mov r10, qword ptr [r10 + 16]\n"
ins_ext_mov_gp_1:          .asciz "    mov "
ins_ext_mov_gp_2:          .asciz ", r10\n"
ins_ext_xor_eax:           .asciz "    xor eax, eax\n"
ins_ext_mov_eax:           .asciz "    mov eax, "
ins_ext_ret_void:          .asciz "    xor rax, rax\n    xor rdx, rdx\n"
ins_ext_ret_i8:            .asciz "    movsx rdx, al\n    mov rax, 4\n"
ins_ext_ret_i16:           .asciz "    movsx rdx, ax\n    mov rax, 5\n"
ins_ext_ret_i32:           .asciz "    movsxd rdx, eax\n    mov rax, 6\n"
ins_ext_ret_i64:           .asciz "    mov rdx, rax\n    mov rax, 1\n"
ins_ext_ret_bool:          .asciz "    test eax, eax\n    setne dl\n    movzx rdx, dl\n    mov rax, 2\n"
ins_ext_ret_f64:           .asciz "    movq rdx, xmm0\n    mov rax, 9\n"
ins_ext_ret_str:           .asciz "    mov rdi, rax\n    call __bhai_cstr_to_shabd\n"
ext_gp_rdi:                .asciz "rdi"
ext_gp_rsi:                .asciz "rsi"
ext_gp_rdx:                .asciz "rdx"
ext_gp_rcx:                .asciz "rcx"
ext_gp_r8:                 .asciz "r8"
ext_gp_r9:                 .asciz "r9"
.align 8
ext_gp_regs:
    .quad ext_gp_rdi, ext_gp_rsi, ext_gp_rdx, ext_gp_rcx, ext_gp_r8, ext_gp_r9
ins_store_rdx_neg:         .asciz "    mov qword ptr [rbp - "
ins_store_rdx_tail:        .asciz "], rdx\n"
ins_lea_rdx_neg:           .asciz "    lea rdx, [rbp - "
ins_lea_rdi_neg:           .asciz "    lea rdi, [rbp - "
ins_lea_rax_rip:           .asciz "    lea rax, [rip + "
ins_mov_rax_rdi_ptr:       .asciz "    mov rax, qword ptr [rdi]\n"
ins_lea_r10_rdi_8:         .asciz "    lea r10, [rdi + 8]\n"
ins_call_rax_off_pfx:      .asciz "    call qword ptr [rax + "
ins_call_proto_nil:        .asciz "    call __bhai_proto_nil\n"
ins_lea_rsi_neg:           .asciz "    lea rsi, [rbp - "
ins_lea_r10_neg:           .asciz "    lea r10, [rbp - "
ins_lea_r11_neg:           .asciz "    lea r11, [rbp - "
ins_lea_rdx_pos:           .asciz "    lea rdx, [rbp + "
ins_lea_rdi_pos:           .asciz "    lea rdi, [rbp + "
ins_lea_rsi_pos:           .asciz "    lea rsi, [rbp + "
ins_mov_rdi_neg:           .asciz "    mov rdi, qword ptr [rbp - "
ins_mov_rsi_neg:           .asciz "    mov rsi, qword ptr [rbp - "
ins_mov_rdx_neg:           .asciz "    mov rdx, qword ptr [rbp - "
ins_mov_rdi_pos:           .asciz "    mov rdi, qword ptr [rbp + "
ins_mov_rsi_pos:           .asciz "    mov rsi, qword ptr [rbp + "
ins_mov_rax_pos:           .asciz "    mov rax, qword ptr [rbp + "
ins_mov_rdx_pos:           .asciz "    mov rdx, qword ptr [rbp + "
ins_st_pos_rax_1:          .asciz "    mov qword ptr [rbp + "
ins_st_pos_rax_2:          .asciz "], rax\n    mov qword ptr [rbp + "
ins_st_pos_rax_3:          .asciz " + 8], rdx\n"
ins_mov_r10_neg:           .asciz "    mov r10, qword ptr [rbp - "
ins_mov_r11_neg:           .asciz "    mov r11, qword ptr [rbp - "
ins_store_r11_neg:         .asciz "    mov qword ptr [rbp - "
ins_store_r11_tail:        .asciz "], r11\n"
ins_store_r10_neg:         .asciz "    mov qword ptr [rbp - "
ins_store_r10_tail:        .asciz "], r10\n"
ins_add_rdx_imm:           .asciz "    add rdx, "
ins_add_rdi_imm:           .asciz "    add rdi, "
ins_add_rsi_imm:           .asciz "    add rsi, "
ins_bm_lbl_pfx:            .asciz "__bm_"
ins_bfn_lbl_pfx:           .asciz "__bfn_"
cg_underscore:             .asciz "_"
ins_mov_rsi_rdx:           .asciz "    mov rsi, rdx\n"
ins_mov_rsi_r15:           .asciz "    mov rsi, r15\n"
ins_mov_r15_rdx:           .asciz "    mov r15, rdx\n"
ins_mov_rdx_r14:           .asciz "    mov rdx, r14\n"
ins_mov_rdx_imm:           .asciz "    mov rdx, "
ins_store_rax_neg:         .asciz "    mov qword ptr [rbp - "
ins_store_rax_tail:        .asciz "], rax\n"
ins_store_rax_rdi:         .asciz "    mov qword ptr [rdi], rax\n"
ins_call_proto_copy:       .asciz "    call __bhai_proto_copy\n"
ins_call_proto_promote:    .asciz "    call __bhai_proto_promote\n"
ins_mov_rsi_r14:           .asciz "    mov rsi, r14\n"
ins_mov_rdi_rdx:           .asciz "    mov rdi, rdx\n"
ins_mov_rdx_rax:           .asciz "    mov rdx, rax\n"
ins_call_mem_copy:         .asciz "    call __bhai_mem_copy\n"
ins_call_mem_zero:         .asciz "    call __bhai_mem_zero\n"
ins_call_cast_sach:        .asciz "    call __bhai_cast_sach\n"
ins_call_cast_shabd:       .asciz "    call __bhai_cast_shabd\n"
ins_fld_i8:                .asciz "    movsx rdx, byte ptr [rbp - "
ins_fld_u8:                .asciz "    movzx rdx, byte ptr [rbp - "
ins_fld_i16:               .asciz "    movsx rdx, word ptr [rbp - "
ins_fld_i32:               .asciz "    movsxd rdx, dword ptr [rbp - "
ins_fld_64:                .asciz "    mov rdx, qword ptr [rbp - "
ins_fst_8:                 .asciz "    mov byte ptr [rbp - "
ins_fst_16:                .asciz "    mov word ptr [rbp - "
ins_fst_32:                .asciz "    mov dword ptr [rbp - "
ins_fst_64:                .asciz "    mov qword ptr [rbp - "
ins_fst_8_tail:            .asciz "], dl\n"
ins_fst_16_tail:           .asciz "], dx\n"
ins_fst_32_tail:           .asciz "], edx\n"
ins_fst_64_tail:           .asciz "], rdx\n"
ins_fld_ptr_i8:            .asciz "    movsx rdx, byte ptr [rdx + "
ins_fld_ptr_u8:            .asciz "    movzx rdx, byte ptr [rdx + "
ins_fld_ptr_i16:           .asciz "    movsx rdx, word ptr [rdx + "
ins_fld_ptr_i32:           .asciz "    movsxd rdx, dword ptr [rdx + "
ins_fld_ptr_64:            .asciz "    mov rdx, qword ptr [rdx + "
ins_fst_ptr_8:             .asciz "    mov byte ptr [rdi + "
ins_fst_ptr_16:            .asciz "    mov word ptr [rdi + "
ins_fst_ptr_32:            .asciz "    mov dword ptr [rdi + "
ins_fst_ptr_64:            .asciz "    mov qword ptr [rdi + "
ins_ptr_close_dl:          .asciz "], dl\n"
ins_ptr_close_dx:          .asciz "], dx\n"
ins_ptr_close_edx:         .asciz "], edx\n"
ins_ptr_close_rdx:         .asciz "], rdx\n"
ins_brk_nl:                .asciz "]\n"
ins_prom_label_pfx:        .asciz "__bhai_struct_promote_"
ins_call_prom_pfx:         .asciz "    call __bhai_struct_promote_"
ins_prom_pro:              .asciz ":\n    push rbx\n    mov rbx, rdi\n"
ins_prom_str:              .asciz "    mov rdi, 3\n    mov rsi, qword ptr [rbx + "
ins_prom_str2:             .asciz "]\n    call __bhai_promote\n    mov qword ptr [rbx + "
ins_prom_str3:             .asciz "], rdx\n"
ins_prom_nested:           .asciz "    lea rdi, [rbx + "
ins_prom_nested2:          .asciz "]\n    call __bhai_struct_promote_"
ins_prom_epi:              .asciz "    pop rbx\n    ret\n\n"
ins_proto_tbl_pfx:         .asciz "__bhai_proto_tbl_"
ins_proto_tbl_align:       .asciz ".section .rodata\n.align 8\n"
ins_proto_tbl_type:        .asciz "    .quad "
ins_proto_nl:              .asciz "\n"
ins_proto_text:            .asciz ".section .text\n"
ins_proto_call_slots:      .asciz "    call __bhai_proto_call\n"
ins_proto_box:             .asciz "    call __bhai_proto_box\n"
ins_colon_nl2:             .asciz ":\n"

.section .text

peek_tok:
    mov rax, qword ptr [cur_tok_idx]
    imul rax, TOKEN_SIZE
    mov r9, qword ptr [tokens_base]
    add r9, rax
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
    mov rcx, qword ptr [tokens_base]
    mov rax, qword ptr [rcx + rax]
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

# emit_load_global(rdi: global_id)
emit_load_global:
    push rbx
    mov rbx, rdi
    lea rdi, [ins_glob_load_1]
    call emit_cstr
    mov rdi, rbx
    call emit_int
    lea rdi, [ins_glob_load_2]
    call emit_cstr
    mov rdi, rbx
    call emit_int
    lea rdi, [ins_glob_load_3]
    call emit_cstr
    pop rbx
    ret

# emit_store_global(rdi: global_id)
emit_store_global:
    push rbx
    mov rbx, rdi
    lea rdi, [ins_glob_store_1]
    call emit_cstr
    mov rdi, rbx
    call emit_int
    lea rdi, [ins_glob_store_2]
    call emit_cstr
    mov rdi, rbx
    call emit_int
    lea rdi, [ins_glob_store_3]
    call emit_cstr
    pop rbx
    ret

# emit_load_sym(rdi: sym_ptr)
emit_load_sym:
    mov rax, qword ptr [rdi + 112]
    cmp rax, 0
    jl .Lels_local
    mov rdi, rax
    jmp emit_load_global
.Lels_local:
    mov rdi, qword ptr [rdi + 72]
    jmp emit_load_var

# emit_store_sym(rdi: sym_ptr)
emit_store_sym:
    mov rax, qword ptr [rdi + 112]
    cmp rax, 0
    jl .Less_local
    mov rdi, rax
    jmp emit_store_global
.Less_local:
    mov rdi, qword ptr [rdi + 72]
    jmp emit_store_var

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
    cmp rdi, TAG_BOOL
    je .Letc_sach
    cmp rdi, TAG_STR
    je .Letc_shabd
    lea rdi, [ins_call_cast_i64]
    call emit_cstr
    ret
.Letc_sach:
    lea rdi, [ins_call_cast_sach]
    call emit_cstr
    ret
.Letc_shabd:
    lea rdi, [ins_call_cast_shabd]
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

# require_scalar() - error if the last expression is a struct/protocol value.
require_scalar:
    cmp qword ptr [expr_type], TYPE_STRUCT_BASE
    jl .Lrs_ok
    lea rdi, [err_struct_context]
    call parse_error
.Lrs_ok:
    ret

# emit_addr_stack(rdi: regid, rsi: distance) -> lea reg, [rbp - distance]
# regid: 0=rdx, 1=rdi, 2=rsi, 3=r10, 4=r11
emit_addr_stack:
    push rbx
    mov rbx, rdi
    mov rcx, rsi
    cmp rbx, 1
    je .Leas_rdi
    cmp rbx, 2
    je .Leas_rsi
    cmp rbx, 3
    je .Leas_r10
    cmp rbx, 4
    je .Leas_r11
    lea rdi, [ins_lea_rdx_neg]
    jmp .Leas_emit
.Leas_rdi:
    lea rdi, [ins_lea_rdi_neg]
    jmp .Leas_emit
.Leas_rsi:
    lea rdi, [ins_lea_rsi_neg]
    jmp .Leas_emit
.Leas_r10:
    lea rdi, [ins_lea_r10_neg]
    jmp .Leas_emit
.Leas_r11:
    lea rdi, [ins_lea_r11_neg]
.Leas_emit:
    push rcx
    call emit_cstr
    pop rdi
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    pop rbx
    ret

# emit_addr_global(rdi: regid, rsi: global_id, rdx: field_off) -> lea reg, [__g_<id> (+ field_off) + rip]
emit_addr_global:
    push rbx
    push r12
    push r13
    mov rbx, rdi
    mov r12, rsi
    mov r13, rdx
    cmp rbx, 1
    je .Leag_rdi
    cmp rbx, 2
    je .Leag_rsi
    cmp rbx, 3
    je .Leag_r10
    cmp rbx, 4
    je .Leag_r11
    lea rdi, [ins_lea_rdx_glob]
    jmp .Leag_emit
.Leag_rdi:
    lea rdi, [ins_lea_rdi_glob]
    jmp .Leag_emit
.Leag_rsi:
    lea rdi, [ins_lea_rsi_glob]
    jmp .Leag_emit
.Leag_r10:
    lea rdi, [ins_lea_r10_glob]
    jmp .Leag_emit
.Leag_r11:
    lea rdi, [ins_lea_r11_glob]
.Leag_emit:
    call emit_cstr
    mov rdi, r12
    call emit_int
    test r13, r13
    jz .Leag_tail
    lea rdi, [ins_glob_plus]
    call emit_cstr
    mov rdi, r13
    call emit_int
.Leag_tail:
    lea rdi, [ins_glob_rip_nl]
    call emit_cstr
    pop r13
    pop r12
    pop rbx
    ret

# emit_addr_sym(rdi: regid, rsi: sym_ptr, rdx: field_off)
emit_addr_sym:
    mov rax, qword ptr [rsi + 112]
    cmp rax, 0
    jl .Leas_sym_local
    mov rsi, rax
    jmp emit_addr_global
.Leas_sym_local:
    mov rsi, qword ptr [rsi + 72]
    sub rsi, rdx
    jmp emit_addr_stack

# emit_addr_stack_pos(rdi: regid, rsi: distance) -> lea reg, [rbp + distance]
emit_addr_stack_pos:
    push rbx
    mov rbx, rdi
    mov rcx, rsi
    cmp rbx, 1
    je .Leasp_rdi
    cmp rbx, 2
    je .Leasp_rsi
    lea rdi, [ins_lea_rdx_pos]
    jmp .Leasp_emit
.Leasp_rdi:
    lea rdi, [ins_lea_rdi_pos]
    jmp .Leasp_emit
.Leasp_rsi:
    lea rdi, [ins_lea_rsi_pos]
.Leasp_emit:
    push rcx
    call emit_cstr
    pop rdi
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    pop rbx
    ret

# emit_addr_khud(rdi: regid, rsi: field_off) -> reg = khud pointer + field_off
# regid: 0=rdx, 1=rdi, 2=rsi
emit_addr_khud:
    push rbx
    push r12
    mov rbx, rdi
    mov r12, rsi
    cmp rbx, 1
    je .Leak_rdi
    cmp rbx, 2
    je .Leak_rsi
    lea rdi, [ins_mov_rdx_neg]
    jmp .Leak_load
.Leak_rdi:
    lea rdi, [ins_mov_rdi_neg]
    jmp .Leak_load
.Leak_rsi:
    lea rdi, [ins_mov_rsi_neg]
.Leak_load:
    call emit_cstr
    mov rdi, qword ptr [khud_off]
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    test r12, r12
    jz .Leak_done
    cmp rbx, 1
    je .Leak_add_rdi
    cmp rbx, 2
    je .Leak_add_rsi
    lea rdi, [ins_add_rdx_imm]
    jmp .Leak_add
.Leak_add_rdi:
    lea rdi, [ins_add_rdi_imm]
    jmp .Leak_add
.Leak_add_rsi:
    lea rdi, [ins_add_rsi_imm]
.Leak_add:
    call emit_cstr
    mov rdi, r12
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
.Leak_done:
    pop r12
    pop rbx
    ret

# emit_field_read(rdi: type_id, rsi: base_kind, rdx: base_off, rcx: field_off)
# base_kind 0 = stack local, 1 = khud pointer.
emit_field_read:
    push rbx
    push r12
    push r13
    push r14
    mov rbx, rdi
    mov r12, rsi
    mov r13, rdx
    mov r14, rcx

    test r12, r12
    jnz .Lefr_khud

    # stack local: displacement = base_off - field_off
    mov rcx, r13
    sub rcx, r14
    cmp rbx, TAG_BOOL
    je .Lefr_s_u8
    cmp rbx, TAG_I8
    je .Lefr_s_i8
    cmp rbx, TAG_I16
    je .Lefr_s_i16
    cmp rbx, TAG_I32
    je .Lefr_s_i32
    lea rdi, [ins_fld_64]
    jmp .Lefr_s_emit
.Lefr_s_u8:
    lea rdi, [ins_fld_u8]
    jmp .Lefr_s_emit
.Lefr_s_i8:
    lea rdi, [ins_fld_i8]
    jmp .Lefr_s_emit
.Lefr_s_i16:
    lea rdi, [ins_fld_i16]
    jmp .Lefr_s_emit
.Lefr_s_i32:
    lea rdi, [ins_fld_i32]
.Lefr_s_emit:
    push rcx
    call emit_cstr
    pop rdi
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    jmp .Lefr_tag

.Lefr_khud:
    mov rdi, 0
    mov rsi, r14
    call emit_addr_khud
    cmp rbx, TAG_BOOL
    je .Lefr_k_u8
    cmp rbx, TAG_I8
    je .Lefr_k_i8
    cmp rbx, TAG_I16
    je .Lefr_k_i16
    cmp rbx, TAG_I32
    je .Lefr_k_i32
    lea rdi, [ins_fld_ptr_64]
    jmp .Lefr_k_emit
.Lefr_k_u8:
    lea rdi, [ins_fld_ptr_u8]
    jmp .Lefr_k_emit
.Lefr_k_i8:
    lea rdi, [ins_fld_ptr_i8]
    jmp .Lefr_k_emit
.Lefr_k_i16:
    lea rdi, [ins_fld_ptr_i16]
    jmp .Lefr_k_emit
.Lefr_k_i32:
    lea rdi, [ins_fld_ptr_i32]
.Lefr_k_emit:
    call emit_cstr
    mov rdi, r14
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr

.Lefr_tag:
    lea rdi, [ins_mov_rax_imm]
    call emit_cstr
    mov rdi, rbx
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# emit_field_read_ref(rdi: type_id, rsi: field_off)
# Base struct address is in rdx. Produces the field value in rax/rdx.
emit_field_read_ref:
    push rbx
    push r12
    mov rbx, rdi
    mov r12, rsi
    mov rdi, rbx
    call type_is_struct
    test rax, rax
    jnz .Lefrr_struct
    cmp rbx, TAG_BOOL
    je .Lefrr_u8
    cmp rbx, TAG_I8
    je .Lefrr_i8
    cmp rbx, TAG_I16
    je .Lefrr_i16
    cmp rbx, TAG_I32
    je .Lefrr_i32
    lea rdi, [ins_fld_ptr_64]
    jmp .Lefrr_emit
.Lefrr_u8:
    lea rdi, [ins_fld_ptr_u8]
    jmp .Lefrr_emit
.Lefrr_i8:
    lea rdi, [ins_fld_ptr_i8]
    jmp .Lefrr_emit
.Lefrr_i16:
    lea rdi, [ins_fld_ptr_i16]
    jmp .Lefrr_emit
.Lefrr_i32:
    lea rdi, [ins_fld_ptr_i32]
.Lefrr_emit:
    call emit_cstr
    mov rdi, r12
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    lea rdi, [ins_mov_rax_imm]
    call emit_cstr
    mov rdi, rbx
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    pop r12
    pop rbx
    ret
.Lefrr_struct:
    test r12, r12
    jz .Lefrr_struct_tag
    lea rdi, [ins_add_rdx_imm]
    call emit_cstr
    mov rdi, r12
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
.Lefrr_struct_tag:
    lea rdi, [ins_mov_rax_ref]
    call emit_cstr
    pop r12
    pop rbx
    ret

# emit_field_store(rdi: type_id, rsi: base_kind, rdx: base_off, rcx: field_off)
# Value is in rax/rdx. It must already be cast to the field type.
emit_field_store:
    push rbx
    push r12
    push r13
    push r14
    mov rbx, rdi
    mov r12, rsi
    mov r13, rdx
    mov r14, rcx

    test r12, r12
    jnz .Lefs_ptr_base

    mov rcx, r13
    sub rcx, r14
    cmp rbx, TAG_BOOL
    je .Lefs_s_8
    cmp rbx, TAG_I8
    je .Lefs_s_8
    cmp rbx, TAG_I16
    je .Lefs_s_16
    cmp rbx, TAG_I32
    je .Lefs_s_32
    lea rdi, [ins_fst_64]
    lea r12, [ins_fst_64_tail]
    jmp .Lefs_s_emit
.Lefs_s_8:
    lea rdi, [ins_fst_8]
    lea r12, [ins_fst_8_tail]
    jmp .Lefs_s_emit
.Lefs_s_16:
    lea rdi, [ins_fst_16]
    lea r12, [ins_fst_16_tail]
    jmp .Lefs_s_emit
.Lefs_s_32:
    lea rdi, [ins_fst_32]
    lea r12, [ins_fst_32_tail]
.Lefs_s_emit:
    push rcx
    call emit_cstr
    pop rdi
    call emit_int
    mov rdi, r12
    call emit_cstr
    jmp .Lefs_done

.Lefs_ptr_base:
    cmp r12, 2
    je .Lefs_global
    # Load the receiver base address; the field offset is added by the
    # store instruction below, so do not add it here.
    mov rdi, 1
    xor rsi, rsi
    call emit_addr_khud
    jmp .Lefs_ptr_store
.Lefs_global:
    mov rdi, 1
    mov rsi, r13
    xor rdx, rdx
    call emit_addr_global
.Lefs_ptr_store:
    cmp rbx, TAG_BOOL
    je .Lefs_k_8
    cmp rbx, TAG_I8
    je .Lefs_k_8
    cmp rbx, TAG_I16
    je .Lefs_k_16
    cmp rbx, TAG_I32
    je .Lefs_k_32
    lea rdi, [ins_fst_ptr_64]
    lea r12, [ins_ptr_close_rdx]
    jmp .Lefs_k_emit
.Lefs_k_8:
    lea rdi, [ins_fst_ptr_8]
    lea r12, [ins_ptr_close_dl]
    jmp .Lefs_k_emit
.Lefs_k_16:
    lea rdi, [ins_fst_ptr_16]
    lea r12, [ins_ptr_close_dx]
    jmp .Lefs_k_emit
.Lefs_k_32:
    lea rdi, [ins_fst_ptr_32]
    lea r12, [ins_ptr_close_edx]
.Lefs_k_emit:
    call emit_cstr
    mov rdi, r14
    call emit_int
    mov rdi, r12
    call emit_cstr

.Lefs_done:
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# emit_struct_value_ref(rdi: base_kind, rsi: base_off, rdx: field_off)
# Produces TAG_REF in rax and the address in rdx.
emit_struct_value_ref:
    push rbx
    mov rbx, rdi
    mov rcx, rsi
    mov r14, rdx
    test rbx, rbx
    jnz .Lesvr_nonstack
    mov rdi, 0
    mov rsi, rcx
    sub rsi, r14
    call emit_addr_stack
    jmp .Lesvr_tag
.Lesvr_nonstack:
    cmp rbx, 2
    je .Lesvr_global
    mov rdi, 0
    mov rsi, r14
    call emit_addr_khud
    jmp .Lesvr_tag
.Lesvr_global:
    mov rdi, 0
    mov rsi, rcx
    mov rdx, r14
    call emit_addr_global
.Lesvr_tag:
    lea rdi, [ins_mov_rax_ref]
    call emit_cstr
    pop rbx
    ret

# emit_copy_value_to_local(rdi: dst_off, rsi: size) - source address is in rdx
emit_copy_value_to_local:
    push rbx
    push r12
    mov rbx, rdi
    mov r12, rsi
    mov rdi, 1
    mov rsi, rbx
    call emit_addr_stack
.Lecv_copy_body:
    lea rdi, [ins_mov_rsi_rdx]
    call emit_cstr
    lea rdi, [ins_mov_rax_imm]
    call emit_cstr
    mov rdi, r12
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_mov_rdx_rax]
    call emit_cstr
    lea rdi, [ins_call_mem_copy]
    call emit_cstr
    pop r12
    pop rbx
    ret

# emit_copy_value_to_global(rdi: global_id, rsi: size) - source address is in rdx
emit_copy_value_to_global:
    push rbx
    push r12
    mov rbx, rdi
    mov r12, rsi
    mov rdi, 1
    mov rsi, rbx
    xor rdx, rdx
    call emit_addr_global
    jmp .Lecv_copy_body

# emit_proto_copy_target(rdi: stack_off, rsi: global_id, rdx: capacity)
emit_proto_copy_target:
    push rbx
    push r12
    mov rbx, rdx
    cmp rsi, 0
    jl .Lepct_local
    mov r12, rsi
    mov rdi, 1
    mov rsi, r12
    xor rdx, rdx
    call emit_addr_global
    jmp .Lepct_call
.Lepct_local:
    mov rsi, rdi
    mov rdi, 1
    call emit_addr_stack
.Lepct_call:
    lea rdi, [ins_mov_rsi_r15]
    call emit_cstr
    lea rdi, [ins_mov_rdx_imm]
    call emit_cstr
    mov rdi, rbx
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_call_proto_copy]
    call emit_cstr
    pop r12
    pop rbx
    ret

# emit_proto_box_target(rdi: stack_off, rsi: global_id, rdx: proto_type, rcx: struct_type)
emit_proto_box_target:
    push rbx
    push r12
    push r13
    push r14
    mov rbx, rdi
    mov r12, rsi
    mov r13, rdx
    mov r14, rcx

    mov rdi, r13
    call type_size
    mov qword ptr [tmp_proto_off], rax

    lea rdi, [ins_lea_rax_rip]
    call emit_cstr
    mov rdi, r13
    call protocol_ptr_for_id
    mov rdi, rax
    mov rsi, r14
    call emit_proto_table_label
    lea rdi, [ins_brk_nl]
    call emit_cstr

    cmp r12, 0
    jl .Lepbt_local_hdr
    lea rdi, [ins_glob_store_rax_1]
    call emit_cstr
    mov rdi, r12
    call emit_int
    lea rdi, [ins_glob_store_rax_2]
    call emit_cstr
    jmp .Lepbt_copy
.Lepbt_local_hdr:
    lea rdi, [ins_store_rax_neg]
    call emit_cstr
    mov rdi, rbx
    call emit_int
    lea rdi, [ins_store_rax_tail]
    call emit_cstr

.Lepbt_copy:
    mov rdi, r14
    call struct_ptr_for_id
    mov rax, qword ptr [rax + 80]
    mov qword ptr [tmp_recv_off], rax

    cmp r12, 0
    jl .Lepbt_local_copy
    mov rdi, 1
    mov rsi, r12
    mov rdx, 8
    call emit_addr_global
    jmp .Lepbt_do_copy
.Lepbt_local_copy:
    mov rdi, 1
    mov rsi, rbx
    sub rsi, 8
    call emit_addr_stack
.Lepbt_do_copy:
    lea rdi, [ins_mov_rsi_r15]
    call emit_cstr
    lea rdi, [ins_mov_rdx_imm]
    call emit_cstr
    mov rdi, qword ptr [tmp_recv_off]
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_call_mem_copy]
    call emit_cstr

    cmp r12, 0
    jl .Lepbt_local_zero
    mov rdi, 1
    mov rsi, r12
    mov rdx, 8
    add rdx, qword ptr [tmp_recv_off]
    call emit_addr_global
    jmp .Lepbt_do_zero
.Lepbt_local_zero:
    mov rdi, 1
    mov rsi, rbx
    sub rsi, 8
    sub rsi, qword ptr [tmp_recv_off]
    call emit_addr_stack
.Lepbt_do_zero:
    lea rdi, [ins_mov_rsi_imm]
    call emit_cstr
    mov rdi, qword ptr [tmp_proto_off]
    sub rdi, 8
    sub rdi, qword ptr [tmp_recv_off]
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_call_mem_zero]
    call emit_cstr

    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# emit_fn_label(rdi: fn_ptr) - emits the assembly label without a trailing colon.
emit_fn_label:
    push rbx
    push r12
    mov rbx, rdi
    cmp qword ptr [rbx + 224], 0
    je .Lefl_no_mod
    mov rdi, qword ptr [rbx + 224]
    call emit_module_prefix
.Lefl_no_mod:
    cmp qword ptr [rbx + 216], 0
    je .Lefl_plain
    lea rdi, [ins_bm_lbl_pfx]
    call emit_cstr
    mov rdi, qword ptr [rbx + 216]
    call struct_ptr_for_id
    mov rdi, rax
    mov rsi, qword ptr [rax + 64]
    call emit_to_cur_bytes
    lea rdi, [cg_underscore]
    call emit_cstr
    mov rdi, rbx
    mov rsi, qword ptr [rbx + 64]
    call emit_to_cur_bytes
    jmp .Lefl_done
.Lefl_plain:
    cmp qword ptr [rbx + 224], 0
    jne .Lefl_plain_name_only
    lea rdi, [ins_bfn_lbl_pfx]
    call emit_cstr
.Lefl_plain_name_only:
    mov rdi, rbx
    mov rsi, qword ptr [rbx + 64]
    call emit_to_cur_bytes
.Lefl_done:
    pop r12
    pop rbx
    ret

# parse_type() -> rax: compile-time type id (consumes the type token)
parse_type:
    push rbx
    call peek_tok
    cmp rax, TOK_I8
    je .Lpt_i8
    cmp rax, TOK_I16
    je .Lpt_i16
    cmp rax, TOK_I32
    je .Lpt_i32
    cmp rax, TOK_I64
    je .Lpt_i64
    cmp rax, TOK_F64
    je .Lpt_f64
    cmp rax, TOK_F32
    je .Lpt_f32
    cmp rax, TOK_SACH
    je .Lpt_sach
    cmp rax, TOK_SHABD
    je .Lpt_shabd
    cmp rax, TOK_IDENT
    je .Lpt_ident
    lea rdi, [err_expect_type]
    call parse_error
.Lpt_i8:
    mov rbx, TAG_I8
    jmp .Lpt_adv
.Lpt_i16:
    mov rbx, TAG_I16
    jmp .Lpt_adv
.Lpt_i32:
    mov rbx, TAG_I32
    jmp .Lpt_adv
.Lpt_i64:
    mov rbx, TAG_I64
    jmp .Lpt_adv
.Lpt_f64:
    mov rbx, TAG_F64
    jmp .Lpt_adv
.Lpt_f32:
    lea rdi, [err_f32_reserved]
    call parse_error
.Lpt_sach:
    mov rbx, TAG_BOOL
    jmp .Lpt_adv
.Lpt_shabd:
    mov rbx, TAG_STR
    jmp .Lpt_adv
.Lpt_ident:
    push rdx
    push rcx
    mov rdi, 1
    call peek_tok_at
    cmp rax, TOK_DOT
    jne .Lpt_local_ident

    pop rcx
    pop rdx
    mov rdi, rdx
    mov rsi, rcx
    call module_lookup
    test rax, rax
    jz .Lpt_unknown
    mov rbx, rax              # module_id
    mov rdi, rbx
    call module_require_imported
    call advance_tok          # consume module name
    call advance_tok          # consume '.'
    call peek_tok
    cmp rax, TOK_IDENT
    jne .Lpt_unknown
    push rdx
    push rcx
    mov rdi, rdx
    mov rsi, rcx
    call module_name_is_private
    pop rcx
    pop rdx
    test rax, rax
    jnz .Lpt_mod_no_member
    mov rdi, rdx
    mov rsi, rcx
    push rdx
    push rcx
    mov rdx, rbx
    call struct_lookup_in_module
    pop rcx
    pop rdx
    test rax, rax
    jz .Lpt_mod_no_member
    mov rdi, rax
    call struct_type_id
    mov rbx, rax
    jmp .Lpt_adv

.Lpt_mod_no_member:
    mov rdi, rbx
    mov rsi, rdx
    mov rdx, rcx
    call module_error_no_member

.Lpt_local_ident:
    mov rdi, qword ptr [rsp + 8]
    mov rsi, qword ptr [rsp]
    call struct_lookup
    test rax, rax
    jnz .Lpt_local_struct
    pop rcx
    pop rdx
    mov rdi, rdx
    mov rsi, rcx
    call protocol_lookup
    test rax, rax
    jz .Lpt_unknown
    mov rdi, rax
    cmp qword ptr [suppress_proto_use], 0
    jne .Lpt_proto_nouse
    push rdi
    call protocol_use
    pop rdi
.Lpt_proto_nouse:
    call protocol_type_id
    mov rbx, rax
    jmp .Lpt_adv
.Lpt_local_struct:
    add rsp, 16
.Lpt_ident_struct:
    mov rdi, rax
    call struct_type_id
    mov rbx, rax
    jmp .Lpt_adv
.Lpt_adv:
    call advance_tok
    mov rax, rbx
    pop rbx
    ret
.Lpt_unknown:
    lea rdi, [err_unknown_type]
    call parse_error

# emit_struct_promote_helper(rdi: struct_ptr)
emit_struct_promote_helper:
    push rbx
    push r12
    push r13
    push r14
    push r15
    
    # Save current emit state
    push qword ptr [emit_buf_ptr]
    push qword ptr [emit_len_ptr]

    mov rbx, rdi

    # Switch to helper buffer
    lea rax, [helper_fns_buf]
    mov qword ptr [emit_buf_ptr], rax
    lea rax, [helper_fns_len]
    mov qword ptr [emit_len_ptr], rax
    mov qword ptr [emit_max_size], OUT_BUF_SIZE

    lea rdi, [ins_prom_label_pfx]
    call emit_cstr
    mov rdi, rbx
    call struct_type_id
    mov r14, rax
    mov rdi, rax
    call emit_int
    lea rdi, [ins_prom_pro]
    call emit_cstr

    xor r12, r12
    mov r13, qword ptr [rbx + 72]
.Lesp_loop:
    cmp r12, r13
    jge .Lesp_done
    mov rdi, rbx
    mov rsi, r12
    call struct_field_ptr
    mov r15, rax
    mov rdi, qword ptr [r15 + 80]
    cmp rdi, TAG_STR
    je .Lesp_str
    cmp rdi, TYPE_STRUCT_BASE
    jl .Lesp_next
    # nested struct field
    lea rdi, [ins_prom_nested]
    call emit_cstr
    mov rdi, qword ptr [r15 + 72]
    call emit_int
    lea rdi, [ins_prom_nested2]
    call emit_cstr
    mov rdi, qword ptr [r15 + 80]
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    jmp .Lesp_next
.Lesp_str:
    lea rdi, [ins_prom_str]
    call emit_cstr
    mov rdi, qword ptr [r15 + 72]
    call emit_int
    lea rdi, [ins_prom_str2]
    call emit_cstr
    mov rdi, qword ptr [r15 + 72]
    call emit_int
    lea rdi, [ins_prom_str3]
    call emit_cstr
.Lesp_next:
    inc r12
    jmp .Lesp_loop
.Lesp_done:
    lea rdi, [ins_prom_epi]
    call emit_cstr

    # Restore emit state
    pop rax
    mov qword ptr [emit_len_ptr], rax
    pop rax
    mov qword ptr [emit_buf_ptr], rax

    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# parse_protocol_decl() -> parses
#   'niyam bhai Name { kaam bhai m(params): type; ... }'
parse_protocol_decl:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40

    call advance_tok          # consume 'niyam bhai'
    call peek_tok
    cmp rax, TOK_IDENT
    jne .Lppd_name_err
    mov r12, rdx              # name ptr
    mov r13, rcx              # name len

    # Name must be unique across structs, protocols, functions and values.
    mov rdi, r12
    mov rsi, r13
    call struct_lookup
    test rax, rax
    jnz .Lppd_collide
    mov rdi, r12
    mov rsi, r13
    call protocol_lookup
    test rax, rax
    jnz .Lppd_dup
    mov rdi, r12
    mov rsi, r13
    call fn_lookup
    test rax, rax
    jnz .Lppd_collide
    mov rdi, r12
    mov rsi, r13
    call module_alias_conflict
    test rax, rax
    jnz .Lppd_mod_collide

    mov rdi, r12
    mov rsi, r13
    call protocol_add
    mov rbx, rax              # protocol ptr
    mov qword ptr [rsp], rbx
    mov rdi, rax
    call protocol_type_id
    mov qword ptr [rsp + 8], rax   # protocol type id

    call advance_tok          # consume name
    mov rdi, TOK_LBRACE
    lea rsi, [err_expect_lbrace]
    call expect_tok

    xor r14, r14              # method index

.Lppd_method_loop:
    call peek_tok
    cmp rax, TOK_RBRACE
    je .Lppd_methods_done
    cmp rax, TOK_EOF
    je .Lppd_methods_done

    mov rdi, rbx
    mov rsi, r14
    call protocol_method_entry
    mov r15, rax              # method entry ptr

    mov rdi, TOK_KAAM_BHAI
    lea rsi, [err_expect_ident]
    call expect_tok
    call peek_tok
    cmp rax, TOK_IDENT
    jne .Lppd_name_err
    mov qword ptr [rsp + 16], rdx    # method name ptr
    mov qword ptr [rsp + 24], rcx    # method name len

    # Reject a duplicate method name in this protocol.
    mov rdi, rbx
    mov rsi, rdx
    mov rdx, rcx
    call protocol_method_lookup
    test rax, rax
    jnz .Lppd_method_dup

    # Copy the name bytes inline into the method entry.
    mov rdi, r15
    mov rsi, qword ptr [rsp + 16]
    mov rdx, qword ptr [rsp + 24]
    call memcpy_bytes
    mov rcx, qword ptr [rsp + 24]
    mov byte ptr [r15 + rcx], 0
    mov qword ptr [r15 + 64], rcx
    mov rax, r14
    inc rax
    mov qword ptr [rbx + 72], rax    # visible to duplicate lookup
    call advance_tok          # consume method name

    mov rdi, TOK_LPAREN
    lea rsi, [err_expect_lparen]
    call expect_tok
    mov qword ptr [suppress_proto_use], 1
    call parse_arg_types
    mov qword ptr [r15 + 72], rax   # param_count
    # Copy the parsed parameter types into the protocol method entry.
    xor rcx, rcx
.Lppd_copy_ptypes:
    cmp rcx, rax
    jge .Lppd_copy_ptypes_done
    mov rdx, qword ptr [fn_param_types_buf + rcx * 8]
    mov qword ptr [r15 + 88 + rcx * 8], rdx
    inc rcx
    jmp .Lppd_copy_ptypes
.Lppd_copy_ptypes_done:
    mov rdi, TOK_RPAREN
    lea rsi, [err_expect_rparen]
    call expect_tok

    mov qword ptr [r15 + 80], 0     # ret_type = dynamic
    call peek_tok
    cmp rax, TOK_COLON
    jne .Lppd_sig_no_ret
    call advance_tok
    call parse_type
    mov qword ptr [r15 + 80], rax
.Lppd_sig_no_ret:
    mov qword ptr [suppress_proto_use], 0

    # Reject protocol types in the signature (v1).
    mov rdi, qword ptr [r15 + 80]
    call type_is_protocol
    test rax, rax
    jnz .Lppd_sig_proto
    xor rcx, rcx
.Lppd_sig_param_chk:
    cmp rcx, qword ptr [r15 + 72]
    jge .Lppd_sig_ok
    mov rdi, qword ptr [fn_param_types_buf + rcx * 8]
    call type_is_protocol
    test rax, rax
    jnz .Lppd_sig_proto
    inc rcx
    jmp .Lppd_sig_param_chk
.Lppd_sig_ok:

    mov rdi, TOK_SEMICOLON
    lea rsi, [err_expect_semi]
    call expect_tok

    inc r14
    cmp r14, MAX_PROTO_METHODS
    jg .Lppd_too_many
    jmp .Lppd_method_loop

.Lppd_methods_done:
    call advance_tok          # consume '}'
    mov rdi, rbx
    mov qword ptr [rdi + 72], r14
    test r14, r14
    jz .Lppd_empty

    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.Lppd_name_err:
    lea rdi, [err_expect_ident]
    call parse_error
.Lppd_dup:
    lea rdi, [err_proto_dup]
    call parse_error
.Lppd_collide:
    lea rdi, [err_struct_collide]
    call parse_error
.Lppd_mod_collide:
    lea rdi, [err_module_collide]
    call parse_error
.Lppd_method_dup:
    lea rdi, [err_proto_methoddup]
    call parse_error
.Lppd_too_many:
    lea rdi, [err_proto_methodmax]
    call parse_error
.Lppd_empty:
    lea rdi, [err_proto_nomethods]
    call parse_error
.Lppd_sig_proto:
    lea rdi, [err_proto_sigtype]
    call parse_error

# emit_proto_table_label(rdi: protocol_ptr, rsi: struct_type_id)
# Emits the dispatch table label text (no trailing colon).
emit_proto_table_label:
    push rbx
    push r12
    mov rbx, rdi
    mov r12, rsi
    lea rdi, [ins_proto_tbl_pfx]
    call emit_cstr
    lea rax, [protocol_buf]
    mov rcx, rbx
    sub rcx, rax
    mov rax, rcx
    xor rdx, rdx
    mov rcx, PROTO_ENTRY_SIZE
    div rcx
    mov rdi, rax
    call emit_int
    lea rdi, [cg_underscore]
    call emit_cstr
    mov rdi, rbx
    mov rsi, r12
    call protocol_impl_index
    mov rdi, rax
    call emit_int
    pop r12
    pop rbx
    ret

# emit_dispatch_table(rdi: protocol_ptr, rsi: implementor_type_id)
# Emits into helper_fns_buf:
#   __bhai_proto_tbl_<protoId>_<implIndex>:
#       .quad <struct_type_id>, <payload_size>, <promote_fn>, <method fn labels...>
emit_dispatch_table:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 24

    mov r12, rdi              # protocol ptr
    mov r13, rsi              # impl type id
    mov rdi, r12
    mov rsi, r13
    call protocol_impl_index
    mov qword ptr [rsp], rax  # impl index
    mov qword ptr [rsp + 8], r13

    # Switch emit target to helper_fns_buf.
    push qword ptr [emit_buf_ptr]
    push qword ptr [emit_len_ptr]
    lea rax, [helper_fns_buf]
    mov qword ptr [emit_buf_ptr], rax
    lea rax, [helper_fns_len]
    mov qword ptr [emit_len_ptr], rax

    lea rdi, [ins_proto_tbl_align]
    call emit_cstr
    lea rdi, [ins_proto_tbl_pfx]
    call emit_cstr
    # protocol index = (r12 - protocol_buf) / PROTO_ENTRY_SIZE
    lea rax, [protocol_buf]
    mov rcx, r12
    sub rcx, rax
    mov rax, rcx
    xor rdx, rdx
    mov rcx, PROTO_ENTRY_SIZE
    div rcx
    mov rdi, rax
    call emit_int
    lea rdi, [cg_underscore]
    call emit_cstr
    mov rdi, qword ptr [rsp + 16]
    call emit_int
    lea rdi, [ins_colon_nl2]
    call emit_cstr

    # .quad struct_type_id
    lea rdi, [ins_proto_tbl_type]
    call emit_cstr
    mov rdi, r13
    call emit_int
    lea rdi, [ins_proto_nl]
    call emit_cstr
    # .quad payload_size
    lea rdi, [ins_proto_tbl_type]
    call emit_cstr
    mov rdi, r13
    call struct_ptr_for_id
    mov rdi, qword ptr [rax + 80]
    call emit_int
    lea rdi, [ins_proto_nl]
    call emit_cstr
    # .quad promote_fn
    lea rdi, [ins_proto_tbl_type]
    call emit_cstr
    lea rdi, [ins_prom_label_pfx]
    call emit_cstr
    mov rdi, r13
    call emit_int
    lea rdi, [ins_proto_nl]
    call emit_cstr

    # .quad method fn label per slot
    xor r14, r14
.Lpdt_method_loop:
    cmp r14, qword ptr [r12 + 72]
    jge .Lpdt_done
    mov rdi, r12
    mov rsi, r14
    call protocol_method_entry
    mov rbx, rax
    # method name is inline at [rbx], name len at [rbx + 64]
    mov rdi, r13
    mov rsi, rbx
    mov rdx, qword ptr [rbx + 64]
    call method_lookup
    test rax, rax
    jz .Lpdt_no_fn
    mov r15, rax
    mov qword ptr [rbx + 224], rax    # cache fn ptr for codegen
    lea rdi, [ins_proto_tbl_type]
    call emit_cstr
    mov rdi, r15
    call emit_fn_label
    lea rdi, [ins_proto_nl]
    call emit_cstr
    jmp .Lpdt_next
.Lpdt_no_fn:
    lea rdi, [err_proto_nofn]
    call print_cstr_stderr
    mov rax, SYS_EXIT
    mov rdi, 1
    syscall
.Lpdt_next:
    inc r14
    jmp .Lpdt_method_loop
.Lpdt_done:
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_proto_text]
    call emit_cstr

    # Restore emit state.
    pop rax
    mov qword ptr [emit_len_ptr], rax
    pop rax
    mov qword ptr [emit_buf_ptr], rax

    add rsp, 24
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret


# protocol_use(rdi: protocol_ptr) -> rax: frozen total value size
# Called at the protocol's first use as a type. Validates every implementor,
# computes the maximum payload, freezes the protocol, and emits one dispatch
# table per implementor.
protocol_use:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40

    mov r12, rdi
    cmp qword ptr [r12 + 80], 0
    jne .Lpu_frozen

    mov rax, qword ptr [r12 + 104]
    test rax, rax
    jz .Lpu_noimpl
    mov qword ptr [rsp], rax          # implementor count

    xor r13, r13                      # implementor index
    xor r14, r14                      # max payload
.Lpu_impl_loop:
    cmp r13, qword ptr [rsp]
    jge .Lpu_impls_done
    mov rax, r13
    shl rax, 3
    lea rcx, [r12 + 112]
    mov r15, qword ptr [rcx + rax]    # struct type id
    mov rdi, r15
    call struct_ptr_for_id
    test rax, rax
    jz .Lpu_badimpl
    mov qword ptr [rsp + 8], rax      # struct ptr
    mov rax, qword ptr [rax + 80]
    cmp rax, r14
    jbe .Lpu_size_ok
    mov r14, rax
.Lpu_size_ok:
    xor rbx, rbx                      # method index
.Lpu_m_loop:
    cmp rbx, qword ptr [r12 + 72]
    jge .Lpu_m_done
    mov rdi, r12
    mov rsi, rbx
    call protocol_method_entry
    mov qword ptr [rsp + 16], rax     # proto method entry
    mov rdi, r15                      # struct type id
    mov rsi, rax                      # method name ptr (inline)
    mov rdx, qword ptr [rax + 64]     # method name len
    call method_lookup
    test rax, rax
    jz .Lpu_missing
    mov rcx, qword ptr [rsp + 16]
    mov qword ptr [rcx + 224], rax    # cache implementation fn ptr

    mov rdx, qword ptr [rax + 80]
    cmp rdx, qword ptr [rcx + 80]
    jne .Lpu_sig
    mov rdx, qword ptr [rax + 72]
    cmp rdx, qword ptr [rcx + 72]
    jne .Lpu_sig
    xor rdx, rdx
.Lpu_p_loop:
    cmp rdx, qword ptr [rcx + 72]
    jge .Lpu_m_next
    mov r8, qword ptr [rax + 88 + rdx * 8]
    cmp r8, qword ptr [rcx + 88 + rdx * 8]
    jne .Lpu_sig
    inc rdx
    jmp .Lpu_p_loop
.Lpu_m_next:
    inc rbx
    jmp .Lpu_m_loop
.Lpu_m_done:
    inc r13
    jmp .Lpu_impl_loop

.Lpu_impls_done:
    # Round the payload up to 8, then freeze total = payload + 8.
    mov rdx, r14
    add rdx, 7
    and rdx, -8
    mov rdi, r12
    call protocol_freeze

    xor r13, r13
.Lpu_emit_loop:
    cmp r13, qword ptr [rsp]
    jge .Lpu_frozen
    mov rax, r13
    shl rax, 3
    lea rcx, [r12 + 112]
    mov rsi, qword ptr [rcx + rax]    # struct type id
    mov rdi, r12
    call emit_dispatch_table
    inc r13
    jmp .Lpu_emit_loop

.Lpu_frozen:
    mov rax, qword ptr [r12 + 96]
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lpu_noimpl:
    lea rdi, [err_proto_noimpl]
    call parse_error
.Lpu_badimpl:
    lea rdi, [err_proto_missing]
    call parse_error
.Lpu_missing:
    lea rdi, [err_proto_missing]
    call parse_error
.Lpu_sig:
    lea rdi, [err_proto_sig]
    call parse_error

# parse_struct_decl()
parse_struct_decl:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 160

    call advance_tok          # consume 'dhancha bhai'
    call peek_tok
    cmp rax, TOK_IDENT
    jne .Lpsd_name_err
    mov r12, rdx              # struct name ptr
    mov r13, rcx              # struct name len

    mov rdi, r12
    mov rsi, r13
    call struct_lookup
    test rax, rax
    jnz .Lpsd_dup
    mov rdi, r12
    mov rsi, r13
    call fn_lookup
    test rax, rax
    jnz .Lpsd_collide
    mov rdi, r12
    mov rsi, r13
    call sym_lookup_full
    test rax, rax
    jnz .Lpsd_collide
    mov rdi, r12
    mov rsi, r13
    call module_alias_conflict
    test rax, rax
    jnz .Lpsd_mod_collide

    call advance_tok          # consume struct name

    # Optional 'niyam bhai P1, P2, ...' clause.
    mov qword ptr [rsp + 88], 0      # protocol count
.Lpsd_proto_clause:
    call peek_tok
    cmp rax, TOK_NIYAM_BHAI
    jne .Lpsd_clause_done
    call advance_tok          # consume 'niyam bhai'
.Lpsd_proto_name:
    call peek_tok
    cmp rax, TOK_IDENT
    jne .Lpsd_name_err
    mov rdi, rdx
    mov rsi, rcx
    call protocol_lookup
    test rax, rax
    jz .Lpsd_unknown_proto
    mov rcx, qword ptr [rsp + 88]
    cmp rcx, MAX_PROTO_IMPLS
    jge .Lpsd_too_many_protos
    mov rdx, rcx
    shl rdx, 3
    mov qword ptr [rsp + 96 + rdx], rax
    inc rcx
    mov qword ptr [rsp + 88], rcx
    call advance_tok          # consume protocol name
    call peek_tok
    cmp rax, TOK_COMMA
    jne .Lpsd_clause_done
    call advance_tok
    jmp .Lpsd_proto_name
.Lpsd_clause_done:
    call peek_tok
    cmp rax, TOK_NIYAM_BHAI
    je .Lpsd_proto_clause

    mov rdi, TOK_LBRACE
    lea rsi, [err_expect_lbrace]
    call expect_tok

    xor r14, r14              # field_count
    xor r15, r15              # current size
    mov rbx, 1                # struct alignment

.Lpsd_field_loop:
    call peek_tok
    cmp rax, TOK_RBRACE
    je .Lpsd_fields_done
    cmp rax, TOK_EOF
    je .Lpsd_fields_done
    cmp rax, TOK_IDENT
    jne .Lpsd_name_err
    mov qword ptr [rsp], rdx
    mov qword ptr [rsp + 8], rcx
    call advance_tok

    mov rdi, TOK_COLON
    lea rsi, [err_expect_type]
    call expect_tok

    mov rdi, qword ptr [rsp]
    mov rsi, qword ptr [rsp + 8]
    mov rdx, r14
    call struct_pending_find_field
    test rax, rax
    jnz .Lpsd_dup_field

    mov qword ptr [suppress_proto_use], 1
    call parse_type
    mov qword ptr [suppress_proto_use], 0
    mov qword ptr [rsp + 48], rax
    mov rdi, rax
    call type_is_protocol
    test rax, rax
    jnz .Lpsd_proto_field
    mov rdi, qword ptr [rsp + 48]
    call type_size
    test rax, rax
    jz .Lpsd_bad_field
    mov qword ptr [rsp + 56], rax
    mov rdi, qword ptr [rsp + 48]
    call type_align
    mov qword ptr [rsp + 64], rax

    cmp rax, rbx
    jle .Lpsd_align_ok
    mov rbx, rax
.Lpsd_align_ok:
    # offset = align_up(size, field_align)
    mov rax, r15
    mov rcx, qword ptr [rsp + 64]
    dec rcx
    add rax, rcx
    mov rcx, qword ptr [rsp + 64]
    neg rcx
    and rax, rcx
    mov qword ptr [rsp + 72], rax

    mov rdi, r14
    call struct_new_field_ptr
    mov qword ptr [rsp + 40], rax
    mov rdi, rax
    mov rsi, qword ptr [rsp]
    mov rdx, qword ptr [rsp + 8]
    call memcpy_bytes

    mov rax, qword ptr [rsp + 40]
    mov rcx, qword ptr [rsp + 8]
    mov byte ptr [rax + rcx], 0
    mov qword ptr [rax + 64], rcx
    mov rcx, qword ptr [rsp + 72]
    mov qword ptr [rax + 72], rcx
    mov rcx, qword ptr [rsp + 48]
    mov qword ptr [rax + 80], rcx
    mov rcx, qword ptr [rsp + 56]
    mov qword ptr [rax + 88], rcx

    mov rax, qword ptr [rsp + 72]
    add rax, qword ptr [rsp + 56]
    mov r15, rax
    inc r14
    cmp r14, MAX_FIELDS
    jg .Lpsd_too_many_fields

    mov rdi, TOK_SEMICOLON
    lea rsi, [err_expect_semi]
    call expect_tok
    jmp .Lpsd_field_loop

.Lpsd_fields_done:
    call advance_tok          # consume '}'
    test r14, r14
    jz .Lpsd_empty
    # round total size up to struct alignment
    mov rax, r15
    mov rcx, rbx
    dec rcx
    add rax, rcx
    mov rcx, rbx
    neg rcx
    and rax, rcx
    mov r15, rax
    cmp r15, MAX_STRUCT_SIZE
    ja .Lpsd_too_big

    mov rdi, r12
    mov rsi, r13
    mov rdx, r14
    mov rcx, r15
    mov r8, rbx
    call struct_add
    mov rbx, rax              # struct ptr
    mov rdi, rax
    call emit_struct_promote_helper

    # Register this struct as an implementor of each claimed protocol. Method
    # validation and payload freezing happen at the protocol's first type use.
    xor r14, r14
.Lpsd_proto_register:
    cmp r14, qword ptr [rsp + 88]
    jge .Lpsd_proto_registered
    mov rax, r14
    shl rax, 3
    mov rdi, rbx
    call struct_type_id
    mov rsi, rax
    mov rax, r14
    shl rax, 3
    mov rdi, qword ptr [rsp + 96 + rax]
    call protocol_add_impl
    test rax, rax
    jz .Lpsd_proto_order
    inc r14
    jmp .Lpsd_proto_register
.Lpsd_proto_registered:

    add rsp, 160
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.Lpsd_proto_order:
    lea rdi, [err_proto_order]
    call parse_error
.Lpsd_name_err:
    lea rdi, [err_expect_ident]
    call parse_error
.Lpsd_unknown_proto:
    lea rdi, [err_proto_unknown]
    call parse_error
.Lpsd_too_many_protos:
    lea rdi, [err_proto_structmax]
    call parse_error
.Lpsd_dup:
    lea rdi, [err_struct_dup]
    call parse_error
.Lpsd_collide:
    lea rdi, [err_struct_collide]
    call parse_error
.Lpsd_mod_collide:
    lea rdi, [err_module_collide]
    call parse_error
.Lpsd_dup_field:
    lea rdi, [err_struct_dup_field]
    call parse_error
.Lpsd_bad_field:
    lea rdi, [err_struct_field_ty]
    call parse_error
.Lpsd_proto_field:
    lea rdi, [err_proto_field]
    call parse_error
.Lpsd_too_many_fields:
    lea rdi, [err_struct_fields]
    call parse_error
.Lpsd_too_big:
    lea rdi, [err_struct_too_big]
    call parse_error
.Lpsd_empty:
    lea rdi, [err_struct_empty]
    call parse_error

# emit_struct_param_copy(rdi: local_off, rsi: signed arg_off, rdx: size)
emit_struct_param_copy:
    push rbx
    push r12
    push r13
    mov rbx, rdi
    mov r12, rsi
    neg r12                   # positive distance from rbp
    add r12, 8                # payload field of the pushed pair
    mov r13, rdx
    mov rdi, 1
    mov rsi, rbx
    call emit_addr_stack
    lea rdi, [ins_mov_rsi_pos]
    call emit_cstr
    mov rdi, r12
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    lea rdi, [ins_mov_rax_imm]
    call emit_cstr
    mov rdi, r13
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_mov_rdx_rax]
    call emit_cstr
    lea rdi, [ins_call_mem_copy]
    call emit_cstr
    pop r13
    pop r12
    pop rbx
    ret

# emit_param_normalize(rdi: type_id, rsi: signed arg_off)
emit_param_normalize:
    test rdi, rdi
    jz .Lepn_done
    push rbx
    push r12
    mov rbx, rdi
    mov r12, rsi
    neg r12
    # rax = tag at [rbp + r12]
    lea rdi, [ins_mov_rax_pos]
    call emit_cstr
    mov rdi, r12
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    # rdx = payload at [rbp + r12 + 8]
    lea rdi, [ins_mov_rdx_pos]
    call emit_cstr
    mov rdi, r12
    add rdi, 8
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    # Cast reads rax/rdx and leaves the normalized tag/payload there.
    mov rdi, rbx
    call emit_type_cast
    lea rdi, [ins_st_pos_rax_1]
    call emit_cstr
    mov rdi, r12
    call emit_int
    lea rdi, [ins_st_pos_rax_2]
    call emit_cstr
    mov rdi, r12
    call emit_int
    lea rdi, [ins_st_pos_rax_3]
    call emit_cstr
    pop r12
    pop rbx
.Lepn_done:
    ret

# parse_program() -> parses hi bhai ... bye bhai
# Emits user functions into all_fns_buf and main body into fn_body_buf
parse_program:
    lea rax, [tokens_buf]
    mov qword ptr [tokens_base], rax
    mov qword ptr [cur_tok_idx], 0
    mov qword ptr [label_counter], 0
    mov qword ptr [loop_depth], 0
    mov qword ptr [user_fn_count], 0
    mov qword ptr [all_fns_len], 0
    mov qword ptr [globals_bss_len], 0
    mov qword ptr [next_global_id], 0
    mov qword ptr [global_sym_count], 0
    mov qword ptr [in_function], 0
    call sym_init
    call struct_reset
    call protocol_reset
    mov qword ptr [module_import_count], 0
    mov qword ptr [cur_module_id], 0
    mov qword ptr [used_extern_c], 0

    mov rdi, TOK_HI_BHAI
    lea rsi, [err_expect_hi]
    call expect_tok

    call module_parse_imports
    call module_parse_imported

    # Pass 1: register structs, protocols, and all top-level function signatures
    mov rax, qword ptr [cur_tok_idx]
    push rax
.Lpp_pass1_loop:
    call peek_tok
    cmp rax, TOK_BYE_BHAI
    je .Lpp_pass1_done
    cmp rax, TOK_EOF
    je .Lpp_missing_bye
    cmp rax, TOK_MANGAO_BHAI
    je .Lpp_import_order_err
    cmp rax, TOK_DHANCHA_BHAI
    je .Lpp_p1_struct
    cmp rax, TOK_NIYAM_BHAI
    je .Lpp_p1_proto
    cmp rax, TOK_KAAM_BHAI
    je .Lpp_p1_fn
    cmp rax, TOK_BAHAR_KAAM_BHAI
    je .Lpp_p1_extern_fn
    cmp rax, TOK_LBRACE
    je .Lpp_p1_brace
    call advance_tok
    jmp .Lpp_pass1_loop
.Lpp_p1_struct:
    call parse_struct_decl
    jmp .Lpp_pass1_loop
.Lpp_p1_proto:
    call parse_protocol_decl
    jmp .Lpp_pass1_loop
.Lpp_p1_fn:
    call pre_register_fn_sig
    jmp .Lpp_pass1_loop
.Lpp_p1_extern_fn:
    call parse_extern_fn_decl
    jmp .Lpp_pass1_loop
.Lpp_p1_brace:
    call skip_brace_block
    jmp .Lpp_pass1_loop

.Lpp_pass1_done:
    pop rax
    mov qword ptr [cur_tok_idx], rax

    # Pass 2: emit function bodies and top-level statements
.Lpp_loop:
    call peek_tok
    cmp rax, TOK_BYE_BHAI
    je .Lpp_done
    cmp rax, TOK_EOF
    je .Lpp_missing_bye
    cmp rax, TOK_MANGAO_BHAI
    je .Lpp_import_order_err
    cmp rax, TOK_KAAM_BHAI
    je .Lpp_fn_def
    cmp rax, TOK_BAHAR_KAAM_BHAI
    je .Lpp_skip_extern_decl
    cmp rax, TOK_DHANCHA_BHAI
    je .Lpp_skip_decl
    cmp rax, TOK_NIYAM_BHAI
    je .Lpp_skip_decl
    call parse_stmt
    jmp .Lpp_loop

.Lpp_fn_def:
    call parse_fn_def
    jmp .Lpp_loop

.Lpp_skip_decl:
    call skip_to_and_skip_brace_block
    jmp .Lpp_loop
.Lpp_skip_extern_decl:
    call skip_extern_fn_decl
    jmp .Lpp_loop

.Lpp_missing_bye:
    lea rdi, [err_expect_bye]
    call parse_error
.Lpp_import_order_err:
    lea rdi, [err_import_order]
    call parse_error

.Lpp_done:
    call advance_tok
    ret

# parse_arg_types() -> rax: arg_count, fills fn_param_types_buf and fn_params_buf.
# Parses zero or more comma-separated `name [: type]` parameters. Assumes the
# opening '(' has already been consumed and stops before the closing ')'.
parse_arg_types:
    push rbx
    push r12
    push r13
    push r14
    push r15
    xor r14, r14              # param_count
    call peek_tok
    cmp rax, TOK_RPAREN
    je .Lpat_done
.Lpat_loop:
    cmp r14, MAX_PARAMS
    jge .Lpat_too_many
    call peek_tok
    cmp rax, TOK_IDENT
    jne .Lpat_err_id
    mov r15, r14
    shl r15, 4
    mov qword ptr [fn_params_buf + r15], rdx
    mov qword ptr [fn_params_buf + r15 + 8], rcx
    mov qword ptr [fn_param_types_buf + r14 * 8], 0
    call advance_tok
    call peek_tok
    cmp rax, TOK_COLON
    jne .Lpat_no_type
    call advance_tok
    call parse_type
    mov qword ptr [fn_param_types_buf + r14 * 8], rax
.Lpat_no_type:
    inc r14
    call peek_tok
    cmp rax, TOK_COMMA
    jne .Lpat_done
    call advance_tok
    jmp .Lpat_loop
.Lpat_done:
    mov rax, r14
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lpat_too_many:
    lea rdi, [err_too_many_params]
    call parse_error
.Lpat_err_id:
    lea rdi, [err_expect_ident]
    call parse_error

# skip_brace_block() -> consumes '{ ... }' matching brace depth
skip_brace_block:
    push rbx
    mov rdi, TOK_LBRACE
    lea rsi, [err_expect_lbrace]
    call expect_tok
    mov rbx, 1
.Lsbb_loop:
    call peek_tok
    cmp rax, TOK_EOF
    je .Lsbb_eof
    cmp rax, TOK_LBRACE
    je .Lsbb_open
    cmp rax, TOK_RBRACE
    je .Lsbb_close
    call advance_tok
    jmp .Lsbb_loop
.Lsbb_open:
    inc rbx
    call advance_tok
    jmp .Lsbb_loop
.Lsbb_close:
    call advance_tok
    dec rbx
    jnz .Lsbb_loop
    pop rbx
    ret
.Lsbb_eof:
    lea rdi, [err_expect_rbrace]
    call parse_error

# skip_to_and_skip_brace_block() -> advances until '{' and skips '{ ... }'
skip_to_and_skip_brace_block:
.Lstsb_loop:
    call peek_tok
    cmp rax, TOK_EOF
    je .Lstsb_eof
    cmp rax, TOK_LBRACE
    je .Lstsb_brace
    call advance_tok
    jmp .Lstsb_loop
.Lstsb_brace:
    call skip_brace_block
    ret
.Lstsb_eof:
    lea rdi, [err_expect_lbrace]
    call parse_error

# parse_fn_sig() -> rax: name_ptr, rdx: name_len, rcx: param_count
# Parses 'kaam bhai [Type.]name(p1, p2, ...) [: ret_type]' up to '{'.
parse_fn_sig:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40

    mov qword ptr [tmp_fn_ret_type], 0
    mov qword ptr [tmp_fn_recv_type], 0
    mov qword ptr [in_method], 0

    xor rcx, rcx
.Lpfs_zero_params:
    cmp rcx, MAX_PARAMS
    jge .Lpfs_zero_done
    mov qword ptr [fn_param_types_buf + rcx * 8], 0
    mov qword ptr [fn_param_arg_offs + rcx * 8], 0
    mov qword ptr [fn_param_local_offs + rcx * 8], 0
    inc rcx
    jmp .Lpfs_zero_params
.Lpfs_zero_done:

    call advance_tok          # consume 'kaam bhai'

    call peek_tok
    cmp rax, TOK_IDENT
    jne .Lpfd_err_id
    mov qword ptr [rsp], rdx       # original name ptr
    mov qword ptr [rsp + 8], rcx   # original name len
    call advance_tok

    call peek_tok
    cmp rax, TOK_DOT
    jne .Lpfs_plain

    # Method declaration: kaam bhai Type.method(...)
    call advance_tok          # consume '.'
    mov rdi, qword ptr [rsp]
    mov rsi, qword ptr [rsp + 8]
    call struct_lookup
    test rax, rax
    jz .Lpfd_bad_recv
    mov qword ptr [rsp + 32], rax
    mov rdi, rax
    call struct_type_id
    mov qword ptr [tmp_fn_recv_type], rax
    mov qword ptr [in_method], 1

    call peek_tok
    cmp rax, TOK_IDENT
    jne .Lpfd_err_id
    mov r12, rdx
    mov r13, rcx
    call advance_tok

    mov rdi, qword ptr [rsp + 32]
    mov rsi, r12
    mov rdx, r13
    call struct_find_field
    test rax, rax
    jnz .Lpfd_field_collision
    jmp .Lpfs_after_name

.Lpfs_plain:
    mov r12, qword ptr [rsp]
    mov r13, qword ptr [rsp + 8]
    mov rdi, r12
    mov rsi, r13
    call module_alias_conflict
    test rax, rax
    jnz .Lpfd_mod_collide

.Lpfs_after_name:
    mov rdi, TOK_LPAREN
    lea rsi, [err_expect_lparen]
    call expect_tok

    call parse_arg_types       # rax = param_count
    mov r14, rax

    mov rdi, TOK_RPAREN
    lea rsi, [err_expect_rparen]
    call expect_tok

    call peek_tok
    cmp rax, TOK_COLON
    jne .Lpfs_no_ret
    call advance_tok
    call parse_type
    mov qword ptr [tmp_fn_ret_type], rax
.Lpfs_no_ret:
    mov rax, r12
    mov rdx, r13
    mov rcx, r14
    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# parse_extern_fn_decl() -> Pass 1: parses 'bahar kaam bhai name(p1: t1, ...): ret_type;'
parse_extern_fn_decl:
    push rbx
    push r12
    push r13
    push r14

    mov qword ptr [tmp_fn_ret_type], 0
    mov qword ptr [tmp_fn_recv_type], 0
    mov qword ptr [in_method], 0

    xor rcx, rcx
.Lpefd_zero_params:
    cmp rcx, MAX_PARAMS
    jge .Lpefd_zero_done
    mov qword ptr [fn_param_types_buf + rcx * 8], 0
    inc rcx
    jmp .Lpefd_zero_params
.Lpefd_zero_done:

    call advance_tok          # consume 'bahar kaam bhai'

    call peek_tok
    cmp rax, TOK_IDENT
    jne .Lpefd_err_id
    mov r12, rdx              # sym_name ptr
    mov r13, rcx              # sym_name len
    call advance_tok

    mov rdi, r12
    mov rsi, r13
    call module_alias_conflict
    test rax, rax
    jnz .Lpefd_mod_collide

    mov rdi, TOK_LPAREN
    lea rsi, [err_expect_lparen]
    call expect_tok

    call parse_arg_types      # rax = param_count
    mov r14, rax
    cmp r14, 6
    jg .Lpefd_too_many_args

    mov rdi, TOK_RPAREN
    lea rsi, [err_expect_rparen]
    call expect_tok

    call peek_tok
    cmp rax, TOK_COLON
    jne .Lpefd_no_ret
    call advance_tok
    call parse_type
    mov qword ptr [tmp_fn_ret_type], rax
.Lpefd_no_ret:
    mov rdi, TOK_SEMICOLON
    lea rsi, [err_expect_semi]
    call expect_tok

    mov rdi, r12
    mov rsi, r13
    mov rdx, r14
    mov rcx, qword ptr [tmp_fn_ret_type]
    xor r8, r8
    call fn_add
    mov qword ptr [rax + 232], 2    # body_parsed = 2 (extern C)
    mov qword ptr [used_extern_c], 1

    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lpefd_err_id:
    lea rdi, [err_expect_ident]
    call parse_error
.Lpefd_mod_collide:
    lea rdi, [err_module_collide]
    call parse_error
.Lpefd_too_many_args:
    lea rdi, [err_arg_count]
    call parse_error

# skip_extern_fn_decl() -> Pass 2: skips 'bahar kaam bhai ... ;'
skip_extern_fn_decl:
    call advance_tok          # consume 'bahar kaam bhai'
.Lsefd_loop:
    call peek_tok
    cmp rax, TOK_SEMICOLON
    je .Lsefd_done
    cmp rax, TOK_EOF
    je .Lsefd_eof
    call advance_tok
    jmp .Lsefd_loop
.Lsefd_done:
    call advance_tok
.Lsefd_eof:
    ret

# pre_register_fn_sig() -> Pass 1: registers kaam bhai signature and skips '{ ... }'
pre_register_fn_sig:
    call parse_fn_sig
    mov rdi, rax
    mov rsi, rdx
    mov rdx, rcx
    mov rcx, qword ptr [tmp_fn_ret_type]
    mov r8, qword ptr [tmp_fn_recv_type]
    call fn_add
    mov qword ptr [in_method], 0
    call skip_brace_block
    ret

# parse_fn_def() -> parses 'kaam bhai name(p1, p2, ...) { ... }'
parse_fn_def:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 48

    cmp qword ptr [in_function], 0
    je .Lpfd_ok
    lea rdi, [err_nested_fn]
    call parse_error
.Lpfd_ok:
    mov qword ptr [in_function], 1

    call parse_fn_sig
    mov r12, rax
    mov r13, rdx
    mov r14, rcx

    # Look up the pre-registered entry and verify its body hasn't been parsed yet
    cmp qword ptr [tmp_fn_recv_type], 0
    jne .Lpfd_lookup_method
    mov rdi, r12
    mov rsi, r13
    call fn_lookup
    jmp .Lpfd_lookup_done
.Lpfd_lookup_method:
    mov rdi, qword ptr [tmp_fn_recv_type]
    mov rsi, r12
    mov rdx, r13
    call method_lookup
.Lpfd_lookup_done:
    test rax, rax
    jz .Lfa_dup_err
    cmp qword ptr [rax + 232], 0
    jne .Lfa_dup_err
    mov qword ptr [rax + 232], 1    # body_parsed = 1
    mov qword ptr [cur_fn_ptr], rax

    # Save main's symtab & emit state
    mov rax, qword ptr [sym_count]
    push rax
    mov rax, qword ptr [cur_stack_offset]
    push rax
    mov rax, qword ptr [max_stack_offset]
    push rax
    mov rax, qword ptr [scope_depth]
    push rax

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

    # Establish this function's current-context state.
    mov rax, qword ptr [tmp_fn_ret_type]
    mov qword ptr [cur_fn_ret_type], rax
    mov qword ptr [cur_fn_ret_size], 0
    cmp rax, TYPE_STRUCT_BASE
    jl .Lpfd_ret_size_done
    mov rdi, rax
    call type_size
    mov qword ptr [cur_fn_ret_size], rax
.Lpfd_ret_size_done:
    mov rax, qword ptr [tmp_fn_recv_type]
    mov qword ptr [cur_struct_id], rax

    mov qword ptr [khud_off], 0
    cmp qword ptr [in_method], 0
    je .Lpfd_no_khud
    call sym_alloc_hidden
    mov qword ptr [khud_off], rax
.Lpfd_no_khud:

    mov qword ptr [cur_fn_ret_ptr_off], 0
    mov rax, qword ptr [cur_fn_ret_type]
    cmp rax, TYPE_STRUCT_BASE
    jl .Lpfd_no_ret_slot
    mov rdi, qword ptr [cur_fn_ret_size]
    call sym_alloc_hidden_sized
    mov qword ptr [cur_fn_ret_ptr_off], rax
.Lpfd_no_ret_slot:

    # Add parameters to function's symtab:
    # Last pushed param (idx = r14 - 1) is at [rbp + 16] -> offset = -16
    # Param i is at [rbp + 16 + (r14 - 1 - i) * 16] -> offset = -(16 + (r14 - 1 - i) * 16)
    xor r15, r15
.Lpfd_add_params:
    cmp r15, r14
    jge .Lpfd_body
    mov rax, r14
    dec rax
    sub rax, r15
    shl rax, 4
    add rax, 16
    neg rax
    mov rbx, rax              # arg_off
    mov qword ptr [fn_param_arg_offs + r15 * 8], rbx

    mov rcx, r15
    shl rcx, 4
    mov rdi, qword ptr [fn_params_buf + rcx]
    mov rsi, qword ptr [fn_params_buf + rcx + 8]
    mov rdx, qword ptr [fn_param_types_buf + r15 * 8]
    cmp rdx, TYPE_STRUCT_BASE
    jl .Lpfd_scalar_param
    mov rdi, rdx
    call type_size
    mov rcx, rax
    mov rax, r15
    shl rax, 4
    mov rdi, qword ptr [fn_params_buf + rax]
    mov rsi, qword ptr [fn_params_buf + rax + 8]
    mov rdx, qword ptr [fn_param_types_buf + r15 * 8]
    call sym_add_sized
    mov qword ptr [fn_param_local_offs + r15 * 8], rax
    jmp .Lpfd_param_added
.Lpfd_scalar_param:
    mov rdx, rbx
    mov rcx, qword ptr [fn_param_types_buf + r15 * 8]
    call sym_add_param
    mov qword ptr [fn_param_local_offs + r15 * 8], 0
.Lpfd_param_added:
    inc r15
    jmp .Lpfd_add_params

.Lpfd_body:
    mov qword ptr [cur_fn_param_count], r14
    call parse_block

    # Append function prologue + single_fn_buf + epilogue into all_fns_buf
    lea rax, [all_fns_buf]
    mov qword ptr [emit_buf_ptr], rax
    lea rax, [all_fns_len]
    mov qword ptr [emit_len_ptr], rax

    mov rdi, qword ptr [cur_fn_ptr]
    call emit_fn_label
    lea rdi, [ins_fn_pro_1]
    call emit_cstr
    mov rdi, qword ptr [max_stack_offset]
    add rdi, 15
    and rdi, -16
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr

    # Save the struct/protocol return pointer before any call clobbers r11.
    mov rax, qword ptr [cur_fn_ret_type]
    cmp rax, TYPE_STRUCT_BASE
    jl .Lpfd_pro_no_ret
    lea rdi, [ins_store_r11_neg]
    call emit_cstr
    mov rdi, qword ptr [cur_fn_ret_ptr_off]
    call emit_int
    lea rdi, [ins_store_r11_tail]
    call emit_cstr
.Lpfd_pro_no_ret:
    # Save the method receiver before any call clobbers r10.
    cmp qword ptr [in_method], 0
    je .Lpfd_pro_no_khud
    lea rdi, [ins_store_r10_neg]
    call emit_cstr
    mov rdi, qword ptr [khud_off]
    call emit_int
    lea rdi, [ins_store_r10_tail]
    call emit_cstr
.Lpfd_pro_no_khud:

    # Copy struct parameters and normalize typed scalar parameters.
    xor r15, r15
.Lpfd_pro_params:
    cmp r15, qword ptr [cur_fn_param_count]
    jge .Lpfd_pro_body
    mov rdi, qword ptr [fn_param_types_buf + r15 * 8]
    cmp rdi, TYPE_STRUCT_BASE
    jl .Lpfd_pro_scalar
    call type_size
    mov rdx, rax
    mov rdi, qword ptr [fn_param_local_offs + r15 * 8]
    mov rsi, qword ptr [fn_param_arg_offs + r15 * 8]
    call emit_struct_param_copy
    jmp .Lpfd_pro_next
.Lpfd_pro_scalar:
    test rdi, rdi
    jz .Lpfd_pro_next
    mov rsi, qword ptr [fn_param_arg_offs + r15 * 8]
    call emit_param_normalize
.Lpfd_pro_next:
    inc r15
    jmp .Lpfd_pro_params
.Lpfd_pro_body:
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
    mov qword ptr [in_method], 0
    mov qword ptr [cur_struct_id], 0
    mov qword ptr [cur_fn_ret_type], 0
    mov qword ptr [cur_fn_ret_size], 0
    mov qword ptr [cur_fn_ret_ptr_off], 0
    add rsp, 48
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.Lpfd_bad_recv:
    lea rdi, [err_method_recv]
    call parse_error
.Lpfd_field_collision:
    lea rdi, [err_method_field]
    call parse_error
.Lpfd_mod_collide:
    lea rdi, [err_module_collide]
    call parse_error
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
    cmp rax, TOK_KHUD
    je .Lps_lvalue_stmt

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
    cmp rax, TOK_DOT
    je .Lps_lvalue_stmt

.Lps_expr_stmt:
    call parse_expr
    mov rdi, TOK_SEMICOLON
    lea rsi, [err_expect_semi]
    call expect_tok
    ret

# Parse a statement that begins with a struct lvalue chain (IDENT.x... or khud.x...).
# If the chain ends in '=', store to the field. Otherwise rewind and parse it as
# an expression statement.
.Lps_lvalue_stmt:
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov rax, qword ptr [cur_tok_idx]
    push rax                  # saved token index for rewind

    call peek_tok
    cmp rax, TOK_KHUD
    je .Lpsl_khud
    cmp rax, TOK_IDENT
    jne .Lpsl_rewind
    mov rdi, rdx
    mov rsi, rcx
    call sym_lookup_full
    test rax, rax
    jz .Lpsl_rewind
    mov r12, qword ptr [rax + 72]  # base offset
    mov r13, qword ptr [rax + 80]  # current type
    xor r14, r14                   # base kind = stack
    cmp qword ptr [rax + 112], 0
    jl .Lpsl_base_done
    mov r12, qword ptr [rax + 112] # global_id
    mov r14, 2                     # base kind = global
    jmp .Lpsl_base_done

.Lpsl_khud:
    cmp qword ptr [in_method], 0
    je .Lpsl_khud_err
    mov r12, qword ptr [khud_off]
    mov r13, qword ptr [cur_struct_id]
    mov r14, 1
.Lpsl_base_done:
    call advance_tok
    xor r15, r15                   # accumulated field offset

.Lpsl_scan_loop:
    call peek_tok
    cmp rax, TOK_DOT
    jne .Lpsl_scan_end
    mov rdi, 1
    call peek_tok_at
    cmp rax, TOK_IDENT
    jne .Lpsl_rewind
    mov rdi, 2
    call peek_tok_at
    cmp rax, TOK_LPAREN
    je .Lpsl_rewind               # method call: expression statement
    mov rdi, r13
    call type_is_struct
    test rax, rax
    jz .Lpsl_rewind
    mov rdi, r13
    call struct_ptr_for_id
    test rax, rax
    jz .Lpsl_rewind
    push rax
    call advance_tok              # consume '.'
    call peek_tok                 # field name
    mov rsi, rdx
    mov rdx, rcx
    pop rdi
    call struct_find_field
    test rax, rax
    jz .Lpsl_unknown_field
    add r15, qword ptr [rax + 72]
    mov r13, qword ptr [rax + 80]
    call advance_tok
    jmp .Lpsl_scan_loop

.Lpsl_scan_end:
    call peek_tok
    cmp rax, TOK_ASSIGN
    jne .Lpsl_rewind

    call advance_tok              # consume '='
    call parse_expr               # value -> rax/rdx, expr_type

    mov rdi, r13
    call type_is_struct
    test rax, rax
    jz .Lpsl_scalar_store

    # Struct field assignment: copy bytes.
    cmp qword ptr [expr_type], r13
    jne .Lpsl_type_mismatch
    mov rdi, r13
    call type_size
    mov rbx, rax                  # size
    test r14, r14
    jnz .Lpsl_struct_nonstack
    mov rdi, 1
    mov rsi, r12
    sub rsi, r15
    call emit_addr_stack
    jmp .Lpsl_struct_copy
.Lpsl_struct_nonstack:
    cmp r14, 2
    je .Lpsl_struct_global
    mov rdi, 1
    mov rsi, r15
    call emit_addr_khud
    jmp .Lpsl_struct_copy
.Lpsl_struct_global:
    mov rdi, 1
    mov rsi, r12
    mov rdx, r15
    call emit_addr_global
.Lpsl_struct_copy:
    lea rdi, [ins_mov_rsi_rdx]
    call emit_cstr
    lea rdi, [ins_mov_rax_imm]
    call emit_cstr
    mov rdi, rbx
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_mov_rdx_rax]
    call emit_cstr
    lea rdi, [ins_call_mem_copy]
    call emit_cstr
    jmp .Lpsl_store_done

.Lpsl_scalar_store:
    call require_scalar
    mov rdi, r13
    call emit_type_cast
    mov rdi, r13
    mov rsi, r14
    mov rdx, r12
    mov rcx, r15
    call emit_field_store

.Lpsl_store_done:
    mov rdi, TOK_SEMICOLON
    lea rsi, [err_expect_semi]
    call expect_tok
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.Lpsl_rewind:
    pop rax
    mov qword ptr [cur_tok_idx], rax
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    jmp .Lps_expr_stmt

.Lpsl_unknown_field:
    lea rdi, [err_unknown_field]
    call parse_error
.Lpsl_type_mismatch:
    lea rdi, [err_struct_assign]
    call parse_error
.Lpsl_khud_err:
    lea rdi, [err_khud_outside]
    call parse_error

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

    # Protocol return?
    mov rdi, qword ptr [cur_fn_ret_type]
    call type_is_protocol
    test rax, rax
    jnz .Lps_ret_proto

    # Struct return?
    mov rax, qword ptr [cur_fn_ret_type]
    cmp rax, TYPE_STRUCT_BASE
    jge .Lps_ret_struct

    mov rdi, rax
    call emit_type_cast
    jmp .Lps_ret_scalar_emit

.Lps_ret_proto:
    mov rbx, qword ptr [cur_fn_ret_type]   # protocol type id
    mov rax, qword ptr [expr_type]
    cmp rax, rbx
    je .Lps_ret_proto_copy
    # A struct that implements the protocol is boxed into the return slot.
    mov rdi, rax
    call type_is_struct
    test rax, rax
    jz .Lps_ret_type_err
    mov rdi, rbx
    call protocol_ptr_for_id
    mov rdi, rax
    mov rsi, qword ptr [expr_type]
    call protocol_impl_index
    cmp rax, -1
    je .Lps_ret_proto_impl_err
    jmp .Lps_ret_proto_box

.Lps_ret_proto_copy:
    # dst = saved return pointer, src = rdx, capacity = protocol size
    mov rdi, rbx
    call type_size
    mov r15, rax              # capacity
    lea rdi, [ins_mov_rdi_neg]
    call emit_cstr
    mov rdi, qword ptr [cur_fn_ret_ptr_off]
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    lea rdi, [ins_mov_rsi_rdx]
    call emit_cstr
    lea rdi, [ins_mov_rdx_imm]
    call emit_cstr
    mov rdi, r15
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_call_proto_copy]
    call emit_cstr
    jmp .Lps_ret_proto_promote

.Lps_ret_proto_box:
    # dst = saved return pointer; write the dispatch table, copy the struct
    # payload, then zero the unused tail.
    mov rdi, rbx
    call type_size
    mov r15, rax              # capacity
    mov rdi, qword ptr [expr_type]
    call struct_ptr_for_id
    mov r14, qword ptr [rax + 80]   # struct size

    lea rdi, [ins_mov_rdi_neg]
    call emit_cstr
    mov rdi, qword ptr [cur_fn_ret_ptr_off]
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    lea rdi, [ins_lea_rax_rip]
    call emit_cstr
    mov rdi, rbx
    call protocol_ptr_for_id
    mov rdi, rax
    mov rsi, qword ptr [expr_type]
    call emit_proto_table_label
    lea rdi, [ins_brk_nl]
    call emit_cstr
    lea rdi, [ins_store_rax_rdi]
    call emit_cstr

    # Copy the struct bytes into the payload area (ret_ptr + 8).
    lea rdi, [ins_mov_rdi_neg]
    call emit_cstr
    mov rdi, qword ptr [cur_fn_ret_ptr_off]
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    lea rdi, [ins_add_rdi_imm]
    call emit_cstr
    mov rdi, 8
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_mov_rsi_rdx]
    call emit_cstr
    lea rdi, [ins_mov_rdx_imm]
    call emit_cstr
    mov rdi, r14
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_call_mem_copy]
    call emit_cstr

    # Zero the unused tail.
    lea rdi, [ins_mov_rdi_neg]
    call emit_cstr
    mov rdi, qword ptr [cur_fn_ret_ptr_off]
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    lea rdi, [ins_add_rdi_imm]
    call emit_cstr
    mov rdi, r14
    add rdi, 8
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_mov_rsi_imm]
    call emit_cstr
    mov rdi, r15
    sub rdi, 8
    sub rdi, r14
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_call_mem_zero]
    call emit_cstr

.Lps_ret_proto_promote:
    mov rax, qword ptr [region_depth]
    test rax, rax
    jz .Lps_ret_proto_done

    # Switch to the caller's arena before promoting strings.
    mov rdi, qword ptr [region_stack + 16]
    call emit_load_var
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_bi_arena_use]
    call emit_cstr

    # Promote string fields inside the protocol payload.
    lea rdi, [ins_mov_rdi_neg]
    call emit_cstr
    mov rdi, qword ptr [cur_fn_ret_ptr_off]
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    lea rdi, [ins_call_proto_promote]
    call emit_cstr

    push rbx
    mov rbx, qword ptr [region_depth]
    dec rbx
.Lps_ret_proto_free:
    cmp rbx, 0
    jl .Lps_ret_proto_free_done
    mov rax, rbx
    shl rax, 5
    mov rdi, qword ptr [region_stack + rax + 8]
    call emit_load_var
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_bi_arena_free]
    call emit_cstr
    dec rbx
    jmp .Lps_ret_proto_free
.Lps_ret_proto_free_done:
    pop rbx

.Lps_ret_proto_done:
    lea rdi, [ins_mov_rax_tag_nalla]
    call emit_cstr
    mov rdi, TOK_SEMICOLON
    lea rsi, [err_expect_semi]
    call expect_tok
    lea rdi, [ins_ret_epi]
    call emit_cstr
    ret

.Lps_ret_struct:
    cmp qword ptr [expr_type], rax
    jne .Lps_ret_type_err
    mov r14, rdx              # source address
    mov rdi, rax
    call type_size
    mov r15, rax              # size

    # dst = saved return pointer
    lea rdi, [ins_mov_rdi_neg]
    call emit_cstr
    mov rdi, qword ptr [cur_fn_ret_ptr_off]
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    # src = rdx
    lea rdi, [ins_mov_rsi_rdx]
    call emit_cstr
    # size
    lea rdi, [ins_mov_rax_imm]
    call emit_cstr
    mov rdi, r15
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_mov_rdx_rax]
    call emit_cstr
    lea rdi, [ins_call_mem_copy]
    call emit_cstr

    mov rax, qword ptr [region_depth]
    test rax, rax
    jz .Lps_ret_struct_done

    # Switch to the caller's arena before promoting strings.
    mov rdi, qword ptr [region_stack + 16]
    call emit_load_var
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_bi_arena_use]
    call emit_cstr

    # Promote string fields in the copied return value.
    lea rdi, [ins_mov_rdi_neg]
    call emit_cstr
    mov rdi, qword ptr [cur_fn_ret_ptr_off]
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    lea rdi, [ins_call_prom_pfx]
    call emit_cstr
    mov rdi, qword ptr [cur_fn_ret_type]
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr

    push rbx
    mov rbx, qword ptr [region_depth]
    dec rbx
.Lps_ret_struct_free:
    cmp rbx, 0
    jl .Lps_ret_struct_free_done
    mov rax, rbx
    shl rax, 5
    mov rdi, qword ptr [region_stack + rax + 8]
    call emit_load_var
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_bi_arena_free]
    call emit_cstr
    dec rbx
    jmp .Lps_ret_struct_free
.Lps_ret_struct_free_done:
    pop rbx

.Lps_ret_struct_done:
    lea rdi, [ins_mov_rax_tag_nalla]
    call emit_cstr
    mov rdi, TOK_SEMICOLON
    lea rsi, [err_expect_semi]
    call expect_tok
    lea rdi, [ins_ret_epi]
    call emit_cstr
    ret

.Lps_ret_void:
    mov rax, qword ptr [cur_fn_ret_type]
    cmp rax, TYPE_STRUCT_BASE
    jge .Lps_ret_void_struct_err
    lea rdi, [ins_mov_rax_tag_nalla]
    call emit_cstr

.Lps_ret_scalar_emit:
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

.Lps_ret_type_err:
    lea rdi, [err_struct_assign]
    call parse_error
.Lps_ret_proto_impl_err:
    lea rdi, [err_proto_impl]
    call parse_error
.Lps_ret_void_struct_err:
    lea rdi, [err_struct_init]
    call parse_error

.Lps_var_decl:
    push rbx
    push r12
    push r13
    push r14
    push r15
    call advance_tok          # consume 'bhai ye hai'
    call peek_tok
    cmp rax, TOK_IDENT
    jne .Lps_vd_err
    mov r12, rdx              # name_ptr
    mov r13, rcx              # name_len
    mov rdi, r12
    mov rsi, r13
    call struct_lookup
    test rax, rax
    jnz .Lps_vd_struct_name_err
    mov rdi, r12
    mov rsi, r13
    call module_alias_conflict
    test rax, rax
    jnz .Lps_vd_mod_collide
    call advance_tok

    xor rbx, rbx              # declared type = 0 (dynamic)
    call peek_tok
    cmp rax, TOK_COLON
    jne .Lps_vd_chk_eq
    call advance_tok          # consume ':'
    call parse_type
    mov rbx, rax

.Lps_vd_chk_eq:
    call peek_tok
    cmp rax, TOK_ASSIGN
    jne .Lps_vd_no_init
    call advance_tok
    call parse_expr

    # Infer struct/protocol type when no annotation was given.
    test rbx, rbx
    jnz .Lps_vd_have_type
    cmp qword ptr [expr_type], TYPE_STRUCT_BASE
    jl .Lps_vd_have_type
    mov rbx, qword ptr [expr_type]
.Lps_vd_have_type:
    mov rdi, rbx
    call type_is_protocol
    test rax, rax
    jnz .Lps_vd_proto_init
    mov rdi, rbx
    call type_is_struct
    test rax, rax
    jnz .Lps_vd_struct_init

    # Declared scalar, but the initializer produced a struct/protocol value.
    cmp qword ptr [expr_type], TYPE_STRUCT_BASE
    jge .Lps_vd_type_err

    # Scalar initializer: cast to the declared type.
    mov rdi, rbx
    call emit_type_cast
    jmp .Lps_vd_store_scalar

.Lps_vd_struct_init:
    cmp qword ptr [expr_type], rbx
    jne .Lps_vd_type_err
    mov r15, rdx              # source address
    mov rdi, rbx
    call type_size
    mov r14, rax              # size
    mov rdi, r12
    mov rsi, r13
    mov rdx, rbx
    mov rcx, r14
    call sym_add_sized
    cmp rdx, 0
    jl .Lps_vd_struct_local
    mov rdi, rdx
    mov rsi, r14
    call emit_copy_value_to_global
    jmp .Lps_vd_finish
.Lps_vd_struct_local:
    mov rdi, rax
    mov rsi, r14
    call emit_copy_value_to_local
    jmp .Lps_vd_finish

.Lps_vd_proto_init:
    mov rax, qword ptr [expr_type]
    cmp rax, rbx
    je .Lps_vd_proto_copy
    mov rdi, rax
    call type_is_struct
    test rax, rax
    jnz .Lps_vd_proto_impl_chk
    cmp qword ptr [expr_type], 0
    je .Lps_vd_proto_nalla_err
    jmp .Lps_vd_type_err
.Lps_vd_proto_impl_chk:
    mov rdi, rbx
    call protocol_ptr_for_id
    mov rdi, rax
    mov rsi, qword ptr [expr_type]
    call protocol_impl_index
    cmp rax, -1
    je .Lps_vd_proto_impl_err
    jmp .Lps_vd_proto_box

.Lps_vd_proto_copy:
    lea rdi, [ins_mov_r15_rdx]        # runtime: save source address
    call emit_cstr
    mov rdi, rbx
    call type_size
    mov qword ptr [tmp_proto_off], rax   # capacity
    mov rdi, r12
    mov rsi, r13
    mov rdx, rbx
    mov rcx, rax
    call sym_add_sized
    mov rdi, rax
    mov rsi, rdx
    mov rdx, qword ptr [tmp_proto_off]
    call emit_proto_copy_target
    jmp .Lps_vd_finish

.Lps_vd_proto_box:
    lea rdi, [ins_mov_r15_rdx]        # runtime: save source address
    call emit_cstr
    mov rdi, rbx
    call type_size
    mov rdi, r12
    mov rsi, r13
    mov rdx, rbx
    mov rcx, rax
    call sym_add_sized
    mov rdi, rax
    mov rsi, rdx
    mov rdx, rbx
    mov rcx, qword ptr [expr_type]
    call emit_proto_box_target
    jmp .Lps_vd_finish

.Lps_vd_no_init:
    # Struct/protocol locals must be initialized.
    mov rdi, rbx
    call type_is_struct
    test rax, rax
    jnz .Lps_vd_uninit_err
    mov rdi, rbx
    call type_is_protocol
    test rax, rax
    jnz .Lps_vd_uninit_err
    lea rdi, [ins_mov_rax_tag_nalla]
    call emit_cstr

.Lps_vd_store_scalar:
    mov rdi, r12
    mov rsi, r13
    mov rdx, rbx              # var_type
    call sym_add
    cmp rdx, 0
    jl .Lps_vd_store_local
    mov rdi, rdx
    call emit_store_global
    jmp .Lps_vd_finish
.Lps_vd_store_local:
    mov rdi, rax
    call emit_store_var

.Lps_vd_finish:
    mov rdi, TOK_SEMICOLON
    lea rsi, [err_expect_semi]
    call expect_tok
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.Lps_vd_err:
    lea rdi, [err_expect_ident]
    call parse_error
.Lps_vd_type_err:
    lea rdi, [err_struct_assign]
    call parse_error
.Lps_vd_proto_impl_err:
    lea rdi, [err_proto_impl]
    call parse_error
.Lps_vd_proto_nalla_err:
    lea rdi, [err_proto_nalla]
    call parse_error
.Lps_vd_uninit_err:
    lea rdi, [err_uninit_local]
    call parse_error
.Lps_vd_struct_name_err:
    lea rdi, [err_struct_var_name]
    call parse_error
.Lps_vd_mod_collide:
    lea rdi, [err_module_collide]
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
    push rax                  # sym_ptr
    call advance_tok          # ident
    call advance_tok          # '['
    pop rdi
    call emit_load_sym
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
    push r14
    push r15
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

    # Whole-struct assignment is a value copy, not a scalar store.
    mov rdi, r12
    call type_is_protocol
    test rax, rax
    jnz .Lps_assign_proto
    mov rdi, r12
    call type_is_struct
    test rax, rax
    jnz .Lps_assign_struct

    # Scalar lhs: a struct rhs is a type error.
    cmp qword ptr [expr_type], TYPE_STRUCT_BASE
    jge .Lps_assign_type_err

    cmp rcx, TOK_ASSIGN
    je .Lps_assign_store

    push rcx
    lea rdi, [ins_push_pair]
    call emit_cstr
    mov rdi, r13
    call emit_load_sym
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
    jmp .Lps_assign_store

.Lps_assign_proto:
    cmp rcx, TOK_ASSIGN
    jne .Lps_assign_type_err
    lea rdi, [ins_mov_r15_rdx]
    call emit_cstr
    mov rax, qword ptr [expr_type]
    cmp rax, r12
    je .Lps_assign_proto_copy
    mov rdi, rax
    call type_is_struct
    test rax, rax
    jnz .Lps_assign_proto_impl_chk
    cmp qword ptr [expr_type], 0
    je .Lps_assign_proto_nalla_err
    jmp .Lps_assign_type_err
.Lps_assign_proto_impl_chk:
    mov rdi, r12
    call protocol_ptr_for_id
    mov rdi, rax
    mov rsi, qword ptr [expr_type]
    call protocol_impl_index
    cmp rax, -1
    je .Lps_assign_proto_impl_err
    jmp .Lps_assign_proto_box

.Lps_assign_proto_copy:
    mov rdi, r12
    call type_size
    mov rdx, rax
    mov rdi, qword ptr [r13 + 72]
    mov rsi, qword ptr [r13 + 112]
    call emit_proto_copy_target
    jmp .Lps_assign_finish

.Lps_assign_proto_box:
    mov rdi, qword ptr [r13 + 72]
    mov rsi, qword ptr [r13 + 112]
    mov rdx, r12
    mov rcx, qword ptr [expr_type]
    call emit_proto_box_target
    jmp .Lps_assign_finish

.Lps_assign_struct:
    # Only plain '=' is allowed for structs.
    cmp rcx, TOK_ASSIGN
    jne .Lps_assign_type_err
    cmp qword ptr [expr_type], r12
    jne .Lps_assign_type_err
    mov rdi, r12
    call type_size
    mov r15, rax                  # size
    mov rdi, 1
    mov rsi, r13
    xor rdx, rdx
    call emit_addr_sym            # dst -> rdi
    lea rdi, [ins_mov_rsi_rdx]
    call emit_cstr
    lea rdi, [ins_mov_rax_imm]
    call emit_cstr
    mov rdi, r15
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_mov_rdx_rax]
    call emit_cstr
    lea rdi, [ins_call_mem_copy]
    call emit_cstr
    jmp .Lps_assign_finish

.Lps_assign_store:
    mov rdi, r12
    call emit_type_cast
    mov rdi, r13
    call emit_store_sym
.Lps_assign_finish:
    mov rdi, TOK_SEMICOLON
    lea rsi, [err_expect_semi]
    call expect_tok
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.Lps_assign_type_err:
    lea rdi, [err_struct_assign]
    call parse_error
.Lps_assign_proto_impl_err:
    lea rdi, [err_proto_impl]
    call parse_error
.Lps_assign_proto_nalla_err:
    lea rdi, [err_proto_nalla]
    call parse_error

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
    call require_scalar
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
    call require_scalar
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
    call require_scalar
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
# parse_struct_literal(rdi: struct_ptr)
# Parses Type(field: value, ...), allocates a hidden local, and produces
# TAG_REF + address in rax/rdx with expr_type set to the struct type.
parse_struct_literal:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 32
    mov rbx, rdi
    mov rdi, rbx
    call struct_type_id
    mov qword ptr [rsp], rax          # struct type id
    mov rax, qword ptr [rbx + 80]
    mov qword ptr [rsp + 16], rax     # size
    mov rax, qword ptr [rbx + 72]
    mov qword ptr [rsp + 24], rax     # field count

    mov rdi, qword ptr [rbx + 80]
    call sym_alloc_hidden_sized
    mov qword ptr [rsp + 8], rax      # slot offset

    # Zero the slot (including padding).
    mov rdi, 1
    mov rsi, qword ptr [rsp + 8]
    call emit_addr_stack
    lea rdi, [ins_mov_rsi_imm]
    call emit_cstr
    mov rdi, qword ptr [rsp + 16]
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_call_mem_zero]
    call emit_cstr

    call advance_tok                  # consume struct name
    call advance_tok                  # consume '('

    xor r14, r14                      # seen-fields bitmask

    call peek_tok
    cmp rax, TOK_RPAREN
    je .Lpslit_close

.Lpslit_loop:
    call peek_tok
    cmp rax, TOK_IDENT
    jne .Lpslit_field_err
    mov r12, rdx
    mov r13, rcx
    call advance_tok
    mov rdi, TOK_COLON
    lea rsi, [err_expect_colon]
    call expect_tok

    mov rdi, rbx
    mov rsi, r12
    mov rdx, r13
    call struct_find_field
    test rax, rax
    jz .Lpslit_unknown_field
    mov r15, rax

    # field index = ((field_ptr - struct_fields) / FIELD_ENTRY_SIZE) % MAX_FIELDS
    lea rax, [struct_fields]
    mov rcx, r15
    sub rcx, rax
    mov rax, rcx
    xor rdx, rdx
    mov rcx, FIELD_ENTRY_SIZE
    div rcx
    xor rdx, rdx
    mov rcx, MAX_FIELDS
    div rcx
    mov rcx, rdx
    bt r14, rcx
    jc .Lpslit_dup_field
    bts r14, rcx

    call parse_expr
    mov r12, rdx                      # value address (struct) / unused
    mov r13, qword ptr [expr_type]

    mov rdi, qword ptr [r15 + 80]
    call type_is_struct
    test rax, rax
    jnz .Lpslit_store_struct

    # Scalar field: reject a struct value.
    cmp r13, TYPE_STRUCT_BASE
    jge .Lpslit_type_err
    mov rdi, qword ptr [r15 + 80]
    call emit_type_cast
    mov rdi, qword ptr [r15 + 80]
    xor rsi, rsi
    mov rdx, qword ptr [rsp + 8]
    mov rcx, qword ptr [r15 + 72]
    call emit_field_store
    jmp .Lpslit_next

.Lpslit_store_struct:
    cmp r13, qword ptr [r15 + 80]
    jne .Lpslit_type_err
    mov rdi, qword ptr [r15 + 80]
    call type_size
    mov r13, rax                      # size
    mov rdi, 1
    mov rsi, qword ptr [rsp + 8]
    sub rsi, qword ptr [r15 + 72]
    call emit_addr_stack
    lea rdi, [ins_mov_rsi_rdx]
    call emit_cstr
    lea rdi, [ins_mov_rax_imm]
    call emit_cstr
    mov rdi, r13
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_mov_rdx_rax]
    call emit_cstr
    lea rdi, [ins_call_mem_copy]
    call emit_cstr

.Lpslit_next:
    call peek_tok
    cmp rax, TOK_COMMA
    jne .Lpslit_close
    call advance_tok
    jmp .Lpslit_loop

.Lpslit_close:
    mov rdi, TOK_RPAREN
    lea rsi, [err_expect_rparen]
    call expect_tok

    # Verify every field was provided.
    mov rcx, qword ptr [rsp + 24]
    mov rax, 1
    shl rax, cl
    dec rax
    cmp r14, rax
    jne .Lpslit_missing

    lea rdi, [ins_lea_rdx_neg]
    call emit_cstr
    mov rdi, qword ptr [rsp + 8]
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    lea rdi, [ins_mov_rax_ref]
    call emit_cstr
    mov rax, qword ptr [rsp]
    mov qword ptr [expr_type], rax

    add rsp, 32
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.Lpslit_field_err:
    lea rdi, [err_expect_ident]
    call parse_error
.Lpslit_unknown_field:
    lea rdi, [err_unknown_field]
    call parse_error
.Lpslit_dup_field:
    lea rdi, [err_dup_field_init]
    call parse_error
.Lpslit_type_err:
    lea rdi, [err_struct_assign]
    call parse_error
.Lpslit_missing:
    lea rdi, [err_missing_field]
    call parse_error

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
    call require_scalar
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
    call require_scalar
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
    call require_scalar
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
    call require_scalar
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
    call require_scalar
    call advance_tok
    lea rdi, [ins_push_pair]
    call emit_cstr
    call parse_bitxor
    call require_scalar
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
    call require_scalar
    call advance_tok
    lea rdi, [ins_push_pair]
    call emit_cstr
    call parse_bitand
    call require_scalar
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
    call require_scalar
    call advance_tok
    lea rdi, [ins_push_pair]
    call emit_cstr
    call parse_eq
    call require_scalar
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
    call require_scalar
    mov rbx, rax
    call advance_tok
    lea rdi, [ins_push_pair]
    call emit_cstr
    call parse_rel
    call require_scalar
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
    call require_scalar
    mov rbx, rax
    call advance_tok
    lea rdi, [ins_push_pair]
    call emit_cstr
    call parse_shift
    call require_scalar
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
    call require_scalar
    mov rbx, rax
    call advance_tok
    lea rdi, [ins_push_pair]
    call emit_cstr
    call parse_add
    call require_scalar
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
    call require_scalar
    mov rbx, rax
    call advance_tok
    lea rdi, [ins_push_pair]
    call emit_cstr
    call parse_mul
    call require_scalar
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
    call require_scalar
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
    call require_scalar
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_neg]
    call emit_cstr
    ret
.Lpu_not:
    call advance_tok
    call parse_unary
    call require_scalar
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_not]
    call emit_cstr
    ret
.Lpu_bitnot:
    call advance_tok
    call parse_unary
    call require_scalar
    lea rdi, [ins_mov_unary_args]
    call emit_cstr
    lea rdi, [ins_call_bit_not]
    call emit_cstr
    ret

parse_postfix:
    push rbx
    push r12
    push r13
    push r14
    push r15
    call parse_primary
.Lppf_loop:
    call peek_tok
    cmp rax, TOK_LBRACKET
    je .Lppf_index
    cmp rax, TOK_DOT
    je .Lppf_dot
    jmp .Lppf_done

.Lppf_index:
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

.Lppf_dot:
    call advance_tok          # consume '.'
    call peek_tok
    cmp rax, TOK_IDENT
    jne .Lppf_field_err
    mov r12, rdx
    mov r13, rcx
    call advance_tok
    call peek_tok
    cmp rax, TOK_LPAREN
    je .Lppf_method

    # Field read.
    mov rdi, qword ptr [expr_type]
    call type_is_struct
    test rax, rax
    jz .Lppf_field_type_err
    mov rdi, qword ptr [expr_type]
    call struct_ptr_for_id
    test rax, rax
    jz .Lppf_field_type_err
    mov rdi, rax
    mov rsi, r12
    mov rdx, r13
    call struct_find_field
    test rax, rax
    jz .Lppf_unknown_field
    mov rdi, qword ptr [rax + 80]
    mov qword ptr [expr_type], rdi
    mov rsi, qword ptr [rax + 72]
    call emit_field_read_ref
    jmp .Lppf_loop

.Lppf_method:
    # Receiver address is in rdx; preserve it across argument parsing.
    mov r14, rdx
    mov r15, qword ptr [expr_type]
    mov rdi, r15
    call type_is_protocol
    test rax, rax
    jnz .Lppf_proto_method
    mov rdi, r15
    mov rsi, r12
    mov rdx, r13
    call method_lookup
    test rax, rax
    jz .Lppf_unknown_method
    mov qword ptr [tmp_call_fn], rax

    call sym_alloc_hidden
    mov qword ptr [tmp_recv_off], rax
    lea rdi, [ins_store_rdx_neg]
    call emit_cstr
    mov rdi, qword ptr [tmp_recv_off]
    call emit_int
    lea rdi, [ins_store_rdx_tail]
    call emit_cstr

    call advance_tok          # consume '('
    push qword ptr [tmp_call_fn]
    push qword ptr [tmp_recv_off]
    call parse_call_args      # rax = arg_count, arg_types_buf filled
    pop qword ptr [tmp_recv_off]
    pop qword ptr [tmp_call_fn]
    mov r12, rax
    mov rdi, qword ptr [tmp_call_fn]
    mov rdx, qword ptr [rdi + 72]
    cmp r12, rdx
    jne .Lppf_arg_err
    mov rsi, r12
    call validate_call_args
    mov rdi, qword ptr [tmp_call_fn]
    mov rsi, r12
    call emit_box_call_args

    mov rdi, qword ptr [tmp_call_fn]
    mov rax, qword ptr [rdi + 80]
    mov qword ptr [expr_type], rax
    mov qword ptr [tmp_call_ret_off], 0
    cmp rax, TYPE_STRUCT_BASE
    jl .Lppf_method_call
    mov rdi, rax
    call type_size
    mov rdi, rax
    call sym_alloc_hidden_sized
    mov qword ptr [tmp_call_ret_off], rax
    mov rdi, 4
    mov rsi, rax
    call emit_addr_stack

.Lppf_method_call:
    lea rdi, [ins_mov_r10_neg]
    call emit_cstr
    mov rdi, qword ptr [tmp_recv_off]
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr

    lea rdi, [ins_call_pfx]
    call emit_cstr
    mov rdi, qword ptr [tmp_call_fn]
    call emit_fn_label
    lea rdi, [cg_nl]
    call emit_cstr
    mov rdi, r12
    call emit_cleanup_args

    mov rax, qword ptr [tmp_call_ret_off]
    test rax, rax
    jz .Lppf_loop
    mov rdi, 0
    mov rsi, rax
    call emit_addr_stack
    lea rdi, [ins_mov_rax_ref]
    call emit_cstr
    jmp .Lppf_loop

.Lppf_proto_method:
    mov rdi, r15
    call protocol_ptr_for_id
    mov qword ptr [tmp_proto_off], rax
    mov rdi, rax
    mov rsi, r12
    mov rdx, r13
    call protocol_method_lookup
    test rax, rax
    jz .Lppf_unknown_method
    mov qword ptr [tmp_call_fn], rax
    mov rdi, qword ptr [tmp_proto_off]
    mov rsi, rax
    call protocol_method_index
    mov qword ptr [tmp_proto_slot], rax

    call sym_alloc_hidden
    mov qword ptr [tmp_recv_off], rax
    lea rdi, [ins_store_rdx_neg]
    call emit_cstr
    mov rdi, qword ptr [tmp_recv_off]
    call emit_int
    lea rdi, [ins_store_rdx_tail]
    call emit_cstr

    call advance_tok          # consume '('
    push qword ptr [tmp_proto_off]
    push qword ptr [tmp_call_fn]
    push qword ptr [tmp_proto_slot]
    push qword ptr [tmp_recv_off]
    call parse_call_args
    pop qword ptr [tmp_recv_off]
    pop qword ptr [tmp_proto_slot]
    pop qword ptr [tmp_call_fn]
    pop qword ptr [tmp_proto_off]
    mov r12, rax
    mov rdi, qword ptr [tmp_call_fn]
    mov rdx, qword ptr [rdi + 72]
    cmp r12, rdx
    jne .Lppf_arg_err
    mov rsi, r12
    call validate_call_args

    mov rdi, qword ptr [tmp_call_fn]
    mov rax, qword ptr [rdi + 80]
    mov qword ptr [expr_type], rax
    mov qword ptr [tmp_call_ret_off], 0
    cmp rax, TYPE_STRUCT_BASE
    jl .Lppf_proto_call
    mov rdi, rax
    call type_size
    mov rdi, rax
    call sym_alloc_hidden_sized
    mov qword ptr [tmp_call_ret_off], rax
    mov rdi, 4
    mov rsi, rax
    call emit_addr_stack

.Lppf_proto_call:
    lea rdi, [ins_mov_rdi_neg]
    call emit_cstr
    mov rdi, qword ptr [tmp_recv_off]
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    lea rdi, [ins_mov_rax_rdi_ptr]
    call emit_cstr
    call new_label
    mov r15, rax
    lea rdi, [ins_test_rax_jnz]
    call emit_cstr
    mov rdi, r15
    call emit_label_ref
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_call_proto_nil]
    call emit_cstr
    mov rdi, r15
    call emit_label_def
    lea rdi, [ins_lea_r10_rdi_8]
    call emit_cstr
    lea rdi, [ins_call_rax_off_pfx]
    call emit_cstr
    mov rdi, qword ptr [tmp_proto_slot]
    shl rdi, 3
    add rdi, 24
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr

    mov rdi, r12
    call emit_cleanup_args
    mov rax, qword ptr [tmp_call_ret_off]
    test rax, rax
    jz .Lppf_loop
    mov rdi, 0
    mov rsi, rax
    call emit_addr_stack
    lea rdi, [ins_mov_rax_ref]
    call emit_cstr
    jmp .Lppf_loop

.Lppf_done:
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.Lppf_field_err:
    lea rdi, [err_expect_ident]
    call parse_error
.Lppf_field_type_err:
    lea rdi, [err_struct_context]
    call parse_error
.Lppf_unknown_field:
    lea rdi, [err_unknown_field]
    call parse_error
.Lppf_unknown_method:
    lea rdi, [err_unknown_method]
    call parse_error
.Lppf_arg_err:
    lea rdi, [err_arg_count]
    call parse_error

# parse_call_args() -> pushes each (rdx, rax) pair onto the machine stack,
# fills arg_types_buf with each argument's static type, and returns rax = arg_count.
parse_call_args:
    # Save rbx in a recursion-safe slot (nested calls reuse this routine).
    mov rax, qword ptr [parse_call_depth]
    mov qword ptr [parse_saved_rbx + rax * 8], rbx
    inc rax
    mov qword ptr [parse_call_depth], rax
    xor rbx, rbx
    call peek_tok
    cmp rax, TOK_RPAREN
    je .Lpca_done
.Lpca_loop:
    cmp rbx, MAX_PARAMS
    jge .Lpca_too_many
    call parse_expr
    lea rdi, [ins_push_arg_pair]
    call emit_cstr
    push qword ptr [expr_type]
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
    # Pop the argument types into arg_types_buf, preserving argument order.
    mov rcx, rbx
.Lpca_poptypes:
    test rcx, rcx
    jz .Lpca_poptypes_done
    dec rcx
    pop rdx
    mov qword ptr [arg_types_buf + rcx * 8], rdx
    jmp .Lpca_poptypes
.Lpca_poptypes_done:
    mov rax, rbx
    mov rcx, qword ptr [parse_call_depth]
    dec rcx
    mov qword ptr [parse_call_depth], rcx
    mov rbx, qword ptr [parse_saved_rbx + rcx * 8]
    ret
.Lpca_too_many:
    lea rdi, [err_arg_count]
    call parse_error

# emit_box_call_args(rdi: fn_ptr, rsi: argc)
# Rewrites pushed (tag,payload) argument pairs in place so a struct argument
# passed to a protocol-typed parameter is boxed into a protocol value.
emit_box_call_args:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 32
    mov r12, rdi
    mov r13, rsi

    xor r14, r14
.Lbca_scan:
    cmp r14, r13
    jge .Lbca_done
    mov rdi, qword ptr [r12 + 88 + r14 * 8]
    call type_is_protocol
    test rax, rax
    jnz .Lbca_rewrite
    inc r14
    jmp .Lbca_scan

.Lbca_rewrite:
    mov r14, r13
.Lbca_loop:
    test r14, r14
    jz .Lbca_done
    dec r14
    lea rdi, [ins_pop_arg_pair]
    call emit_cstr
    mov rbx, qword ptr [r12 + 88 + r14 * 8]      # expected type
    mov rdi, rbx
    call type_is_protocol
    test rax, rax
    jz .Lbca_push
    mov rcx, qword ptr [arg_types_buf + r14 * 8] # actual type
    cmp rcx, rbx
    je .Lbca_push
    mov rdi, rcx
    call type_is_struct
    test rax, rax
    jz .Lbca_err
    mov rdi, rbx
    call protocol_ptr_for_id
    mov rdi, rax
    mov rsi, qword ptr [arg_types_buf + r14 * 8]
    call protocol_impl_index
    cmp rax, -1
    je .Lbca_err

    mov qword ptr [rsp], rbx                     # expected protocol id
    mov rdi, rbx
    call type_size
    mov qword ptr [rsp + 8], rax                 # capacity
    mov rdi, rax
    call sym_alloc_hidden_sized
    mov qword ptr [rsp + 16], rax                # local offset
    mov rax, qword ptr [arg_types_buf + r14 * 8]
    mov qword ptr [rsp + 24], rax                # struct type id

    lea rdi, [ins_mov_r15_rdx]
    call emit_cstr
    lea rdi, [ins_lea_rax_rip]
    call emit_cstr
    mov rdi, qword ptr [rsp]
    call protocol_ptr_for_id
    mov rdi, rax
    mov rsi, qword ptr [rsp + 24]
    call emit_proto_table_label
    lea rdi, [ins_brk_nl]
    call emit_cstr
    lea rdi, [ins_store_rax_neg]
    call emit_cstr
    mov rdi, qword ptr [rsp + 16]
    call emit_int
    lea rdi, [ins_store_rax_tail]
    call emit_cstr

    mov rdi, qword ptr [rsp + 24]
    call struct_ptr_for_id
    mov rax, qword ptr [rax + 80]
    mov qword ptr [rsp + 24], rax                # struct size
    lea rdi, [ins_lea_rdi_neg]
    call emit_cstr
    mov rdi, qword ptr [rsp + 16]
    sub rdi, 8
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    lea rdi, [ins_mov_rsi_r15]
    call emit_cstr
    lea rdi, [ins_mov_rdx_imm]
    call emit_cstr
    mov rdi, qword ptr [rsp + 24]
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_call_mem_copy]
    call emit_cstr

    lea rdi, [ins_lea_rdi_neg]
    call emit_cstr
    mov rdi, qword ptr [rsp + 16]
    sub rdi, 8
    sub rdi, qword ptr [rsp + 24]
    call emit_int
    lea rdi, [ins_brk_nl]
    call emit_cstr
    lea rdi, [ins_mov_rsi_imm]
    call emit_cstr
    mov rdi, qword ptr [rsp + 8]
    sub rdi, 8
    sub rdi, qword ptr [rsp + 24]
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr
    lea rdi, [ins_call_mem_zero]
    call emit_cstr

    mov rdi, 0
    mov rsi, qword ptr [rsp + 16]
    call emit_addr_stack
    lea rdi, [ins_mov_rax_ref]
    call emit_cstr

.Lbca_push:
    lea rdi, [ins_push_arg_pair]
    call emit_cstr
    jmp .Lbca_loop

.Lbca_done:
    add rsp, 32
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lbca_err:
    lea rdi, [err_struct_assign]
    call parse_error

# validate_call_args(rdi: fn_ptr, rsi: arg_count) -> type-check arguments
# against the declared parameter types. Untyped parameters (type 0) accept
# anything; struct/protocol parameters require an exact type match.
validate_call_args:
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov rbx, rdi
    mov r12, rsi
    xor r13, r13
.Lvca_loop:
    cmp r13, r12
    jge .Lvca_done
    mov r14, qword ptr [rbx + 88 + r13 * 8]   # expected
    mov r15, qword ptr [arg_types_buf + r13 * 8] # actual
    test r14, r14
    jz .Lvca_dynamic
    mov rdi, r14
    call type_is_protocol
    test rax, rax
    jnz .Lvca_proto
    cmp r14, TYPE_STRUCT_BASE
    jl .Lvca_scalar
    cmp r15, r14
    jne .Lvca_err
    jmp .Lvca_next
.Lvca_dynamic:
    # An untyped (dynamic) parameter may not receive a struct or protocol.
    cmp r15, TYPE_STRUCT_BASE
    jge .Lvca_err
    jmp .Lvca_next
.Lvca_proto:
    cmp r15, r14
    je .Lvca_next
    mov rdi, r15
    call type_is_struct
    test rax, rax
    jz .Lvca_err
    mov rdi, r14
    call protocol_ptr_for_id
    mov rdi, rax
    mov rsi, r15
    call protocol_impl_index
    cmp rax, -1
    je .Lvca_err
    jmp .Lvca_next
.Lvca_scalar:
    cmp r15, TYPE_STRUCT_BASE
    jge .Lvca_err
.Lvca_next:
    inc r13
    jmp .Lvca_loop
.Lvca_done:
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lvca_err:
    lea rdi, [err_struct_assign]
    call parse_error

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
    mov qword ptr [expr_type], 0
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
    cmp rax, TOK_KHUD
    je .Lp_khud
    cmp rax, TOK_IDENT
    je .Lp_ident_or_call
    cmp rax, TOK_LPAREN
    je .Lp_paren

    lea rdi, [err_unexpected_tok]
    call parse_error

.Lp_khud:
    cmp qword ptr [in_method], 0
    je .Lp_khud_err
    call advance_tok
    mov rdi, 0
    xor rsi, rsi
    call emit_addr_khud
    lea rdi, [ins_mov_rax_ref]
    call emit_cstr
    mov rax, qword ptr [cur_struct_id]
    mov qword ptr [expr_type], rax
    ret
.Lp_khud_err:
    lea rdi, [err_khud_outside]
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
    je .Lp_paren_or_struct
    cmp rax, TOK_DOT
    jne .Lp_ident_load

    mov rdi, qword ptr [rsp + 8]
    mov rsi, qword ptr [rsp]
    call sym_lookup_full
    test rax, rax
    jnz .Lp_ident_load

    mov rdi, qword ptr [rsp + 8]
    mov rsi, qword ptr [rsp]
    call module_lookup
    test rax, rax
    jz .Lp_ident_load

    pop rcx
    pop rdx
    push rbx
    push r12
    push r13
    mov rbx, rax
    mov rdi, rbx
    call module_require_imported
    call advance_tok
    call advance_tok
    call peek_tok
    cmp rax, TOK_IDENT
    jne .Lp_mod_bad_member
    mov r12, rdx
    mov r13, rcx
    mov rdi, r12
    mov rsi, r13
    call module_name_is_private
    test rax, rax
    jnz .Lp_mod_no_member
    mov rdi, 1
    call peek_tok_at
    cmp rax, TOK_LPAREN
    jne .Lp_mod_no_member

    mov rdi, r12
    mov rsi, r13
    mov rdx, rbx
    call struct_lookup_in_module
    test rax, rax
    jnz .Lp_mod_struct_lit

    mov rdi, r12
    mov rsi, r13
    mov rdx, rbx
    call fn_lookup_in_module
    test rax, rax
    jz .Lp_mod_no_member

    push rax
    call advance_tok
    call advance_tok
    mov rax, qword ptr [cur_tok_idx]
    mov qword ptr [last_call_arg_tok], rax
    call parse_call_args
    mov rbx, rax
    pop rax
    jmp .Lp_call_user

.Lp_mod_struct_lit:
    mov rdi, rax
    call parse_struct_literal
    pop r13
    pop r12
    pop rbx
    ret

.Lp_mod_bad_member:
    lea rdi, [err_expect_ident]
    call parse_error

.Lp_mod_no_member:
    mov rdi, rbx
    mov rsi, r12
    mov rdx, r13
    call module_error_no_member

.Lp_paren_or_struct:
    # Identifier followed by '(': struct literal or function call.
    mov rdi, qword ptr [rsp + 8]
    mov rsi, qword ptr [rsp]
    call struct_lookup
    test rax, rax
    jz .Lp_call
    add rsp, 16

.Lp_struct_literal:
    mov rdi, rax
    call parse_struct_literal
    ret

.Lp_ident_load:
    pop rcx
    pop rdx
    mov rdi, rdx
    mov rsi, rcx
    call sym_lookup_full
    test rax, rax
    jz .Lp_undef
    cmp qword ptr [rax + 96], 0
    jne .Lps_use_after_free
    mov r8, qword ptr [rax + 80]
    mov qword ptr [expr_type], r8
    push rax
    call advance_tok
    pop rdi
    mov r8, qword ptr [expr_type]
    cmp r8, TYPE_STRUCT_BASE
    jl .Lp_ident_scalar
    mov rsi, rdi
    xor rdx, rdx
    mov rdi, 0
    call emit_addr_sym
    lea rdi, [ins_mov_rax_ref]
    call emit_cstr
    ret
.Lp_ident_scalar:
    call emit_load_sym
    ret
.Lp_undef:
    lea rdi, [err_undef_var]
    call parse_error

.Lp_call:
    call advance_tok          # consume ident
    call advance_tok          # consume '('
    mov rdi, qword ptr [rsp + 8]
    mov rsi, qword ptr [rsp]
    lea rdx, [bi_dhaga_spawn]
    mov rcx, 11
    call streq_len
    test rax, rax
    jnz .Lp_bi_dhaga_spawn
    mov rax, qword ptr [cur_tok_idx]
    mov qword ptr [last_call_arg_tok], rax
    call parse_call_args      # rax = arg_count, arg_types_buf filled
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

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_thread_tid]
    mov rcx, 10
    call streq_len
    test rax, rax
    jnz .Lp_bi_thread_tid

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

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_mem_alloc]
    mov rcx, 9
    call streq_len
    test rax, rax
    jnz .Lp_bi_mem_alloc

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_str_ptr]
    mov rcx, 7
    call streq_len
    test rax, rax
    jnz .Lp_bi_str_ptr

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_mem_free]
    mov rcx, 8
    call streq_len
    test rax, rax
    jnz .Lp_bi_mem_free

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_atomic_load]
    mov rcx, 11
    call streq_len
    test rax, rax
    jnz .Lp_bi_atomic_load

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_thread_join]
    mov rcx, 11
    call streq_len
    test rax, rax
    jnz .Lp_bi_thread_join

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_thread_detach]
    mov rcx, 13
    call streq_len
    test rax, rax
    jnz .Lp_bi_thread_detach

    # 2-arg: buf_push, file_write_all, net_listen, arena_alloc, mem_get_i64, mem_get_u8, mem_get_str, buf_set_len, net_accept_addr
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

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_mem_get_i64]
    mov rcx, 11
    call streq_len
    test rax, rax
    jnz .Lp_bi_mem_get_i64

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_mem_get_u8]
    mov rcx, 10
    call streq_len
    test rax, rax
    jnz .Lp_bi_mem_get_u8

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_mem_get_str]
    mov rcx, 11
    call streq_len
    test rax, rax
    jnz .Lp_bi_mem_get_str

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_buf_set_len]
    mov rcx, 11
    call streq_len
    test rax, rax
    jnz .Lp_bi_buf_set_len

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_net_accept_addr]
    mov rcx, 15
    call streq_len
    test rax, rax
    jnz .Lp_bi_net_accept_addr

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_atomic_store]
    mov rcx, 12
    call streq_len
    test rax, rax
    jnz .Lp_bi_atomic_store

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_atomic_add]
    mov rcx, 10
    call streq_len
    test rax, rax
    jnz .Lp_bi_atomic_add

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_futex_wait]
    mov rcx, 10
    call streq_len
    test rax, rax
    jnz .Lp_bi_futex_wait

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_futex_wake]
    mov rcx, 10
    call streq_len
    test rax, rax
    jnz .Lp_bi_futex_wake

    # 3-arg: file_open, file_read, file_write, net_socket, net_bind, net_connect, net_send, net_recv, mem_realloc, mem_set_i64, mem_set_u8, mem_set_str, mem_copy, buf_slice_to_str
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

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_mem_realloc]
    mov rcx, 11
    call streq_len
    test rax, rax
    jnz .Lp_bi_mem_realloc

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_mem_set_i64]
    mov rcx, 11
    call streq_len
    test rax, rax
    jnz .Lp_bi_mem_set_i64

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_mem_set_u8]
    mov rcx, 10
    call streq_len
    test rax, rax
    jnz .Lp_bi_mem_set_u8

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_mem_set_str]
    mov rcx, 11
    call streq_len
    test rax, rax
    jnz .Lp_bi_mem_set_str

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_mem_copy]
    mov rcx, 8
    call streq_len
    test rax, rax
    jnz .Lp_bi_mem_copy

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_buf_slice_to_str]
    mov rcx, 16
    call streq_len
    test rax, rax
    jnz .Lp_bi_buf_slice_to_str

    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_atomic_cas]
    mov rcx, 10
    call streq_len
    test rax, rax
    jnz .Lp_bi_atomic_cas

    # 4-arg: net_recvfrom
    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_net_recvfrom]
    mov rcx, 12
    call streq_len
    test rax, rax
    jnz .Lp_bi_net_recvfrom

    # 5-arg: net_sendto
    mov rdi, r12
    mov rsi, r13
    lea rdx, [bi_net_sendto]
    mov rcx, 10
    call streq_len
    test rax, rax
    jnz .Lp_bi_net_sendto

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
    mov rdx, qword ptr [rax + 72]
    cmp rbx, rdx
    jne .Lp_call_arg_err
    mov qword ptr [tmp_call_fn], rax
    mov rdi, rax
    mov rsi, rbx
    call validate_call_args
    mov rax, qword ptr [tmp_call_fn]
    cmp qword ptr [rax + 232], 2
    je .Lp_call_extern_c
    mov rdi, rax
    mov rsi, rbx
    call emit_box_call_args
    mov rax, qword ptr [tmp_call_fn]
    mov rcx, qword ptr [rax + 80]
    mov qword ptr [expr_type], rcx
    mov qword ptr [tmp_call_ret_off], 0
    cmp rcx, TYPE_STRUCT_BASE
    jl .Lp_call_emit
    mov rdi, rcx
    call type_size
    mov rdi, rax
    call sym_alloc_hidden_sized
    mov qword ptr [tmp_call_ret_off], rax
    mov rdi, 4
    mov rsi, rax
    call emit_addr_stack
.Lp_call_emit:
    lea rdi, [ins_call_pfx]
    call emit_cstr
    mov rdi, qword ptr [tmp_call_fn]
    call emit_fn_label
    lea rdi, [cg_nl]
    call emit_cstr
    mov rdi, rbx
    call emit_cleanup_args
    mov rax, qword ptr [tmp_call_ret_off]
    test rax, rax
    jz .Lp_call_user_done
    mov rdi, 0
    mov rsi, rax
    call emit_addr_stack
    lea rdi, [ins_mov_rax_ref]
    call emit_cstr
.Lp_call_user_done:
    pop r13
    pop r12
    pop rbx
    ret

.Lp_call_extern_c:
    push r14
    push r15
    sub rsp, 32
    mov r15, qword ptr [tmp_call_fn]
    xor r12, r12              # arg index i = 0..rbx-1
    xor r13, r13              # GP reg index (0..5)
    xor r14, r14              # XMM reg index (0..5)

.Lext_arg_loop:
    cmp r12, rbx
    jge .Lext_arg_done

    # off = (rbx - 1 - r12) * 16
    mov rax, rbx
    dec rax
    sub rax, r12
    shl rax, 4
    mov qword ptr [rsp], rax  # off

    lea rdi, [ins_ext_ld_tag_1]
    call emit_cstr
    mov rdi, qword ptr [rsp]
    call emit_int
    lea rdi, [ins_ext_ld_tag_2]
    call emit_cstr
    mov rdi, qword ptr [rsp]
    add rdi, 8
    call emit_int
    lea rdi, [ins_ext_ld_tag_3]
    call emit_cstr

    mov rax, qword ptr [r15 + 88 + r12 * 8]
    cmp rax, TAG_F64
    je .Lext_arg_f64

    # GP arg -> rdi, rsi, rdx, rcx, r8, r9
    call new_label
    mov qword ptr [rsp + 8], rax   # lbl_str
    call new_label
    mov qword ptr [rsp + 16], rax  # lbl_buf
    call new_label
    mov qword ptr [rsp + 24], rax  # lbl_done

    lea rdi, [ins_ext_gp_chk_1]
    call emit_cstr
    mov rdi, qword ptr [rsp + 8]
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr

    lea rdi, [ins_ext_gp_chk_2]
    call emit_cstr
    mov rdi, qword ptr [rsp + 16]
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr

    lea rdi, [ins_jmp]
    call emit_cstr
    mov rdi, qword ptr [rsp + 24]
    call emit_label_ref
    lea rdi, [cg_nl]
    call emit_cstr

    mov rdi, qword ptr [rsp + 8]
    call emit_label_def
    lea rdi, [ins_ext_gp_s_body]
    call emit_cstr
    mov rdi, qword ptr [rsp + 24]
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr

    mov rdi, qword ptr [rsp + 16]
    call emit_label_def
    lea rdi, [ins_ext_gp_b_body]
    call emit_cstr

    mov rdi, qword ptr [rsp + 24]
    call emit_label_def
    lea rdi, [ins_ext_mov_gp_1]
    call emit_cstr
    mov rdi, qword ptr [ext_gp_regs + r13 * 8]
    call emit_cstr
    lea rdi, [ins_ext_mov_gp_2]
    call emit_cstr

    inc r13
    inc r12
    jmp .Lext_arg_loop

.Lext_arg_f64:
    call new_label
    mov qword ptr [rsp + 8], rax   # lbl_is_f64
    call new_label
    mov qword ptr [rsp + 16], rax  # lbl_done

    lea rdi, [ins_ext_f_chk]
    call emit_cstr
    mov rdi, qword ptr [rsp + 8]
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr

    lea rdi, [ins_ext_f_cvt_1]
    call emit_cstr
    mov rdi, r14
    call emit_int
    lea rdi, [ins_ext_f_cvt_2]
    call emit_cstr
    mov rdi, qword ptr [rsp + 16]
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr

    mov rdi, qword ptr [rsp + 8]
    call emit_label_def
    lea rdi, [ins_ext_f_movq_1]
    call emit_cstr
    mov rdi, r14
    call emit_int
    lea rdi, [ins_ext_f_movq_2]
    call emit_cstr

    mov rdi, qword ptr [rsp + 16]
    call emit_label_def

    inc r14
    inc r12
    jmp .Lext_arg_loop

.Lext_arg_done:
    mov rdi, rbx
    call emit_cleanup_args

    test r14, r14
    jnz .Lext_set_al
    lea rdi, [ins_ext_xor_eax]
    call emit_cstr
    jmp .Lext_do_call
.Lext_set_al:
    lea rdi, [ins_ext_mov_eax]
    call emit_cstr
    mov rdi, r14
    call emit_int
    lea rdi, [cg_nl]
    call emit_cstr

.Lext_do_call:
    lea rdi, [ins_call_pfx]
    call emit_cstr
    mov rdi, r15
    mov rsi, qword ptr [r15 + 64]
    call emit_to_cur_bytes
    lea rdi, [cg_nl]
    call emit_cstr

    # Box return value based on ret_type
    mov rcx, qword ptr [r15 + 80]
    mov qword ptr [expr_type], rcx
    test rcx, rcx
    jz .Lext_ret_void
    cmp rcx, TAG_I8
    je .Lext_ret_i8
    cmp rcx, TAG_I16
    je .Lext_ret_i16
    cmp rcx, TAG_I32
    je .Lext_ret_i32
    cmp rcx, TAG_I64
    je .Lext_ret_i64
    cmp rcx, TAG_BOOL
    je .Lext_ret_bool
    cmp rcx, TAG_F64
    je .Lext_ret_f64
    cmp rcx, TAG_STR
    je .Lext_ret_str
    jmp .Lext_ret_i64

.Lext_ret_void:
    lea rdi, [ins_ext_ret_void]
    jmp .Lext_ret_emit
.Lext_ret_i8:
    lea rdi, [ins_ext_ret_i8]
    jmp .Lext_ret_emit
.Lext_ret_i16:
    lea rdi, [ins_ext_ret_i16]
    jmp .Lext_ret_emit
.Lext_ret_i32:
    lea rdi, [ins_ext_ret_i32]
    jmp .Lext_ret_emit
.Lext_ret_i64:
    lea rdi, [ins_ext_ret_i64]
    jmp .Lext_ret_emit
.Lext_ret_bool:
    lea rdi, [ins_ext_ret_bool]
    jmp .Lext_ret_emit
.Lext_ret_f64:
    lea rdi, [ins_ext_ret_f64]
    jmp .Lext_ret_emit
.Lext_ret_str:
    lea rdi, [ins_ext_ret_str]
.Lext_ret_emit:
    call emit_cstr

    add rsp, 32
    pop r15
    pop r14
    jmp .Lp_call_user_done

.Lp_call_arg_err:
    lea rdi, [err_arg_count]
    call parse_error

.Lp_bi_argc:
    lea rdi, [ins_call_bi_argc]
    jmp .Lp_bi_emit0
.Lp_bi_thread_tid:
    lea rdi, [ins_call_bi_thread_tid]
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
.Lp_bi_mem_alloc:
    lea rdi, [ins_call_bi_mem_alloc]
    jmp .Lp_bi_emit1
.Lp_bi_str_ptr:
    lea rdi, [ins_call_bi_str_ptr]
    jmp .Lp_bi_emit1
.Lp_bi_mem_free:
    lea rdi, [ins_call_bi_mem_free]
    jmp .Lp_bi_emit1
.Lp_bi_atomic_load:
    lea rdi, [ins_call_bi_atomic_load]
    jmp .Lp_bi_emit1
.Lp_bi_thread_join:
    lea rdi, [ins_call_bi_thread_join]
    jmp .Lp_bi_emit1
.Lp_bi_thread_detach:
    lea rdi, [ins_call_bi_thread_detach]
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
.Lp_bi_mem_get_i64:
    lea rdi, [ins_call_bi_mem_get_i64]
    jmp .Lp_bi_emit2
.Lp_bi_mem_get_u8:
    lea rdi, [ins_call_bi_mem_get_u8]
    jmp .Lp_bi_emit2
.Lp_bi_mem_get_str:
    lea rdi, [ins_call_bi_mem_get_str]
    jmp .Lp_bi_emit2
.Lp_bi_buf_set_len:
    lea rdi, [ins_call_bi_buf_set_len]
    jmp .Lp_bi_emit2
.Lp_bi_net_accept_addr:
    lea rdi, [ins_call_bi_net_accept_addr]
    jmp .Lp_bi_emit2
.Lp_bi_atomic_store:
    lea rdi, [ins_call_bi_atomic_store]
    jmp .Lp_bi_emit2
.Lp_bi_atomic_add:
    lea rdi, [ins_call_bi_atomic_add]
    jmp .Lp_bi_emit2
.Lp_bi_futex_wait:
    lea rdi, [ins_call_bi_futex_wait]
    jmp .Lp_bi_emit2
.Lp_bi_futex_wake:
    lea rdi, [ins_call_bi_futex_wake]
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
.Lp_bi_mem_realloc:
    lea rdi, [ins_call_bi_mem_realloc]
    jmp .Lp_bi_emit3
.Lp_bi_mem_set_i64:
    lea rdi, [ins_call_bi_mem_set_i64]
    jmp .Lp_bi_emit3
.Lp_bi_mem_set_u8:
    lea rdi, [ins_call_bi_mem_set_u8]
    jmp .Lp_bi_emit3
.Lp_bi_mem_set_str:
    lea rdi, [ins_call_bi_mem_set_str]
    jmp .Lp_bi_emit3
.Lp_bi_mem_copy:
    lea rdi, [ins_call_bi_mem_copy]
    jmp .Lp_bi_emit3
.Lp_bi_buf_slice_to_str:
    lea rdi, [ins_call_bi_buf_slice_to_str]
    jmp .Lp_bi_emit3
.Lp_bi_atomic_cas:
    lea rdi, [ins_call_bi_atomic_cas]
    jmp .Lp_bi_emit3

.Lp_bi_dhaga_spawn:
    add rsp, 16
    call peek_tok
    cmp rax, TOK_IDENT
    jne .Lp_call_arg_err
    mov rdi, rdx
    mov rsi, rcx
    call fn_lookup
    test rax, rax
    jnz .Lp_ds_fn_ok
    lea rdi, [err_undef_fn]
    call parse_error
.Lp_ds_fn_ok:
    cmp qword ptr [rax + 72], 1
    jne .Lp_call_arg_err
    push rax
    call advance_tok
    mov rdi, TOK_COMMA
    lea rsi, [err_expect_comma]
    call expect_tok
    call parse_expr
    lea rdi, [ins_ds_mov_rsi_rax]
    call emit_cstr
    lea rdi, [ins_ds_lea_rdi_1]
    call emit_cstr
    pop rdi
    call emit_fn_label
    lea rdi, [ins_ds_lea_rdi_2]
    call emit_cstr
    mov rdi, TOK_RPAREN
    lea rsi, [err_expect_rparen]
    call expect_tok
    mov qword ptr [expr_type], 0
    ret

.Lp_bi_net_recvfrom:
    lea rdi, [ins_call_bi_net_recvfrom]
    jmp .Lp_bi_emit4
.Lp_bi_net_sendto:
    lea rdi, [ins_call_bi_net_sendto]
    jmp .Lp_bi_emit5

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
    mov r8, qword ptr [tokens_base]
    add r8, rax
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

.Lp_bi_emit4:
    cmp rbx, 4
    jne .Lp_call_arg_err
    call emit_cstr
    mov rdi, 4
    call emit_cleanup_args
    pop r13
    pop r12
    pop rbx
    ret

.Lp_bi_emit5:
    cmp rbx, 5
    jne .Lp_call_arg_err
    call emit_cstr
    mov rdi, 5
    call emit_cleanup_args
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
