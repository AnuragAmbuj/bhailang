.intel_syntax noprefix

.section .text

# write_fd(rdi: fd, rsi: buf, rdx: len) -> rax: bytes written or negative error
write_fd:
    mov rax, SYS_WRITE
    syscall
    ret

# print_cstr_stderr(rdi: cstr)
print_cstr_stderr:
    push rdi
    call strlen_cstr
    mov rdx, rax
    pop rsi
    mov rdi, STDERR
    call write_fd
    ret

# print_int_stderr(rdi: val)
print_int_stderr:
    sub rsp, 32
    mov rsi, rsp
    call int_to_str
    mov rdx, rax
    mov rsi, rsp
    mov rdi, STDERR
    call write_fd
    add rsp, 32
    ret

# read_entire_file(rdi: path_cstr, rsi: buf, rdx: max_size) -> rax: bytes_read (or -1 on error)
read_entire_file:
    push rbx
    push r12
    push r13
    push r14
    mov r12, rsi              # buf
    mov r13, rdx              # max_size

    # open(path, O_RDONLY, 0)
    mov rax, SYS_OPEN
    mov rsi, O_RDONLY
    xor rdx, rdx
    syscall
    cmp rax, 0
    jl .Lref_err
    mov rbx, rax              # fd

    # read loop
    xor r14, r14              # total read
.Lref_loop:
    mov rax, r13
    sub rax, r14
    cmp rax, 0
    jle .Lref_close
    mov rdx, rax
    lea rsi, [r12 + r14]
    mov rdi, rbx
    mov rax, SYS_READ
    syscall
    cmp rax, 0
    jl .Lref_close_err
    je .Lref_close
    add r14, rax
    jmp .Lref_loop

.Lref_close:
    mov rax, SYS_CLOSE
    mov rdi, rbx
    syscall
    mov rax, r14
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.Lref_close_err:
    mov rax, SYS_CLOSE
    mov rdi, rbx
    syscall
.Lref_err:
    mov rax, -1
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# write_entire_file(rdi: path_cstr, rsi: buf, rdx: len) -> rax: 0 on success, -1 on error
write_entire_file:
    push rbx
    push r12
    push r13
    push r14
    mov r12, rsi
    mov r13, rdx

    mov rax, SYS_OPEN
    mov rsi, (O_WRONLY | O_CREAT | O_TRUNC)
    mov rdx, 0644
    syscall
    cmp rax, 0
    jl .Lwef_err
    mov rbx, rax              # fd

    xor r14, r14
.Lwef_loop:
    cmp r14, r13
    jge .Lwef_ok
    mov rdi, rbx
    lea rsi, [r12 + r14]
    mov rdx, r13
    sub rdx, r14
    mov rax, SYS_WRITE
    syscall
    cmp rax, 0
    jle .Lwef_close_err
    add r14, rax
    jmp .Lwef_loop

.Lwef_ok:
    mov rax, SYS_CLOSE
    mov rdi, rbx
    syscall
    xor rax, rax
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

.Lwef_close_err:
    mov rax, SYS_CLOSE
    mov rdi, rbx
    syscall
.Lwef_err:
    mov rax, -1
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
