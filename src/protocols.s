.intel_syntax noprefix

.section .rodata
err_proto_dup:       .asciz "Semantic error: protocol already defined\n"
err_proto_full:      .asciz "Compiler error: protocol table full\n"
err_proto_nomethods: .asciz "Semantic error: protocol must declare at least one method\n"
err_proto_methoddup: .asciz "Semantic error: duplicate protocol method\n"
err_proto_methodmax: .asciz "Semantic error: too many protocol methods\n"
err_proto_unknown:   .asciz "Semantic error: unknown protocol\n"
err_proto_missing:   .asciz "Semantic error: struct does not implement protocol method\n"
err_proto_sig:       .asciz "Semantic error: method signature mismatch\n"
err_proto_order:     .asciz "Semantic error: protocol used before all implementors are defined\n"
err_proto_noimpl:    .asciz "Semantic error: protocol has no implementors at first use\n"
err_proto_payload:   .asciz "Semantic error: implementor exceeds protocol payload\n"
err_proto_toolarge:  .asciz "Semantic error: protocol payload exceeds 256 bytes\n"
err_proto_field:     .asciz "Semantic error: protocol fields are not supported\n"
err_proto_sigtype:   .asciz "Semantic error: protocol types are not allowed in protocol method signatures\n"
err_proto_implmax:   .asciz "Semantic error: too many implementors for protocol\n"
err_proto_nalla:     .asciz "Semantic error: protocol value cannot be nalla\n"
err_proto_nofn:      .asciz "Compiler error: protocol method has no function entry\n"

.section .text

# protocol_reset()
protocol_reset:
    mov qword ptr [protocol_count], 0
    ret

# protocol_lookup(rdi: name_ptr, rsi: name_len) -> rax: protocol_ptr or 0
protocol_lookup:
    push rbx
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi
    xor r14, r14
.Lptl_loop:
    cmp r14, qword ptr [protocol_count]
    jge .Lptl_none
    mov rax, r14
    imul rax, PROTO_ENTRY_SIZE
    lea rbx, [protocol_buf + rax]
    mov rax, qword ptr [cur_module_id]
    cmp qword ptr [rbx + 176], rax
    jne .Lptl_next
    mov rdi, rbx
    mov rsi, qword ptr [rbx + 64]
    mov rdx, r12
    mov rcx, r13
    call streq_len
    test rax, rax
    jnz .Lptl_found
.Lptl_next:
    inc r14
    jmp .Lptl_loop
.Lptl_found:
    mov rax, rbx
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lptl_none:
    xor rax, rax
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# protocol_type_id(rdi: protocol_ptr) -> rax: 0x2000 + index
protocol_type_id:
    lea rax, [protocol_buf]
    mov rcx, rdi
    sub rcx, rax
    mov rax, rcx
    xor rdx, rdx
    mov rcx, PROTO_ENTRY_SIZE
    div rcx
    add rax, TYPE_PROTO_BASE
    ret

# protocol_ptr_for_id(rdi: type_id) -> rax: protocol_ptr or 0
protocol_ptr_for_id:
    cmp rdi, TYPE_PROTO_BASE
    jl .Lptpi_none
    mov rax, rdi
    sub rax, TYPE_PROTO_BASE
    cmp rax, qword ptr [protocol_count]
    jge .Lptpi_none
    imul rax, PROTO_ENTRY_SIZE
    lea rax, [protocol_buf + rax]
    ret
.Lptpi_none:
    xor rax, rax
    ret

# protocol_method_entry(rdi: protocol_ptr, rsi: method_index) -> rax: entry_ptr
protocol_method_entry:
    lea rax, [protocol_buf]
    mov rcx, rdi
    sub rcx, rax
    mov rax, rcx
    xor rdx, rdx
    mov rcx, PROTO_ENTRY_SIZE
    div rcx
    imul rax, MAX_PROTO_METHODS
    add rax, rsi
    imul rax, PROTO_METHOD_SIZE
    lea rax, [protocol_methods + rax]
    ret

# protocol_method_lookup(rdi: protocol_ptr, rsi: name_ptr, rdx: name_len)
#   -> rax: method entry ptr, or 0
protocol_method_lookup:
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    xor r15, r15
.Lpml_loop:
    cmp r15, qword ptr [r12 + 72]
    jge .Lpml_none
    mov rdi, r12
    mov rsi, r15
    call protocol_method_entry
    mov rbx, rax
    mov rdi, rbx
    mov rsi, qword ptr [rbx + 64]
    mov rdx, r13
    mov rcx, r14
    call streq_len
    test rax, rax
    jnz .Lpml_found
    inc r15
    jmp .Lpml_loop
