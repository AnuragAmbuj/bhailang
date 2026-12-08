.intel_syntax noprefix

# Embedded module sources. The descriptor table maps a module name to its
# source bytes. Module ids are 1-based; 0 means the user program.
.section .rodata
mod_io_name:        .ascii "io"
mod_io_src:         .incbin "lib/io.bhai"
mod_io_end:
mod_paath_name:     .ascii "paath"
mod_paath_src:      .incbin "lib/paath.bhai"
mod_paath_end:
mod_soochi_name:    .ascii "soochi"
mod_soochi_src:     .incbin "lib/soochi.bhai"
mod_soochi_end:
mod_katara_name:    .ascii "katara"
mod_katara_src:     .incbin "lib/katara.bhai"
mod_katara_end:
mod_naksha_name:    .ascii "naksha"
mod_naksha_src:     .incbin "lib/naksha.bhai"
mod_naksha_end:
mod_samuh_name:     .ascii "samuh"
mod_samuh_src:      .incbin "lib/samuh.bhai"
mod_samuh_end:
mod_jaal_name:      .ascii "jaal"
mod_jaal_src:       .incbin "lib/jaal.bhai"
mod_jaal_end:
mod_tcp_name:       .ascii "tcp"
mod_tcp_src:        .incbin "lib/tcp.bhai"
mod_tcp_end:
mod_udp_name:       .ascii "udp"
mod_udp_src:        .incbin "lib/udp.bhai"
mod_udp_end:
mod_prakriya_name:  .ascii "prakriya"
mod_prakriya_src:   .incbin "lib/prakriya.bhai"
mod_prakriya_end:
mod_dns_name:       .ascii "dns"
mod_dns_src:        .incbin "lib/dns.bhai"
mod_dns_end:
mod_tls_name:       .ascii "tls"
mod_tls_src:        .incbin "lib/tls.bhai"
mod_tls_end:
mod_json_name:      .ascii "json"
mod_json_src:       .incbin "lib/json.bhai"
mod_json_end:
mod_krypto_name:    .ascii "krypto"
mod_krypto_src:     .incbin "lib/krypto.bhai"
mod_krypto_end:
mod_dhaga_name:     .ascii "dhaga"
mod_dhaga_src:      .incbin "lib/dhaga.bhai"
mod_dhaga_end:

.align 8
module_table:
    .quad mod_io_name, 2, mod_io_src, mod_io_end - mod_io_src
    .quad mod_paath_name, 5, mod_paath_src, mod_paath_end - mod_paath_src
    .quad mod_soochi_name, 6, mod_soochi_src, mod_soochi_end - mod_soochi_src
    .quad mod_katara_name, 6, mod_katara_src, mod_katara_end - mod_katara_src
    .quad mod_naksha_name, 6, mod_naksha_src, mod_naksha_end - mod_naksha_src
    .quad mod_samuh_name, 5, mod_samuh_src, mod_samuh_end - mod_samuh_src
    .quad mod_jaal_name, 4, mod_jaal_src, mod_jaal_end - mod_jaal_src
    .quad mod_tcp_name, 3, mod_tcp_src, mod_tcp_end - mod_tcp_src
    .quad mod_udp_name, 3, mod_udp_src, mod_udp_end - mod_udp_src
    .quad mod_prakriya_name, 8, mod_prakriya_src, mod_prakriya_end - mod_prakriya_src
    .quad mod_dns_name, 3, mod_dns_src, mod_dns_end - mod_dns_src
    .quad mod_tls_name, 3, mod_tls_src, mod_tls_end - mod_tls_src
    .quad mod_json_name, 4, mod_json_src, mod_json_end - mod_json_src
    .quad mod_krypto_name, 6, mod_krypto_src, mod_krypto_end - mod_krypto_src
    .quad mod_dhaga_name, 5, mod_dhaga_src, mod_dhaga_end - mod_dhaga_src

