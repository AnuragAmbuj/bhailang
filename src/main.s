.intel_syntax noprefix

.include "src/constants.s"

.section .bss
.align 16
src_buffer:         .skip SRC_BUF_SIZE
src_len:            .quad 0

.align 16
tokens_buf:         .skip (MAX_TOKENS * TOKEN_SIZE)
tok_count:          .quad 0
cur_tok_idx:        .quad 0
cur_line:           .quad 0
tokens_base:        .quad 0
cur_token_buf:      .quad 0

.align 16
module_tokens_buf:  .skip (MAX_TOKENS * TOKEN_SIZE)
module_imports:     .skip (MAX_IMPORTS * 8)
module_import_count:.quad 0
cur_module_id:      .quad 0

.align 16
out_buffer:         .skip OUT_BUF_SIZE
out_len:            .quad 0

.align 16
fn_body_buf:        .skip OUT_BUF_SIZE
fn_body_len:        .quad 0

.align 16
rodata_buffer:      .skip RODATA_BUF_SIZE
rodata_len:         .quad 0
str_label_count:    .quad 0
label_counter:      .quad 0

emit_buf_ptr:       .quad 0
emit_len_ptr:       .quad 0
emit_max_size:      .quad 0

.align 16
symtab_buf:         .skip (MAX_SYMBOLS * SYMBOL_SIZE)
sym_count:          .quad 0
cur_stack_offset:   .quad 0
max_stack_offset:   .quad 0

.align 16
globals_bss_buf:    .skip GLOBALS_BSS_BUF_SIZE
globals_bss_len:    .quad 0
next_global_id:     .quad 0
.align 16
global_symtab_buf:  .skip (MAX_SYMBOLS * SYMBOL_SIZE)
global_sym_count:   .quad 0

.align 16
saved_symtab_buf:   .skip (MAX_SYMBOLS * SYMBOL_SIZE)
.align 16
user_fn_buf:        .skip (MAX_USER_FNS * USER_FN_SIZE)
user_fn_count:      .quad 0
fn_params_buf:      .skip (MAX_PARAMS * 16)
fn_param_types_buf: .skip (MAX_PARAMS * 8)
fn_param_arg_offs:  .skip (MAX_PARAMS * 8)
fn_param_local_offs:.skip (MAX_PARAMS * 8)
tmp_fn_ret_type:    .quad 0
tmp_fn_recv_type:   .quad 0
in_function:        .quad 0

.align 16
struct_buf:         .skip (MAX_STRUCTS * STRUCT_ENTRY_SIZE)
struct_count:       .quad 0
struct_fields:      .skip (MAX_STRUCTS * MAX_FIELDS * FIELD_ENTRY_SIZE)
.align 16
protocol_buf:       .skip (MAX_PROTOCOLS * PROTO_ENTRY_SIZE)
protocol_count:     .quad 0
protocol_methods:   .skip (MAX_PROTOCOLS * MAX_PROTO_METHODS * PROTO_METHOD_SIZE)
.align 16
helper_fns_buf:     .skip OUT_BUF_SIZE
helper_fns_len:     .quad 0

.align 16
cur_struct_id:      .quad 0
khud_off:           .quad 0
in_method:          .quad 0
cur_fn_ret_type:    .quad 0
cur_fn_ret_size:    .quad 0
cur_fn_ret_ptr_off: .quad 0
cur_fn_param_count: .quad 0
cur_fn_ptr:         .quad 0
expr_type:          .quad 0
arg_types_buf:      .skip (MAX_PARAMS * 8)
arg_count:          .quad 0
parse_call_depth:   .quad 0
parse_saved_rbx:    .skip (64 * 8)

.align 16
all_fns_buf:        .skip OUT_BUF_SIZE
all_fns_len:        .quad 0
.align 16
single_fn_buf:      .skip OUT_BUF_SIZE
single_fn_len:      .quad 0

.align 16
scope_stack:        .skip (MAX_SCOPES * 16)
scope_depth:        .quad 0

