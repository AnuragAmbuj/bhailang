.intel_syntax noprefix

.section .rodata
err_struct_dup:      .asciz "Semantic error: struct already defined\n"
err_struct_full:     .asciz "Compiler error: struct table full\n"
err_struct_too_big:  .asciz "Semantic error: struct exceeds 256 bytes\n"
err_struct_fields:   .asciz "Semantic error: too many struct fields\n"
err_struct_field_dup:.asciz "Semantic error: duplicate struct field\n"

.section .text

# struct_reset()
struct_reset:
    mov qword ptr [struct_count], 0
    ret

# struct_lookup(rdi: name_ptr, rsi: name_len) -> rax: struct_ptr or 0
struct_lookup:
    mov rdx, qword ptr [cur_module_id]
# struct_lookup_in_module(rdi: name_ptr, rsi: name_len, rdx: module_id) -> rax: struct_ptr or 0
struct_lookup_in_module:
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov r12, rdi
    mov r13, rsi
    mov r15, rdx
    xor r14, r14
.Lstl_loop:
    cmp r14, qword ptr [struct_count]
    jge .Lstl_none
    mov rax, r14
    imul rax, STRUCT_ENTRY_SIZE
    lea rbx, [struct_buf + rax]
    cmp qword ptr [rbx + 96], r15
    jne .Lstl_next
    mov rdi, rbx
    mov rsi, qword ptr [rbx + 64]
    mov rdx, r12
    mov rcx, r13
    call streq_len
    test rax, rax
    jnz .Lstl_found
.Lstl_next:
    inc r14
    jmp .Lstl_loop
.Lstl_found:
    mov rax, rbx
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lstl_none:
    xor rax, rax
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# struct_type_id(rdi: struct_ptr) -> rax: 0x1000 + index
struct_type_id:
    lea rax, [struct_buf]
    mov rcx, rdi
    sub rcx, rax
    mov rax, rcx
    xor rdx, rdx
    mov rcx, STRUCT_ENTRY_SIZE
    div rcx
    add rax, TYPE_STRUCT_BASE
    ret

# struct_ptr_for_id(rdi: type_id) -> rax: struct_ptr or 0
struct_ptr_for_id:
    cmp rdi, TYPE_STRUCT_BASE
    jl .Lspi_none
    mov rax, rdi
    sub rax, TYPE_STRUCT_BASE
    cmp rax, qword ptr [struct_count]
    jge .Lspi_none
    imul rax, STRUCT_ENTRY_SIZE
    lea rax, [struct_buf + rax]
    ret
.Lspi_none:
    xor rax, rax
    ret

# struct_field_ptr(rdi: struct_ptr, rsi: field_index) -> rax: field_ptr
struct_field_ptr:
    lea rax, [struct_buf]
    mov rcx, rdi
    sub rcx, rax
    mov rax, rcx
    xor rdx, rdx
    mov rcx, STRUCT_ENTRY_SIZE
    div rcx
    imul rax, MAX_FIELDS
    add rax, rsi
    imul rax, FIELD_ENTRY_SIZE
    lea rax, [struct_fields + rax]
    ret

# struct_find_field(rdi: struct_ptr, rsi: name_ptr, rdx: name_len) -> rax: field_ptr or 0
struct_find_field:
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    xor r15, r15
.Lsff_loop:
    cmp r15, qword ptr [r12 + 72]
    jge .Lsff_none
    mov rdi, r12
    mov rsi, r15
    call struct_field_ptr
    mov rbx, rax
    mov rdi, rbx
    mov rsi, qword ptr [rbx + 64]
    mov rdx, r13
    mov rcx, r14
    call streq_len
    test rax, rax
    jnz .Lsff_found
    inc r15
    jmp .Lsff_loop
.Lsff_found:
    mov rax, rbx
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lsff_none:
    xor rax, rax
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# struct_new_field_ptr(rdi: field_index) -> rax: pending struct's field slot
struct_new_field_ptr:
    mov rax, qword ptr [struct_count]
    imul rax, MAX_FIELDS
    add rax, rdi
    imul rax, FIELD_ENTRY_SIZE
    lea rax, [struct_fields + rax]
    ret

