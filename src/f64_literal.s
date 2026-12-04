.intel_syntax noprefix

.section .rodata
f64_ten_const: .quad 0x4024000000000000      # 10.0

.section .text

# f64_parse_literal(rdi: raw_ptr, rsi: raw_len) -> rax: IEEE-754 bits,
#                                                   rdx: 0 on success, 1 on overflow
#
# The lexer has already validated the literal's shape. This routine keeps up to
# 18 significant decimal digits, ignores further digits, and applies the decimal
# exponent with x87 extended precision. Leading zeros are not significant.
# Underflow rounds to zero; overflow is reported to the caller as a compile
# error.
f64_parse_literal:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 80

    mov r13, rdi              # raw_ptr
    mov r14, rsi              # raw_len
    xor r12, r12              # index

    mov qword ptr [rsp + 0], 0    # mantissa
    mov qword ptr [rsp + 8], 0    # total significant digits
    mov qword ptr [rsp + 16], 0   # digits after the decimal point
    mov qword ptr [rsp + 24], 0   # explicit exponent value (capped)
    mov qword ptr [rsp + 32], 0   # exponent is negative
    mov qword ptr [rsp + 40], 0   # seen decimal point
    mov qword ptr [rsp + 48], 0   # scratch for fild/fstp
    mov qword ptr [rsp + 56], 0   # significant digit seen
    mov qword ptr [rsp + 64], 0   # significant digits kept

.Lf64_loop:
    cmp r12, r14
    jge .Lf64_parse_done
    movzx eax, byte ptr [r13 + r12]
    cmp al, '0'
    jl .Lf64_not_digit
    cmp al, '9'
    jg .Lf64_not_digit

    # Count every fractional digit, including leading and trailing zeros.
    cmp qword ptr [rsp + 40], 0
    je .Lf64_no_frac
    inc qword ptr [rsp + 16]
.Lf64_no_frac:

    movzx r15d, al
    sub r15d, '0'

    # Leading zeros do not count as significant digits.
    cmp qword ptr [rsp + 56], 0
    jne .Lf64_sig
    test r15d, r15d
    jz .Lf64_next_digit
.Lf64_sig:
    mov qword ptr [rsp + 56], 1
    inc qword ptr [rsp + 8]

    # Keep at most 18 significant digits.
    mov rbx, qword ptr [rsp + 64]
    cmp rbx, 18
    jge .Lf64_next_digit
    mov rax, qword ptr [rsp + 0]
    imul rax, rax, 10
    add rax, r15
    mov qword ptr [rsp + 0], rax
    inc qword ptr [rsp + 64]

.Lf64_next_digit:
    inc r12
    jmp .Lf64_loop

.Lf64_not_digit:
    cmp al, '.'
    je .Lf64_dot
    cmp al, 'e'
    je .Lf64_exp
    cmp al, 'E'
    je .Lf64_exp
    jmp .Lf64_parse_done

.Lf64_dot:
    mov qword ptr [rsp + 40], 1
    inc r12
    jmp .Lf64_loop

.Lf64_exp:
    inc r12                   # consume e/E
    cmp r12, r14
    jge .Lf64_parse_done
    movzx eax, byte ptr [r13 + r12]
    cmp al, '+'
    je .Lf64_exp_plus
    cmp al, '-'
    je .Lf64_exp_minus
    jmp .Lf64_exp_digits
.Lf64_exp_plus:
    inc r12
    jmp .Lf64_exp_digits
.Lf64_exp_minus:
    mov qword ptr [rsp + 32], 1
    inc r12

.Lf64_exp_digits:
    cmp r12, r14
    jge .Lf64_parse_done
    movzx eax, byte ptr [r13 + r12]
    cmp al, '0'
    jl .Lf64_parse_done
    cmp al, '9'
    jg .Lf64_parse_done
    sub eax, '0'
    mov rbx, qword ptr [rsp + 24]
    cmp rbx, 2000000
    jge .Lf64_exp_cap
    imul rbx, rbx, 10
    add rbx, rax
    cmp rbx, 2000000
    jle .Lf64_exp_store
    mov rbx, 2000000
.Lf64_exp_store:
    mov qword ptr [rsp + 24], rbx
    jmp .Lf64_exp_next
.Lf64_exp_cap:
    mov qword ptr [rsp + 24], 2000000
.Lf64_exp_next:
    inc r12
    jmp .Lf64_exp_digits

.Lf64_parse_done:
    mov rax, qword ptr [rsp + 8]   # total significant digits
    test rax, rax
    jz .Lf64_zero

    mov rbx, qword ptr [rsp + 64]  # significant digits kept
    mov rcx, qword ptr [rsp + 24]
    cmp qword ptr [rsp + 32], 0
    je .Lf64_exp_positive
    neg rcx
.Lf64_exp_positive:
    sub rcx, qword ptr [rsp + 16]
    mov rdx, rax
    sub rdx, rbx
    add rcx, rdx

    cmp rcx, 600
    jg .Lf64_overflow
    cmp rcx, -600
    jl .Lf64_zero

    mov rax, qword ptr [rsp + 0]
    mov qword ptr [rsp + 48], rax
    fninit
    fild qword ptr [rsp + 48]

    test rcx, rcx
    jz .Lf64_store
    js .Lf64_scale_down

.Lf64_scale_up:
    fmul qword ptr [f64_ten_const + rip]
    dec rcx
    jnz .Lf64_scale_up
    jmp .Lf64_store

.Lf64_scale_down:
    neg rcx
.Lf64_scale_down_loop:
    fdiv qword ptr [f64_ten_const + rip]
    dec rcx
    jnz .Lf64_scale_down_loop

.Lf64_store:
    fstp qword ptr [rsp + 48]
    mov rax, qword ptr [rsp + 48]

    # Reject a rounded result of infinity. Finite operations cannot produce NaN.
    mov rdx, rax
    movabs rcx, 0x7fffffffffffffff
    and rdx, rcx
    movabs rcx, 0x7ff0000000000000
    cmp rdx, rcx
    jae .Lf64_overflow

    xor rdx, rdx
    jmp .Lf64_done

.Lf64_zero:
    xor rax, rax
    xor rdx, rdx
    jmp .Lf64_done

.Lf64_overflow:
    xor rax, rax
    mov rdx, 1

.Lf64_done:
    add rsp, 80
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