.Lpml_found:
    mov rax, rbx
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lpml_none:
    xor rax, rax
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# protocol_method_index(rdi: protocol_ptr, rsi: entry_ptr) -> rax: index
protocol_method_index:
    lea rax, [protocol_methods]
    mov rcx, rsi
    sub rcx, rax
    mov rax, rcx
    xor rdx, rdx
    mov rcx, PROTO_METHOD_SIZE
    div rcx
    xor rdx, rdx
    mov rcx, MAX_PROTO_METHODS
    div rcx
    mov rax, rdx
    ret

# protocol_add(rdi: name_ptr, rsi: name_len) -> rax: protocol_ptr
protocol_add:
    push rbx
    push r12
    push r13
    push r14
    mov r12, rdi
    mov r13, rsi

    mov rax, qword ptr [protocol_count]
    cmp rax, MAX_PROTOCOLS
    jge .Lpra_full
    imul rax, PROTO_ENTRY_SIZE
    lea rbx, [protocol_buf + rax]
    mov rdi, rbx
    mov rsi, r12
    mov rdx, r13
    call memcpy_bytes
    mov byte ptr [rbx + r13], 0
    mov qword ptr [rbx + 64], r13
    mov qword ptr [rbx + 72], 0
    mov qword ptr [rbx + 80], 0
    mov qword ptr [rbx + 88], 0
    mov qword ptr [rbx + 96], 0
    mov qword ptr [rbx + 104], 0
    mov rax, qword ptr [cur_module_id]
    mov qword ptr [rbx + 176], rax
    inc qword ptr [protocol_count]
    mov rax, rbx
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lpra_full:
    lea rdi, [err_proto_full]
    call print_cstr_stderr
    mov rax, SYS_EXIT
    mov rdi, 1
    syscall

# protocol_freeze(rdi: protocol_ptr, rdx: payload_size) -> rax: total size
# Records the frozen maximum payload and total value size (8 + payload).
protocol_freeze:
    mov qword ptr [rdi + 80], 1
    mov qword ptr [rdi + 88], rdx
    lea rax, [rdx + 8]
    mov qword ptr [rdi + 96], rax
    ret

# protocol_add_impl(rdi: protocol_ptr, rsi: struct_type_id) -> rax: 1/0
# Returns 1 on success, 0 if the protocol is already frozen (ordering error).
protocol_add_impl:
    push rbx
    push r12
    push r13
    mov rbx, rdi
    mov r12, rsi
    cmp qword ptr [rbx + 80], 0
    jne .Lpai_frozen
    # Deduplicate: the same struct may not register twice.
    xor r13, r13
.Lpai_dup_loop:
    cmp r13, qword ptr [rbx + 104]
    jge .Lpai_append
    mov rax, r13
    shl rax, 3
    lea rdx, [rbx + 112]
    cmp qword ptr [rdx + rax], r12
    je .Lpai_ok
    inc r13
    jmp .Lpai_dup_loop
.Lpai_append:
    mov rax, qword ptr [rbx + 104]
    cmp rax, MAX_PROTO_IMPLS
    jge .Lpai_full
    mov rcx, rax
    shl rcx, 3
    lea rdx, [rbx + 112]
    mov qword ptr [rdx + rcx], r12
    inc rax
    mov qword ptr [rbx + 104], rax
.Lpai_ok:
    mov rax, 1
    pop r13
    pop r12
    pop rbx
    ret
.Lpai_full:
    lea rdi, [err_proto_implmax]
    call parse_error
.Lpai_frozen:
    xor rax, rax
    pop r13
    pop r12
    pop rbx
    ret

# protocol_impl_index(rdi: protocol_ptr, rsi: struct_type_id) -> rax: index or -1
protocol_impl_index:
    push rbx
    push r12
    push r13
    mov rbx, rdi
    mov r12, rsi
    xor r13, r13
.Lpii_loop:
    cmp r13, qword ptr [rbx + 104]
    jge .Lpii_none
    mov rax, r13
    shl rax, 3
    lea rdx, [rbx + 112]
    cmp qword ptr [rdx + rax], r12
    je .Lpii_found
    inc r13
    jmp .Lpii_loop
.Lpii_found:
    mov rax, r13
    pop r13
    pop r12
    pop rbx
    ret
.Lpii_none:
    mov rax, -1
    pop r13
    pop r12
    pop rbx
    ret

# type_is_aggregate(rdi: type_id) -> rax: 1 if struct or protocol
type_is_aggregate:
    cmp rdi, TYPE_STRUCT_BASE
    jge .Ltag_yes
    xor rax, rax
    ret
.Ltag_yes:
    mov rax, 1
    ret