.align 16
region_stack:       .skip (MAX_REGIONS * 32) # region_id(8), arena_off(8), prev_off(8), loop_depth(8)
region_depth:       .quad 0
next_region_id:     .quad 0
cur_region_id:      .quad 0
last_call_arg_tok:  .quad 0
tmp_call_fn:        .quad 0
tmp_call_ret_off:   .quad 0
tmp_recv_off:       .quad 0
tmp_proto_off:      .quad 0
tmp_proto_slot:     .quad 0
tmp_struct_type:    .quad 0
suppress_proto_use: .quad 0

.align 16
break_label_stack:    .skip (MAX_LOOP_DEPTH * 8)
continue_label_stack: .skip (MAX_LOOP_DEPTH * 8)
loop_depth:           .quad 0

# CLI options
cli_input_path:     .quad 0
cli_output_path:    .quad 0
cli_emit_asm:       .quad 0
cli_envp:           .quad 0
cli_ld_args:        .skip (32 * 8)
cli_ld_argc:        .quad 0
ld_argv_buf:        .skip (40 * 8)
used_extern_c:      .quad 0
tmp_asm_path:       .skip 64
tmp_obj_path:       .skip 64

.section .rodata
default_out_bin:    .asciz "a.out"
default_out_asm:    .asciz "out.s"
opt_o:              .asciz "-o"
opt_S:              .asciz "-S"
tmp_prefix:         .asciz ".__bhaic_tmp_"
path_as:            .asciz "/usr/bin/as"
path_ld:            .asciz "/usr/bin/ld"

hdr_intel:          .asciz ".intel_syntax noprefix\n\n.section .rodata\n"
hdr_bss:            .asciz "\n.section .bss\n.align 16\n"
hdr_main:           .asciz "\nmain:\n    push rbp\n    mov rbp, rsp\n    sub rsp, "
hdr_main_end:       .asciz "\n"
ftr_main:           .asciz "    xor rax, rax\n    mov rsp, rbp\n    pop rbp\n    ret\n"

err_usage:          .asciz "Usage: bhaic <input.bhai> [-o <output>] [-S]\n"
err_open_in:        .asciz "Error: failed to read input file\n"
err_write_out:      .asciz "Error: failed to write output file\n"
err_as_fail:        .asciz "Error: assembler (/usr/bin/as) failed\n"
err_ld_fail:        .asciz "Error: linker (/usr/bin/ld) failed\n"

.section .text
.include "src/strings.s"
.include "src/io.s"
.include "src/codegen.s"
.include "src/f64_literal.s"
.include "src/symtab.s"
.include "src/structs.s"
.include "src/protocols.s"
.include "src/modules.s"
.include "src/lexer.s"
.include "src/parser.s"
.include "src/runtime_emit.s"

.section .text

# run_tool(rdi: exe_path, rsi: argv_ptr, rdx: envp) -> rax: exit_status (0 on success)
run_tool:
    push rbx
    push r12
    push r13
    mov rbx, rdi
    mov r12, rsi
    mov r13, rdx

    mov rax, SYS_FORK
    syscall
    cmp rax, 0
    jl .Lrt_err
    je .Lrt_child

    # Parent: wait4(pid, &status, 0, 0)
    sub rsp, 16
    mov rdi, rax
    mov rsi, rsp
    xor rdx, rdx
    xor r10, r10
    mov rax, SYS_WAIT4
    syscall
    mov eax, dword ptr [rsp]
    add rsp, 16
    # WIFEXITED(status): (status & 0x7f) == 0, WEXITSTATUS: (status >> 8) & 0xff
    mov ecx, eax
    and ecx, 0x7f
    jnz .Lrt_err
    shr eax, 8
    and eax, 0xff
    pop r13
    pop r12
    pop rbx
    ret

.Lrt_child:
    mov rax, SYS_EXECVE
    mov rdi, rbx
    mov rsi, r12
    mov rdx, r13
    syscall
    mov rax, SYS_EXIT
    mov rdi, 127
    syscall