# struct_pending_find_field(rdi: name, rsi: len, rdx: field_count) -> rax: field_ptr or 0
struct_pending_find_field:
    push rbx
    push r12
    push r13
    push r14
    push r15
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    xor r15, r15
.Lspff_loop:
    cmp r15, r14
    jge .Lspff_none
    mov rdi, r15
    call struct_new_field_ptr
    mov rbx, rax
    mov rdi, rbx
    mov rsi, qword ptr [rbx + 64]
    mov rdx, r12
    mov rcx, r13
    call streq_len
    test rax, rax
    jnz .Lspff_found
    inc r15
    jmp .Lspff_loop
.Lspff_found:
    mov rax, rbx
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lspff_none:
    xor rax, rax
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret

# struct_add(rdi: name, rsi: len, rdx: field_count, rcx: size, r8: align) -> rax: struct_ptr
struct_add:
    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 16
    mov r12, rdi
    mov r13, rsi
    mov r14, rdx
    mov qword ptr [rsp], rcx
    mov r15, r8

    mov rax, qword ptr [struct_count]
    cmp rax, MAX_STRUCTS
    jge .Lsta_full
    imul rax, STRUCT_ENTRY_SIZE
    lea rbx, [struct_buf + rax]
    mov rdi, rbx
    mov rsi, r12
    mov rdx, r13
    call memcpy_bytes
    mov byte ptr [rbx + r13], 0
    mov qword ptr [rbx + 64], r13
    mov qword ptr [rbx + 72], r14
    mov rax, qword ptr [rsp]
    mov qword ptr [rbx + 80], rax
    mov qword ptr [rbx + 88], r15
    mov rax, qword ptr [cur_module_id]
    mov qword ptr [rbx + 96], rax
    inc qword ptr [struct_count]
    mov rax, rbx
    add rsp, 16
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    ret
.Lsta_full:
    lea rdi, [err_struct_full]
    call print_cstr_stderr
    mov rax, SYS_EXIT
    mov rdi, 1
    syscall

# type_size(rdi: type_id) -> rax: bytes (0 if invalid)
type_size:
    cmp rdi, TAG_I8
    je .Lts1
    cmp rdi, TAG_I16
    je .Lts2
    cmp rdi, TAG_I32
    je .Lts4
    cmp rdi, TAG_I64
    je .Lts8
    cmp rdi, TAG_F64
    je .Lts8
    cmp rdi, TAG_BOOL
    je .Lts1
    cmp rdi, TAG_STR
    je .Lts8
    cmp rdi, TYPE_STRUCT_BASE
    jl .Lts0
    cmp rdi, TYPE_PROTO_BASE
    jge .Lts_proto
    push rdi
    call struct_ptr_for_id
    pop rdi
    test rax, rax
    jz .Lts0
    mov rax, qword ptr [rax + 80]
    ret
.Lts_proto:
    push rdi
    call protocol_ptr_for_id
    pop rdi
    test rax, rax
    jz .Lts0
    mov rax, qword ptr [rax + 96]
    ret
.Lts1:
    mov rax, 1
    ret
.Lts2:
    mov rax, 2
    ret
.Lts4:
    mov rax, 4
    ret
.Lts8:
    mov rax, 8
    ret
.Lts0:
    xor rax, rax
    ret

# type_align(rdi: type_id) -> rax: alignment (capped at 8; 0 if invalid)
type_align:
    push rdi
    call type_size
    test rax, rax
    jz .Lta0
    cmp rax, 8
    jle .Lta_done
    mov rax, 8
.Lta_done:
    pop rdi
    ret
.Lta0:
    pop rdi
    ret

# type_width(rdi: type_id) -> rax: storage width in a struct field
type_width:
    jmp type_size

# type_is_struct(rdi: type_id) -> rax: 1/0
type_is_struct:
    cmp rdi, TYPE_STRUCT_BASE
    jl .Ltis0
    cmp rdi, TYPE_PROTO_BASE
    jge .Ltis0
    mov rax, 1
    ret
.Ltis0:
    xor rax, rax
    ret

# type_is_protocol(rdi: type_id) -> rax: 1/0
type_is_protocol:
    cmp rdi, TYPE_PROTO_BASE
    jl .Ltip0
    mov rax, 1
    ret
.Ltip0:
    xor rax, rax
    ret

# type_runtime_tag(rdi: type_id) -> rax: runtime tag for a scalar field read
type_runtime_tag:
    mov rax, rdi
    ret