err_expect_module_name: .asciz ": expected module name string\n"
err_import_order:       .asciz ": imports must appear immediately after 'hi bhai'\n"
err_module_collide:     .asciz ": module name conflicts with declaration\n"
err_module_decl_only:   .asciz ": module may contain declarations only\n"
err_module_imports:     .asciz ": modules may not import other modules\n"

err_unknown_module_1:   .asciz "Semantic error: unknown module \""
err_module_notimp_1:    .asciz "Semantic error: module \""
err_module_notimp_2:    .asciz "\" is not imported\n"
err_module_nomember_1:  .asciz "Semantic error: module \""
err_module_nomember_2:  .asciz "\" has no member \""
err_module_quote_nl:    .asciz "\"\n"

ins_mod_fn_prefix:      .asciz "__bhai_mod_"

.section .text

# print_bytes_stderr(rdi: ptr, rsi: len)
print_bytes_stderr:
    mov rdx, rsi
    mov rsi, rdi
    mov rdi, STDERR
    jmp write_fd

# module_desc_ptr(rdi: module_id) -> rax: descriptor ptr, or 0
module_desc_ptr:
    test rdi, rdi
    jz .Lmdp_none
    cmp rdi, MAX_MODULES
    jg .Lmdp_none
    dec rdi
    shl rdi, 5
    lea rax, [module_table + rdi]
    ret
.Lmdp_none:
    xor rax, rax
    ret

# module_lookup(rdi: name_ptr, rsi: name_len) -> rax: module_id or 0
module_lookup:
    push rbx
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    xor r14, r14
.Lmod_l_loop:
    cmp r14, MAX_MODULES
    jge .Lmod_l_none
    mov rax, r14
    shl rax, 5
    lea rbx, [module_table + rax]
    mov rdi, qword ptr [rbx]
    mov rsi, qword ptr [rbx + 8]
    mov rdx, r12
    mov rcx, r13
    call streq_len
    test rax, rax
    jnz .Lmod_l_found
    inc r14
    jmp .Lmod_l_loop
.Lmod_l_found:
    lea rax, [r14 + 1]
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lmod_l_none:
    xor rax, rax
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# module_is_imported(rdi: module_id) -> rax: 1/0
module_is_imported:
    mov rcx, qword ptr [module_import_count]
    xor rdx, rdx
.Lmii_loop:
    cmp rdx, rcx
    jge .Lmii_no
    mov rax, qword ptr [module_imports + rdx * 8]
    cmp rax, rdi
    je .Lmii_yes
    inc rdx
    jmp .Lmii_loop
.Lmii_yes:
    mov rax, 1
    ret
.Lmii_no:
    xor rax, rax
    ret

# module_add_import(rdi: module_id) - deduplicates, preserves import order.
module_add_import:
    push rbx
    push r12
    mov r12, rdi
    call module_is_imported
    test rax, rax
    jnz .Lmai_done
    mov rax, qword ptr [module_import_count]
    cmp rax, MAX_IMPORTS
    jge .Lmai_full
    mov qword ptr [module_imports + rax * 8], r12
    inc rax
    mov qword ptr [module_import_count], rax
.Lmai_done:
    pop r12
    pop rbx
    ret
.Lmai_full:
    lea rdi, [err_module_imports]
    call parse_error

# module_alias_conflict(rdi: name_ptr, rsi: name_len) -> rax: 1 if the name is
# an imported module alias. Module aliases only exist in the user program.
module_alias_conflict:
    cmp qword ptr [cur_module_id], 0
    jne .Lmac_no
    push rbx
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    xor r14, r14
.Lmac_loop:
    cmp r14, qword ptr [module_import_count]
    jge .Lmac_none
    mov rdi, qword ptr [module_imports + r14 * 8]
    call module_desc_ptr
    mov rbx, rax
    mov rdi, qword ptr [rbx]
    mov rsi, qword ptr [rbx + 8]
    mov rdx, r12
    mov rcx, r13
    call streq_len
    test rax, rax
    jnz .Lmac_yes
    inc r14
    jmp .Lmac_loop
