.intel_syntax noprefix

.section .text

# strlen_cstr(rdi: cstr) -> rax: length
strlen_cstr:
    xor rax, rax
.Lstrlen_loop:
    cmp byte ptr [rdi + rax], 0
    je .Lstrlen_done
    inc rax
    jmp .Lstrlen_loop
.Lstrlen_done:
    ret

# strcmp_cstr(rdi: s1, rsi: s2) -> rax: 1 if equal, 0 otherwise
strcmp_cstr:
    xor rcx, rcx
.Lstrcmp_loop:
    mov al, byte ptr [rdi + rcx]
    mov dl, byte ptr [rsi + rcx]
    cmp al, dl
    jne .Lstrcmp_ne
    test al, al
    jz .Lstrcmp_eq
    inc rcx
    jmp .Lstrcmp_loop
.Lstrcmp_eq:
    mov rax, 1
    ret
.Lstrcmp_ne:
    xor rax, rax
    ret

# streq_len(rdi: s1, rsi: len1, rdx: s2, rcx: len2) -> rax: 1 if equal, 0 otherwise
streq_len:
    cmp rsi, rcx
    jne .Lstreq_ne
    xor r8, r8
.Lstreq_loop:
    cmp r8, rsi
    jge .Lstreq_eq
    mov al, byte ptr [rdi + r8]
    cmp al, byte ptr [rdx + r8]
    jne .Lstreq_ne
    inc r8
    jmp .Lstreq_loop
.Lstreq_eq:
    mov rax, 1
    ret
.Lstreq_ne:
    xor rax, rax
    ret

# memcpy_bytes(rdi: dst, rsi: src, rdx: len)
memcpy_bytes:
    xor rcx, rcx
.Lmemcpy_loop:
    cmp rcx, rdx
    jge .Lmemcpy_done
    mov al, byte ptr [rsi + rcx]
    mov byte ptr [rdi + rcx], al
    inc rcx
    jmp .Lmemcpy_loop
.Lmemcpy_done:
    ret

# int_to_str(rdi: signed_int, rsi: buf) -> rax: length written (no null terminator)
int_to_str:
    push rbx
    push r12
    mov rax, rdi
    mov r12, rsi
    xor rcx, rcx

    cmp rax, 0
    jge .Lits_pos
    mov byte ptr [r12], '-'
    inc r12
    neg rax
.Lits_pos:
    mov rbx, 10
.Lits_div_loop:
    xor rdx, rdx
    div rbx
    add dl, '0'
    push rdx
    inc rcx
    test rax, rax
    jnz .Lits_div_loop

    mov rax, rcx
    cmp r12, rsi
    je .Lits_pop_loop
    inc rax                   # include '-' in returned length
.Lits_pop_loop:
    pop rdx
    mov byte ptr [r12], dl
    inc r12
    dec rcx
    jnz .Lits_pop_loop

    pop r12
    pop rbx
    ret
