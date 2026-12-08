.intel_syntax noprefix

.section .rodata
err_sym_dup:    .asciz "Semantic error: variable already declared in this scope\n"
err_sym_full:   .asciz "Compiler error: symbol table full\n"
err_scope_full: .asciz "Compiler error: scope stack overflow\n"
err_fn_dup:     .asciz "Semantic error: function already defined\n"
err_fn_full:    .asciz "Compiler error: function table full\n"
ins_glob_pfx:   .asciz "__g_"
ins_glob_skip:  .asciz ": .skip "
ins_glob_nl:    .asciz "\n"

.section .text

sym_init:
    mov qword ptr [sym_count], 0
    mov qword ptr [cur_stack_offset], 0
    mov qword ptr [max_stack_offset], 0
    mov qword ptr [scope_depth], 0
    mov qword ptr [region_depth], 0
    mov qword ptr [cur_region_id], 0
    mov qword ptr [next_region_id], 1
    call scope_push
    ret

scope_push:
    mov rax, qword ptr [scope_depth]
    cmp rax, MAX_SCOPES
    jge .Lsp_full
    shl rax, 4
    lea rcx, [scope_stack + rax]
    mov rdx, qword ptr [sym_count]
    mov qword ptr [rcx], rdx
    mov rdx, qword ptr [cur_stack_offset]
    mov qword ptr [rcx + 8], rdx
    inc qword ptr [scope_depth]
    ret
.Lsp_full:
    lea rdi, [err_scope_full]
    call print_cstr_stderr
    mov rax, SYS_EXIT
    mov rdi, 1
    syscall

scope_pop:
    mov rax, qword ptr [scope_depth]
    test rax, rax
    jz .Lspop_done
    dec rax
    mov qword ptr [scope_depth], rax
    shl rax, 4
    lea rcx, [scope_stack + rax]
    mov rdx, qword ptr [rcx]
    mov qword ptr [sym_count], rdx
    mov rdx, qword ptr [rcx + 8]
    mov qword ptr [cur_stack_offset], rdx
.Lspop_done:
    ret

# sym_alloc_hidden() -> rax: 16-byte stack_offset (positive from rbp)
sym_alloc_hidden:
    mov rdi, 16
# sym_alloc_hidden_sized(rdi: size) -> rax: stack_offset (16-byte aligned reservation)
sym_alloc_hidden_sized:
    add rdi, 15
    and rdi, -16
    mov rax, qword ptr [cur_stack_offset]
    add rax, rdi
    mov qword ptr [cur_stack_offset], rax
    cmp rax, qword ptr [max_stack_offset]
    jle .Lsah_ok
    mov qword ptr [max_stack_offset], rax
.Lsah_ok:
    ret

# sym_add(rdi: name_ptr, rsi: name_len, rdx: var_type) -> rax: stack_offset
sym_add:
    mov rcx, 16
    jmp sym_add_sized

# sym_add_sized(rdi: name_ptr, rsi: name_len, rdx: var_type, rcx: size) -> rax: stack_offset
sym_add_sized:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 16
    mov qword ptr [rsp], rcx
    mov r12, rdi
    mov r13, rsi
    mov r15, rdx
    cmp r13, 63
    jle .Lsa_len_ok
    mov r13, 63
.Lsa_len_ok:

    mov rax, qword ptr [scope_depth]
    dec rax
    shl rax, 4
    lea rcx, [scope_stack + rax]
    mov r14, qword ptr [rcx]
    mov rbx, qword ptr [sym_count]
.Lsa_dup_loop:
    cmp r14, rbx
    jge .Lsa_no_dup
    mov rax, r14
    imul rax, SYMBOL_SIZE
    lea r8, [symtab_buf + rax]
    mov rdi, r8
    mov rsi, qword ptr [r8 + 64]
    mov rdx, r12
    mov rcx, r13
    call streq_len
    test rax, rax
    jnz .Lsa_dup_err
    inc r14
    jmp .Lsa_dup_loop