.Lrt_err:
    mov rax, 1
    pop r13
    pop r12
    pop rbx
    ret

.global _start
_start:
    # Stack at _start: [argc, argv[0], ..., NULL, envp[0], ..., NULL]
    mov r12, qword ptr [rsp]        # argc
    lea r13, [rsp + 8]              # argv
    lea r14, [r13 + r12 * 8 + 8]    # envp
    mov qword ptr [cli_envp], r14

    # Build PID-scoped temp paths: .__bhaic_tmp_<pid>.s and .__bhaic_tmp_<pid>.o
    mov rax, SYS_GETPID
    syscall
    mov r15, rax

    lea rdi, [tmp_asm_path]
    lea rsi, [tmp_prefix]
    mov rdx, 13
    call memcpy_bytes
    mov rdi, r15
    lea rsi, [tmp_asm_path + 13]
    call int_to_str
    mov byte ptr [tmp_asm_path + 13 + rax], '.'
    mov byte ptr [tmp_asm_path + 14 + rax], 's'
    mov byte ptr [tmp_asm_path + 15 + rax], 0

    lea rdi, [tmp_obj_path]
    lea rsi, [tmp_prefix]
    mov rdx, 13
    call memcpy_bytes
    mov rdi, r15
    lea rsi, [tmp_obj_path + 13]
    call int_to_str
    mov byte ptr [tmp_obj_path + 13 + rax], '.'
    mov byte ptr [tmp_obj_path + 14 + rax], 'o'
    mov byte ptr [tmp_obj_path + 15 + rax], 0

    cmp r12, 2
    jl .Lusage

    mov qword ptr [cli_input_path], 0
    mov qword ptr [cli_output_path], 0
    mov qword ptr [cli_emit_asm], 0
    mov qword ptr [cli_ld_argc], 0

    mov rbx, 1
.Lcli_loop:
    cmp rbx, r12
    jge .Lcli_done
    mov r15, qword ptr [r13 + rbx * 8]

    mov rdi, r15
    lea rsi, [opt_S]
    call strcmp_cstr
    test rax, rax
    jnz .Lcli_opt_S

    mov rdi, r15
    lea rsi, [opt_o]
    call strcmp_cstr
    test rax, rax
    jnz .Lcli_opt_o

    # Check -L<dir> or -L <dir>, and -l<lib> or -l <lib>
    cmp byte ptr [r15], '-'
    jne .Lcli_chk_ext
    mov al, byte ptr [r15 + 1]
    cmp al, 'L'
    je .Lcli_opt_Ll
    cmp al, 'l'
    je .Lcli_opt_Ll
    jmp .Lcli_pos

.Lcli_opt_Ll:
    cmp byte ptr [r15 + 2], 0
    jne .Lcli_ld_push_one
    # Two-arg form: -L <dir> or -l <lib>
    mov rax, qword ptr [cli_ld_argc]
    cmp rax, 31
    jge .Lusage
    mov qword ptr [cli_ld_args + rax * 8], r15
    inc rax
    inc rbx
    cmp rbx, r12
    jge .Lusage
    mov r15, qword ptr [r13 + rbx * 8]
    mov qword ptr [cli_ld_args + rax * 8], r15
    inc rax
    mov qword ptr [cli_ld_argc], rax
    inc rbx
    jmp .Lcli_loop

.Lcli_chk_ext:
    mov rdi, r15
    call strlen_cstr
    cmp rax, 2
    jl .Lcli_pos
    cmp byte ptr [r15 + rax - 2], '.'
    jne .Lcli_pos
    mov cl, byte ptr [r15 + rax - 1]
    cmp cl, 'a'
    je .Lcli_ld_push_one
    cmp cl, 'o'
    je .Lcli_ld_push_one
    jmp .Lcli_pos

