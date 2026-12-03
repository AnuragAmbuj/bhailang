.intel_syntax noprefix

.section .rodata
err_sym_dup:    .asciz "Semantic error: variable already declared in this scope\n"
err_sym_full:   .asciz "Compiler error: symbol table full\n"
err_scope_full: .asciz "Compiler error: scope stack overflow\n"
err_fn_dup:     .asciz "Semantic error: function already defined\n"
err_fn_full:    .asciz "Compiler error: function table full\n"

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
    mov rax, qword ptr [cur_stack_offset]
    add rax, 16
    mov qword ptr [cur_stack_offset], rax
    cmp rax, qword ptr [max_stack_offset]
    jle .Lsah_ok
    mov qword ptr [max_stack_offset], rax
.Lsah_ok:
    ret

# sym_add(rdi: name_ptr, rsi: name_len, rdx: var_type) -> rax: stack_offset (positive from rbp)
sym_add:
    push rbx
    push r12
    push r13
    push r14
    push r15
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

    mov rax, qword ptr [cur_stack_offset]
    add rax, 16
    mov qword ptr [cur_stack_offset], rax
    mov qword ptr [rbx + 72], rax
    mov qword ptr [rbx + 80], r15
    mov r8, qword ptr [cur_region_id]
    mov qword ptr [rbx + 88], r8
    mov qword ptr [rbx + 96], 0

    cmp rax, qword ptr [max_stack_offset]
    jle .Lsa_max_ok
    mov qword ptr [max_stack_offset], rax
.Lsa_max_ok:
    inc qword ptr [sym_count]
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

# sym_add_param(rdi: name_ptr, rsi: name_len, rdx: rbp_offset_signed)
sym_add_param:
    push rbx
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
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
    mov qword ptr [rbx + 80], 0
    mov qword ptr [rbx + 88], 0
    mov qword ptr [rbx + 96], 0
    inc qword ptr [sym_count]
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
    jl .Lslf_not_found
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

# fn_add(rdi: name_ptr, rsi: name_len, rdx: param_count)
fn_add:
    push rbx
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    cmp r13, 63
    jle .Lfa_len_ok
    mov r13, 63
.Lfa_len_ok:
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
    inc qword ptr [user_fn_count]
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lfa_full:
    lea rdi, [err_fn_full]
    call print_cstr_stderr
    mov rax, SYS_EXIT
    mov rdi, 1
    syscall

# fn_lookup(rdi: name_ptr, rsi: name_len) -> rax: 1 if found (rdx: param_count), 0 otherwise
fn_lookup:
    push rbx
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    xor r14, r14
.Lfl_loop:
    cmp r14, qword ptr [user_fn_count]
    jge .Lfl_not_found
    mov rax, r14
    imul rax, USER_FN_SIZE
    lea rbx, [user_fn_buf + rax]
    mov rdi, rbx
    mov rsi, qword ptr [rbx + 64]
    mov rdx, r12
    mov rcx, r13
    call streq_len
    test rax, rax
    jnz .Lfl_found
    inc r14
    jmp .Lfl_loop
.Lfl_found:
    mov rax, 1
    mov rdx, qword ptr [rbx + 72]
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lfl_not_found:
    xor rax, rax
    xor rdx, rdx
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