.Lsa_no_dup:
    mov rax, qword ptr [sym_count]
    cmp rax, MAX_SYMBOLS
    jge .Lsa_full
    imul rax, SYMBOL_SIZE
    lea rbx, [symtab_buf + rax]

    mov rdi, rbx
    mov rsi, r12
    mov rdx, r13
    call memcpy_bytes
    mov byte ptr [rbx + r13], 0
    mov qword ptr [rbx + 64], r13

    mov rdi, qword ptr [rsp]
    add rdi, 15
    and rdi, -16
    mov qword ptr [rbx + 80], r15
    mov r8, qword ptr [cur_region_id]
    mov qword ptr [rbx + 88], r8
    mov qword ptr [rbx + 96], 0
    mov qword ptr [rbx + 104], rdi
    mov qword ptr [rbx + 120], 0

    cmp qword ptr [in_function], 0
    jne .Lsa_local
    cmp qword ptr [scope_depth], 1
    jne .Lsa_local

    # Global variable: allocate in globals_bss_buf and record in global_symtab_buf
    mov qword ptr [rbx + 72], 0
    mov r14, qword ptr [next_global_id]
    inc qword ptr [next_global_id]
    mov qword ptr [rbx + 112], r14

    push qword ptr [emit_buf_ptr]
    push qword ptr [emit_len_ptr]
    push qword ptr [emit_max_size]
    push rdi
    lea rax, [globals_bss_buf]
    mov qword ptr [emit_buf_ptr], rax
    lea rax, [globals_bss_len]
    mov qword ptr [emit_len_ptr], rax
    mov qword ptr [emit_max_size], GLOBALS_BSS_BUF_SIZE

    lea rdi, [ins_glob_pfx]
    call emit_cstr
    mov rdi, r14
    call emit_int
    lea rdi, [ins_glob_skip]
    call emit_cstr
    pop rdi
    call emit_int
    lea rdi, [ins_glob_nl]
    call emit_cstr

    pop qword ptr [emit_max_size]
    pop qword ptr [emit_len_ptr]
    pop qword ptr [emit_buf_ptr]

    mov rax, qword ptr [global_sym_count]
    cmp rax, MAX_SYMBOLS
    jge .Lsa_full
    imul rax, SYMBOL_SIZE
    lea rdi, [global_symtab_buf + rax]
    mov rsi, rbx
    mov rdx, SYMBOL_SIZE
    call memcpy_bytes
    inc qword ptr [global_sym_count]

    inc qword ptr [sym_count]
    xor rax, rax
    mov rdx, r14
    jmp .Lsa_ret

.Lsa_local:
    mov rax, qword ptr [cur_stack_offset]
    add rax, rdi
    mov qword ptr [cur_stack_offset], rax
    mov qword ptr [rbx + 72], rax
    mov qword ptr [rbx + 112], -1
    cmp rax, qword ptr [max_stack_offset]
    jle .Lsa_max_ok
    mov qword ptr [max_stack_offset], rax
.Lsa_max_ok:
    inc qword ptr [sym_count]
    mov rdx, -1
.Lsa_ret:
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.Lsa_dup_err:
    lea rdi, [err_sym_dup]
    call print_cstr_stderr
    mov rax, SYS_EXIT
    mov rdi, 1
    syscall

.Lsa_full:
    lea rdi, [err_sym_full]
    call print_cstr_stderr
    mov rax, SYS_EXIT
    mov rdi, 1
    syscall

# sym_add_param(rdi: name_ptr, rsi: name_len, rdx: rbp_offset_signed, rcx: var_type)
sym_add_param:
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    mov r15, rcx
    cmp r13, 63
    jle .Lsap_len_ok
    mov r13, 63