.Lmac_yes:
    mov rax, 1
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lmac_none:
    xor rax, rax
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lmac_no:
    xor rax, rax
    ret

# module_name_is_private(rdi: name_ptr, rsi: name_len) -> rax: 1/0
module_name_is_private:
    test rsi, rsi
    jz .Lmnip_no
    cmp byte ptr [rdi], '_'
    je .Lmnip_yes
.Lmnip_no:
    xor rax, rax
    ret
.Lmnip_yes:
    mov rax, 1
    ret

# module_error_unknown_module(rdi: name_ptr, rsi: name_len)
module_error_unknown_module:
    push rbx
    mov rbx, rdi
    push rsi
    lea rdi, [err_unknown_module_1]
    call print_cstr_stderr
    pop rsi
    mov rdi, rbx
    call print_bytes_stderr
    lea rdi, [err_module_quote_nl]
    call print_cstr_stderr
    mov rax, SYS_EXIT
    mov rdi, 1
    syscall

# module_error_not_imported(rdi: module_id)
module_error_not_imported:
    push rbx
    mov rbx, rdi
    lea rdi, [err_module_notimp_1]
    call print_cstr_stderr
    mov rdi, rbx
    call module_desc_ptr
    mov rdi, qword ptr [rax]
    mov rsi, qword ptr [rax + 8]
    call print_bytes_stderr
    lea rdi, [err_module_notimp_2]
    call print_cstr_stderr
    mov rax, SYS_EXIT
    mov rdi, 1
    syscall

# module_error_no_member(rdi: module_id, rsi: member_ptr, rdx: member_len)
module_error_no_member:
    push rbx
    push r12
    push r13
    mov rbx, rdi
    mov r12, rsi
    mov r13, rdx
    lea rdi, [err_module_nomember_1]
    call print_cstr_stderr
    mov rdi, rbx
    call module_desc_ptr
    mov rdi, qword ptr [rax]
    mov rsi, qword ptr [rax + 8]
    call print_bytes_stderr
    lea rdi, [err_module_nomember_2]
    call print_cstr_stderr
    mov rdi, r12
    mov rsi, r13
    call print_bytes_stderr
    lea rdi, [err_module_quote_nl]
    call print_cstr_stderr
    mov rax, SYS_EXIT
    mov rdi, 1
    syscall

# module_require_imported(rdi: module_id)
module_require_imported:
    push rdi
    call module_is_imported
    pop rdi
    test rax, rax
    jz module_error_not_imported
    ret

# emit_module_prefix(rdi: module_id) - emits "__bhai_mod_<name>_"
emit_module_prefix:
    push rbx
    push r12
    mov rbx, rdi
    lea rdi, [ins_mod_fn_prefix]
    call emit_cstr
    mov rdi, rbx
    call module_desc_ptr
    mov r12, rax
    mov rdi, qword ptr [r12]
    mov rsi, qword ptr [r12 + 8]
    call emit_to_cur_bytes
    lea rdi, [cg_underscore]
    call emit_cstr
    pop r12
    pop rbx
    ret

# module_parse_imports() - parses leading `mangao bhai "name";` items.
module_parse_imports:
    push rbx
    push r12
    push r13
.Lmpi_loop:
    call peek_tok
    cmp rax, TOK_MANGAO_BHAI
    jne .Lmpi_done
    call advance_tok
    call peek_tok
    cmp rax, TOK_STR
    jne .Lmpi_name_err
    mov r12, rdx
    mov r13, rcx
    call advance_tok
    mov rdi, TOK_SEMICOLON
    lea rsi, [err_expect_semi]
    call expect_tok
    mov rdi, r12
    mov rsi, r13
    call module_lookup
    test rax, rax
    jz .Lmpi_unknown
    mov rdi, rax
    call module_add_import
    jmp .Lmpi_loop
.Lmpi_done:
    pop r13
    pop r12
    pop rbx
    ret
.Lmpi_unknown:
    mov rdi, r12
    mov rsi, r13
    call module_error_unknown_module