.Lcli_ld_push_one:
    mov rax, qword ptr [cli_ld_argc]
    cmp rax, 32
    jge .Lusage
    mov qword ptr [cli_ld_args + rax * 8], r15
    inc rax
    mov qword ptr [cli_ld_argc], rax
    inc rbx
    jmp .Lcli_loop

.Lcli_pos:
    # Positional input file
    mov qword ptr [cli_input_path], r15
    inc rbx
    jmp .Lcli_loop

.Lcli_opt_S:
    mov qword ptr [cli_emit_asm], 1
    inc rbx
    jmp .Lcli_loop

.Lcli_opt_o:
    inc rbx
    cmp rbx, r12
    jge .Lusage
    mov rax, qword ptr [r13 + rbx * 8]
    mov qword ptr [cli_output_path], rax
    inc rbx
    jmp .Lcli_loop

.Lcli_done:
    mov rdi, qword ptr [cli_input_path]
    test rdi, rdi
    jz .Lusage

    # Default output path if omitted
    cmp qword ptr [cli_output_path], 0
    jne .Lout_ok
    cmp qword ptr [cli_emit_asm], 1
    je .Lout_def_s
    lea rax, [default_out_bin]
    mov qword ptr [cli_output_path], rax
    jmp .Lout_ok
.Lout_def_s:
    lea rax, [default_out_asm]
    mov qword ptr [cli_output_path], rax

.Lout_ok:
    # Read source file
    mov rdi, qword ptr [cli_input_path]
    lea rsi, [src_buffer]
    mov rdx, SRC_BUF_SIZE
    call read_entire_file
    cmp rax, 0
    jl .Lerr_in
    mov qword ptr [src_len], rax

    # Tokenize
    call tokenize

    # Parse into fn_body_buf
    lea rax, [fn_body_buf]
    mov qword ptr [emit_buf_ptr], rax
    lea rax, [fn_body_len]
    mov qword ptr [emit_len_ptr], rax
    mov qword ptr [fn_body_len], 0
    mov qword ptr [emit_max_size], OUT_BUF_SIZE
    mov qword ptr [rodata_len], 0
    mov qword ptr [str_label_count], 0
    mov qword ptr [helper_fns_len], 0
    call parse_program

    # Assemble final .s into out_buffer
    lea rax, [out_buffer]
    mov qword ptr [emit_buf_ptr], rax
    lea rax, [out_len]
    mov qword ptr [emit_len_ptr], rax
    mov qword ptr [out_len], 0
    mov qword ptr [emit_max_size], OUT_BUF_SIZE

    lea rdi, [hdr_intel]
    call emit_cstr

    lea rdi, [rodata_buffer]
    mov rsi, qword ptr [rodata_len]
    call emit_to_cur_bytes

    cmp qword ptr [globals_bss_len], 0
    je .Lno_globals_bss
    lea rdi, [hdr_bss]
    call emit_cstr
    lea rdi, [globals_bss_buf]
    mov rsi, qword ptr [globals_bss_len]
    call emit_to_cur_bytes
.Lno_globals_bss:

    lea rdi, [runtime_asm_blob]
    mov rsi, runtime_asm_blob_len
    call emit_to_cur_bytes

    cmp qword ptr [used_extern_c], 1
    jne .Lno_extern_c_rt
    lea rdi, [extern_c_rt_blob]
    mov rsi, extern_c_rt_blob_len
    call emit_to_cur_bytes
.Lno_extern_c_rt:

    lea rdi, [all_fns_buf]
    mov rsi, qword ptr [all_fns_len]
    call emit_to_cur_bytes

    lea rdi, [helper_fns_buf]
    mov rsi, qword ptr [helper_fns_len]
    call emit_to_cur_bytes

    lea rdi, [hdr_main]
    call emit_cstr
    mov rdi, qword ptr [max_stack_offset]
    # Keep 16-byte stack alignment
    add rdi, 15
    and rdi, -16
    call emit_int
    lea rdi, [hdr_main_end]
    call emit_cstr

    lea rdi, [fn_body_buf]
    mov rsi, qword ptr [fn_body_len]
    call emit_to_cur_bytes

    lea rdi, [ftr_main]
    call emit_cstr

    # If -S, write directly to cli_output_path
    cmp qword ptr [cli_emit_asm], 1
    jne .Lassemble_and_link

    mov rdi, qword ptr [cli_output_path]
    lea rsi, [out_buffer]
    mov rdx, qword ptr [out_len]
    call write_entire_file
    cmp rax, 0
    jl .Lerr_out
    jmp .Lexit_ok