.Lsap_len_ok:
    mov rax, qword ptr [sym_count]
    cmp rax, MAX_SYMBOLS
    jge .Lsa_full
    imul rax, SYMBOL_SIZE
    lea rbx, [symtab_buf + rax]
    mov rdi, rbx
    mov rsi, r12
    mov rdx, r13
    call memcpy_bytes
    mov byte ptr [rbx + r13], 0
    mov qword ptr [rbx + 64], r13
    mov qword ptr [rbx + 72], r14
    mov qword ptr [rbx + 80], r15
    mov qword ptr [rbx + 88], 0
    mov qword ptr [rbx + 96], 0
    mov qword ptr [rbx + 104], 16
    mov qword ptr [rbx + 112], -1
    mov qword ptr [rbx + 120], 0
    inc qword ptr [sym_count]
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# sym_lookup_full(rdi: name_ptr, rsi: name_len) -> rax: sym_ptr (0 if not found)
sym_lookup_full:
    push rbx
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    cmp r13, 63
    jle .Lslf_len_ok
    mov r13, 63
.Lslf_len_ok:
    mov r14, qword ptr [sym_count]
    dec r14
.Lslf_loop:
    cmp r14, 0
    jl .Lslf_not_in_local
    mov rax, r14
    imul rax, SYMBOL_SIZE
    lea rbx, [symtab_buf + rax]
    mov rdi, rbx
    mov rsi, qword ptr [rbx + 64]
    mov rdx, r12
    mov rcx, r13
    call streq_len
    test rax, rax
    jnz .Lslf_found
    dec r14
    jmp .Lslf_loop
.Lslf_not_in_local:
    cmp qword ptr [in_function], 0
    je .Lslf_not_found
    mov r14, qword ptr [global_sym_count]
    dec r14
.Lslf_glob_loop:
    cmp r14, 0
    jl .Lslf_not_found
    mov rax, r14
    imul rax, SYMBOL_SIZE
    lea rbx, [global_symtab_buf + rax]
    mov rdi, rbx
    mov rsi, qword ptr [rbx + 64]
    mov rdx, r12
    mov rcx, r13
    call streq_len
    test rax, rax
    jnz .Lslf_found
    dec r14
    jmp .Lslf_glob_loop
.Lslf_found:
    mov rax, rbx
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lslf_not_found:
    xor rax, rax
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# sym_lookup(rdi: name_ptr, rsi: name_len) -> rax: stack_offset (0 if not found), rdx: var_type
sym_lookup:
    call sym_lookup_full
    test rax, rax
    jz .Lsl_none
    mov rdx, qword ptr [rax + 80]
    mov rax, qword ptr [rax + 72]
    ret
.Lsl_none:
    xor rax, rax
    xor rdx, rdx
    ret

# sym_invalidate_region(rdi: region_id) -> marks all symbols in region_id as dead
sym_invalidate_region:
    test rdi, rdi
    jz .Lsir_done
    xor rcx, rcx
    mov rdx, qword ptr [sym_count]
.Lsir_loop:
    cmp rcx, rdx
    jge .Lsir_done
    mov rax, rcx
    imul rax, SYMBOL_SIZE
    lea r8, [symtab_buf + rax]
    cmp qword ptr [r8 + 88], rdi
    jne .Lsir_next
    mov qword ptr [r8 + 96], 1
.Lsir_next:
    inc rcx
    jmp .Lsir_loop
.Lsir_done:
    ret

# fn_add(rdi: name_ptr, rsi: name_len, rdx: param_count, rcx: ret_type, r8: recv_type)
# Parameter type ids are read from fn_param_types_buf.
fn_add:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 16
    mov qword ptr [rsp], rcx
    mov qword ptr [rsp + 8], r8
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    cmp r13, 63
    jle .Lfa_len_ok
    mov r13, 63
.Lfa_len_ok:

    # Reject duplicate (name, receiver).
    xor r15, r15
.Lfa_dup_loop:
    cmp r15, qword ptr [user_fn_count]
    jge .Lfa_dup_done
    mov rax, r15
    imul rax, USER_FN_SIZE
    lea rbx, [user_fn_buf + rax]
    mov rax, qword ptr [rbx + 216]
    cmp rax, qword ptr [rsp + 8]
    jne .Lfa_dup_next
    mov rax, qword ptr [cur_module_id]
    cmp qword ptr [rbx + 224], rax
    jne .Lfa_dup_next
    mov rdi, rbx
    mov rsi, qword ptr [rbx + 64]
    mov rdx, r12
    mov rcx, r13
    call streq_len
    test rax, rax
    jnz .Lfa_dup_err
