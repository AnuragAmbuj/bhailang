.intel_syntax noprefix

.section .rodata
cg_rodata_hdr:  .asciz ".Lstr_"
cg_colon_nl:    .asciz ":\n"
cg_quad_pfx:    .asciz "    .quad "
cg_byte_pfx:    .asciz "    .byte "
cg_comma_sp:    .asciz ", "
cg_nl:          .asciz "\n"
cg_label_pfx:   .asciz ".L"
err_cg_full:    .asciz "Compiler error: output buffer overflow\n"

.section .text

# emit_to_cur_bytes(rdi: src, rsi: len)
emit_to_cur_bytes:
    push rbx
    mov rbx, qword ptr [emit_len_ptr]
    mov rax, qword ptr [rbx]
    mov rcx, rax
    add rcx, rsi
    cmp rcx, qword ptr [emit_max_size]
    jge .Lcg_overflow

    push rax
    mov rdx, rsi
    mov rsi, rdi
    mov rdi, qword ptr [emit_buf_ptr]
    add rdi, rax
    call memcpy_bytes
    pop rax
    add rax, rdx
    mov qword ptr [rbx], rax
    pop rbx
    ret
.Lcg_overflow:
    lea rdi, [err_cg_full]
    call print_cstr_stderr
    mov rax, SYS_EXIT
    mov rdi, 1
    syscall

# emit_cstr(rdi: cstr)
emit_cstr:
    push rdi
    call strlen_cstr
    mov rsi, rax
    pop rdi
    call emit_to_cur_bytes
    ret

# emit_line(rdi: cstr)
emit_line:
    call emit_cstr
    lea rdi, [cg_nl]
    call emit_cstr
    ret

# emit_int(rdi: signed_int)
emit_int:
    sub rsp, 32
    mov rsi, rsp
    call int_to_str
    mov rsi, rax
    mov rdi, rsp
    call emit_to_cur_bytes
    add rsp, 32
    ret

# emit_hex_u64(rdi: unsigned 64-bit value) -> emits "0x<hex>"
emit_hex_u64:
    sub rsp, 40
    lea rsi, [rsp + 39]
    mov rax, rdi
    xor rcx, rcx
    test rax, rax
    jnz .Leh_loop
    dec rsi
    mov byte ptr [rsi], '0'
    inc rcx
    jmp .Leh_prefix
.Leh_loop:
    mov rdx, rax
    and rdx, 15
    cmp rdx, 10
    jl .Leh_digit
    add rdx, 87               # 'a' - 10
    jmp .Leh_store
.Leh_digit:
    add rdx, 48               # '0'
.Leh_store:
    dec rsi
    mov byte ptr [rsi], dl
    inc rcx
    shr rax, 4
    jnz .Leh_loop
.Leh_prefix:
    dec rsi
    mov byte ptr [rsi], 'x'
    dec rsi
    mov byte ptr [rsi], '0'
    add rcx, 2
    mov rdi, rsi
    mov rsi, rcx
    call emit_to_cur_bytes
    add rsp, 40
    ret

# emit_label_ref(rdi: label_id) -> emits ".L<id>"
emit_label_ref:
    push rdi
    lea rdi, [cg_label_pfx]
    call emit_cstr
    pop rdi
    call emit_int
    ret

# emit_label_def(rdi: label_id) -> emits ".L<id>:\n"
emit_label_def:
    call emit_label_ref
    lea rdi, [cg_colon_nl]
    call emit_cstr
    ret

# new_label() -> rax: fresh label_id
new_label:
    mov rax, qword ptr [label_counter]
    inc qword ptr [label_counter]
    ret

# rodata_append_bytes(rdi: src, rsi: len)
rodata_append_bytes:
    mov rax, qword ptr [rodata_len]
    mov rcx, rax
    add rcx, rsi
    cmp rcx, RODATA_BUF_SIZE
    jge .Lcg_overflow
    push rax
    mov rdx, rsi
    mov rsi, rdi
    lea rdi, [rodata_buffer + rax]
    call memcpy_bytes
    pop rax
    add rax, rdx
    mov qword ptr [rodata_len], rax
    ret

rodata_append_cstr:
    push rdi
    call strlen_cstr
    mov rsi, rax
    pop rdi
    call rodata_append_bytes
    ret

rodata_append_int:
    sub rsp, 32
    mov rsi, rsp
    call int_to_str
    mov rsi, rax
    mov rdi, rsp
    call rodata_append_bytes
    add rsp, 32
    ret

# emit_rodata_str(rdi: raw_ptr, rsi: raw_len) -> rax: string_id
# Unescapes \n, \t, \r, \\, \", \' and emits:
# .Lstr_<id>:
#     .quad <unescaped_len>
#     .byte <b0>, <b1>, ..., 0
emit_rodata_str:
    push rbx
    push r12
    push r13
    push r14
    push r15

    mov r12, rdi              # raw_ptr
    mov r13, rsi              # raw_len
    mov r14, qword ptr [str_label_count]
    inc qword ptr [str_label_count]

    # First pass: compute unescaped length
    xor rbx, rbx              # i
    xor r15, r15              # unescaped_len
.Lers_len_loop:
    cmp rbx, r13
    jge .Lers_len_done
    mov al, byte ptr [r12 + rbx]
    cmp al, '\\'
    jne .Lers_len_norm
    lea rcx, [rbx + 1]
    cmp rcx, r13
    jge .Lers_len_norm
    add rbx, 2
    inc r15
    jmp .Lers_len_loop
.Lers_len_norm:
    inc rbx
    inc r15
    jmp .Lers_len_loop

.Lers_len_done:
    lea rdi, [cg_rodata_hdr]
    call rodata_append_cstr
    mov rdi, r14
    call rodata_append_int
    lea rdi, [cg_colon_nl]
    call rodata_append_cstr

    lea rdi, [cg_quad_pfx]
    call rodata_append_cstr
    mov rdi, r15
    call rodata_append_int
    lea rdi, [cg_nl]
    call rodata_append_cstr

    lea rdi, [cg_byte_pfx]
    call rodata_append_cstr

    xor rbx, rbx              # i
.Lers_emit_loop:
    cmp rbx, r13
    jge .Lers_emit_null
    mov al, byte ptr [r12 + rbx]
    cmp al, '\\'
    jne .Lers_emit_norm
    lea rcx, [rbx + 1]
    cmp rcx, r13
    jge .Lers_emit_norm
    mov al, byte ptr [r12 + rbx + 1]
    add rbx, 2
    cmp al, 'n'
    je .Lers_esc_n
    cmp al, 't'
    je .Lers_esc_t
    cmp al, 'r'
    je .Lers_esc_r
    cmp al, '0'
    je .Lers_esc_0
    jmp .Lers_emit_byte
.Lers_esc_n:
    mov al, 10
    jmp .Lers_emit_byte
.Lers_esc_t:
    mov al, 9
    jmp .Lers_emit_byte
.Lers_esc_r:
    mov al, 13
    jmp .Lers_emit_byte
.Lers_esc_0:
    xor al, al
    jmp .Lers_emit_byte
.Lers_emit_norm:
    inc rbx
.Lers_emit_byte:
    movzx rdi, al
    call rodata_append_int
    lea rdi, [cg_comma_sp]
    call rodata_append_cstr
    jmp .Lers_emit_loop

.Lers_emit_null:
    xor rdi, rdi
    call rodata_append_int
    lea rdi, [cg_nl]
    call rodata_append_cstr

    mov rax, r14
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