.Lassemble_and_link:
    # Write tmp_asm_path
    lea rdi, [tmp_asm_path]
    lea rsi, [out_buffer]
    mov rdx, qword ptr [out_len]
    call write_entire_file
    cmp rax, 0
    jl .Lerr_out

    # Run /usr/bin/as .__bhaic_tmp.s -o .__bhaic_tmp.o
    sub rsp, 48
    lea rax, [path_as]
    mov qword ptr [rsp], rax
    lea rax, [tmp_asm_path]
    mov qword ptr [rsp + 8], rax
    lea rax, [opt_o]
    mov qword ptr [rsp + 16], rax
    lea rax, [tmp_obj_path]
    mov qword ptr [rsp + 24], rax
    mov qword ptr [rsp + 32], 0

    lea rdi, [path_as]
    mov rsi, rsp
    mov rdx, qword ptr [cli_envp]
    call run_tool
    add rsp, 48
    test rax, rax
    jnz .Lerr_as

    # Run /usr/bin/ld .__bhaic_tmp.o -o <cli_output_path> [extra ld args...]
    lea rbx, [ld_argv_buf]
    lea rax, [path_ld]
    mov qword ptr [rbx], rax
    lea rax, [tmp_obj_path]
    mov qword ptr [rbx + 8], rax
    lea rax, [opt_o]
    mov qword ptr [rbx + 16], rax
    mov rax, qword ptr [cli_output_path]
    mov qword ptr [rbx + 24], rax

    xor rcx, rcx
    mov rdx, qword ptr [cli_ld_argc]
.Lld_copy_args:
    cmp rcx, rdx
    jge .Lld_copy_done
    mov rax, qword ptr [cli_ld_args + rcx * 8]
    mov qword ptr [rbx + 32 + rcx * 8], rax
    inc rcx
    jmp .Lld_copy_args
.Lld_copy_done:
    mov qword ptr [rbx + 32 + rcx * 8], 0

    lea rdi, [path_ld]
    mov rsi, rbx
    mov rdx, qword ptr [cli_envp]
    call run_tool
    test rax, rax
    jnz .Lerr_ld

    # Cleanup temp files
    mov rax, SYS_UNLINK
    lea rdi, [tmp_asm_path]
    syscall
    mov rax, SYS_UNLINK
    lea rdi, [tmp_obj_path]
    syscall

.Lexit_ok:
    mov rax, SYS_EXIT
    xor rdi, rdi
    syscall

.Lusage:
    lea rdi, [err_usage]
    call print_cstr_stderr
    jmp .Lexit_err

.Lerr_in:
    lea rdi, [err_open_in]
    call print_cstr_stderr
    jmp .Lexit_err

.Lerr_out:
    lea rdi, [err_write_out]
    call print_cstr_stderr
    jmp .Lexit_err

.Lerr_as:
    mov rax, SYS_UNLINK
    lea rdi, [tmp_asm_path]
    syscall
    lea rdi, [err_as_fail]
    call print_cstr_stderr
    jmp .Lexit_err

.Lerr_ld:
    mov rax, SYS_UNLINK
    lea rdi, [tmp_asm_path]
    syscall
    mov rax, SYS_UNLINK
    lea rdi, [tmp_obj_path]
    syscall
    lea rdi, [err_ld_fail]
    call print_cstr_stderr

.Lexit_err:
    mov rax, SYS_EXIT
    mov rdi, 1
    syscall