.Lfa_dup_next:
    inc r15
    jmp .Lfa_dup_loop

.Lfa_dup_done:
    mov rax, qword ptr [user_fn_count]
    cmp rax, MAX_USER_FNS
    jge .Lfa_full
    imul rax, USER_FN_SIZE
    lea rbx, [user_fn_buf + rax]
    mov rdi, rbx
    mov rsi, r12
    mov rdx, r13
    call memcpy_bytes
    mov byte ptr [rbx + r13], 0
    mov qword ptr [rbx + 64], r13
    mov qword ptr [rbx + 72], r14
    mov rax, qword ptr [rsp]
    mov qword ptr [rbx + 80], rax
    mov rax, qword ptr [rsp + 8]
    mov qword ptr [rbx + 216], rax
    mov rax, qword ptr [cur_module_id]
    mov qword ptr [rbx + 224], rax
    mov qword ptr [rbx + 232], 0    # body_parsed = 0

    # Copy parameter types.
    xor rcx, rcx
.Lfa_pt_loop:
    cmp rcx, MAX_PARAMS
    jge .Lfa_pt_done
    mov rax, qword ptr [fn_param_types_buf + rcx * 8]
    mov qword ptr [rbx + 88 + rcx * 8], rax
    inc rcx
    jmp .Lfa_pt_loop
.Lfa_pt_done:
    inc qword ptr [user_fn_count]
    mov rax, rbx
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lfa_dup_err:
    lea rdi, [err_fn_dup]
    call print_cstr_stderr
    mov rax, SYS_EXIT
    mov rdi, 1
    syscall
.Lfa_full:
    lea rdi, [err_fn_full]
    call print_cstr_stderr
    mov rax, SYS_EXIT
    mov rdi, 1
    syscall

# fn_lookup(rdi: name_ptr, rsi: name_len) -> rax: fn_ptr or 0 (plain functions only)
fn_lookup:
    mov rdx, qword ptr [cur_module_id]
# fn_lookup_in_module(rdi: name_ptr, rsi: name_len, rdx: module_id) -> rax: fn_ptr or 0
fn_lookup_in_module:
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov r12, rdi
    mov r13, rsi
    mov r15, rdx
    xor r14, r14
.Lfl_loop:
    cmp r14, qword ptr [user_fn_count]
    jge .Lfl_not_found
    mov rax, r14
    imul rax, USER_FN_SIZE
    lea rbx, [user_fn_buf + rax]
    cmp qword ptr [rbx + 216], 0
    jne .Lfl_next
    cmp qword ptr [rbx + 224], r15
    jne .Lfl_next
    mov rdi, rbx
    mov rsi, qword ptr [rbx + 64]
    mov rdx, r12
    mov rcx, r13
    call streq_len
    test rax, rax
    jnz .Lfl_found
.Lfl_next:
    inc r14
    jmp .Lfl_loop
.Lfl_found:
    mov rax, rbx
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lfl_not_found:
    xor rax, rax
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# method_lookup(rdi: struct_type_id, rsi: name_ptr, rdx: name_len) -> rax: fn_ptr or 0
method_lookup:
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    xor r15, r15
.Lml_loop:
    cmp r15, qword ptr [user_fn_count]
    jge .Lml_not_found
    mov rax, r15
    imul rax, USER_FN_SIZE
    lea rbx, [user_fn_buf + rax]
    mov rax, qword ptr [rbx + 216]
    cmp rax, r12
    jne .Lml_next
    mov rdi, rbx
    mov rsi, qword ptr [rbx + 64]
    mov rdx, r13
    mov rcx, r14
    call streq_len
    test rax, rax
    jnz .Lml_found
.Lml_next:
    inc r15
    jmp .Lml_loop
.Lml_found:
    mov rax, rbx
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lml_not_found:
    xor rax, rax
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