.Lmpi_name_err:
    lea rdi, [err_expect_module_name]
    call parse_error

# module_parse_one(rdi: module_id) - tokenizes and parses one embedded module.
module_parse_one:
    push rbx
    push r12
    push r13
    push r14

    mov r12, rdi
    mov rax, qword ptr [tokens_base]
    push rax
    mov rax, qword ptr [tok_count]
    push rax
    mov rax, qword ptr [cur_tok_idx]
    push rax
    mov rax, qword ptr [cur_module_id]
    push rax

    mov rdi, r12
    call module_desc_ptr
    mov r13, rax
    mov rdi, qword ptr [r13 + 16]
    mov rsi, qword ptr [r13 + 24]
    lea rdx, [module_tokens_buf]
    call tokenize_into

    lea rax, [module_tokens_buf]
    mov qword ptr [tokens_base], rax
    mov qword ptr [cur_tok_idx], 0
    mov qword ptr [cur_module_id], r12

    # Pass 1: register structs, protocols, and all module function signatures
.Lmpo_pass1_loop:
    call peek_tok
    cmp rax, TOK_EOF
    je .Lmpo_pass1_done
    cmp rax, TOK_DHANCHA_BHAI
    je .Lmpo_p1_struct
    cmp rax, TOK_NIYAM_BHAI
    je .Lmpo_p1_proto
    cmp rax, TOK_KAAM_BHAI
    je .Lmpo_p1_fn
    cmp rax, TOK_BAHAR_KAAM_BHAI
    je .Lmpo_p1_extern_fn
    cmp rax, TOK_MANGAO_BHAI
    je .Lmpo_import_err
    lea rdi, [err_module_decl_only]
    call parse_error

.Lmpo_p1_struct:
    call parse_struct_decl
    jmp .Lmpo_pass1_loop
.Lmpo_p1_proto:
    call parse_protocol_decl
    jmp .Lmpo_pass1_loop
.Lmpo_p1_fn:
    call pre_register_fn_sig
    jmp .Lmpo_pass1_loop
.Lmpo_p1_extern_fn:
    call parse_extern_fn_decl
    jmp .Lmpo_pass1_loop

.Lmpo_pass1_done:
    mov qword ptr [cur_tok_idx], 0

    # Pass 2: emit function bodies
.Lmpo_loop:
    call peek_tok
    cmp rax, TOK_EOF
    je .Lmpo_done
    cmp rax, TOK_DHANCHA_BHAI
    je .Lmpo_skip_decl
    cmp rax, TOK_NIYAM_BHAI
    je .Lmpo_skip_decl
    cmp rax, TOK_KAAM_BHAI
    je .Lmpo_fn
    cmp rax, TOK_BAHAR_KAAM_BHAI
    je .Lmpo_skip_extern
    cmp rax, TOK_MANGAO_BHAI
    je .Lmpo_import_err
    lea rdi, [err_module_decl_only]
    call parse_error

.Lmpo_skip_decl:
    call skip_to_and_skip_brace_block
    jmp .Lmpo_loop
.Lmpo_fn:
    call parse_fn_def
    jmp .Lmpo_loop
.Lmpo_skip_extern:
    call skip_extern_fn_decl
    jmp .Lmpo_loop
.Lmpo_import_err:
    lea rdi, [err_module_imports]
    call parse_error

.Lmpo_done:
    pop rax
    mov qword ptr [cur_module_id], rax
    pop rax
    mov qword ptr [cur_tok_idx], rax
    pop rax
    mov qword ptr [tok_count], rax
    pop rax
    mov qword ptr [tokens_base], rax

    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# module_parse_imported() - parses modules in import order.
module_parse_imported:
    push rbx
    push r12
    xor r12, r12
.Lmp_loop:
    cmp r12, qword ptr [module_import_count]
    jge .Lmp_done
    mov rdi, qword ptr [module_imports + r12 * 8]
    call module_parse_one
    inc r12
    jmp .Lmp_loop
.Lmp_done:
    pop r12
    pop rbx
    ret

.section .text
