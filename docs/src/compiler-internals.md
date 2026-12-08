# Compiler internals

> **New here?** Read [Big ideas, explained simply](concepts.html) first for the
> lexer → parser → codegen pipeline in plain language. This page is the detailed
> version for people who want to change the compiler.

`bhaic` is a single-pass, assembly-emitting compiler written in Intel-syntax
x86-64 assembly. It does not generate machine code directly: it produces
GNU-assembler source, appends a runtime support blob, and invokes the system
`as` and `ld`.

This page describes the pipeline, data structures, calling convention, and the
places to look when you want to extend the compiler.

## Pipeline

```text
 .bhai source
      │
      ▼
 read_entire_file          src_buffer (1 MiB)
      │
      ▼
 tokenize                  tokens_buf (65,536 × 32-byte tokens)
      │
      ▼
 parse_program             recursive descent
      ├── fn_body_buf       statements for main
      ├── all_fns_buf       emitted user functions
      └── rodata_buffer     string constants
      │
      ▼
 assemble final .s         header + rodata + runtime blob + functions + main
      │
      ├── -S ─────────────▶ output.s
      │
      ▼
 /usr/bin/as               .__bhaic_tmp.o
      │
      ▼
 /usr/bin/ld               output executable (static)
      │
      ▼
 unlink temporary files
```

The compiler uses raw Linux syscalls for file I/O, process creation, and
waiting. There is no C runtime, allocator, or libc.

## Source layout

| File | Responsibility |
|---|---|
| `src/main.s` | Entry point, CLI parsing, pipeline orchestration, assembler/linker invocation, buffers |
| `src/constants.s` | Syscall numbers, token types, tag values, buffer capacities |
| `src/strings.s` | String, memory, and integer-formatting helpers |
| `src/io.s` | File read/write and process helpers |
| `src/codegen.s` | Assembly and rodata emission helpers |
| `src/symtab.s` | Scope stack, symbol table, function table |
| `src/lexer.s` | Tokenizer and keyword recognition |
| `src/f64_literal.s` | Compile-time decimal-text to IEEE-754 binary64 conversion |
| `src/parser.s` | Recursive-descent parser and code emission |
| `src/structs.s` | Struct table, field lookup, layout, and type-size helpers |
| `src/protocols.s` | Protocol table, method lookup, payload freezing, and implementor tracking |
| `src/modules.s` | Embedded module descriptors (`lib/*.bhai`), import parsing, and prefix mangling |
| `src/runtime_emit.s` | Runtime support blob embedded into every output |

`main.s` `.include`s the other files, so the build is a single `as` invocation:

```bash
as src/main.s -o bhaic.o
ld bhaic.o -o bhaic
```

Because everything is included into one translation unit, labels share a
single namespace. Runtime labels use the `__bhai_`/`__rt_` prefixes; user
functions use `__bfn_`.

## Tokens

The lexer stores fixed-size tokens:

```text
+--------+------------------+--------+--------+
| type   | value or pointer | length | line   |
| 8      | 8                | 8      | 8      |
+--------+------------------+--------+--------+
```

- `type` is a `TOK_*` constant.
- `value` is the integer value for numeric literals, or a pointer into the
  source buffer for identifiers and strings.
- `length` is the byte length of identifiers and strings.
- `line` is the 1-based source line, used in diagnostics.

Keyword recognition is done by comparing the current word and, for multi-word
keywords, peeking ahead past whitespace and newlines. This is why `hi bhai`
and `nahi to bhai` can be split across lines.

Token types and capacities live in `src/constants.s`:

```text
TOK_EOF 0, TOK_INT 1, TOK_IDENT 2, TOK_STR 3, TOK_FLOAT 4
TOK_HI_BHAI 10 ... TOK_JAGAH_BHAI 29
TOK_I8 25 ... TOK_I64 28
TOK_PLUS 30 ... TOK_SHR 64
TOK_F64 65, TOK_F32 66, TOK_SACH 67, TOK_SHABD 68
TOK_KHUD 69, TOK_DHANCHA_BHAI 70, TOK_NIYAM_BHAI 71
TOK_MANGAO_BHAI 72, TOK_DOT 73
```

`TOK_FLOAT` stores a pointer to the literal text rather than a pre-parsed
value. The parser calls `f64_parse_literal` to turn the decimal text into
binary64 bits, which keeps the lexer independent of floating-point conversion.

## Parser and code generation

Parsing is recursive descent. Expression precedence is encoded as a chain of
functions, from lowest to highest:

```text
parse_expr → parse_or → parse_and → parse_bitor → parse_bitxor
           → parse_bitand → parse_eq → parse_rel → parse_shift
           → parse_add → parse_mul → parse_unary → parse_postfix
           → parse_primary
```

Each parse function emits assembly for the value it produced. The generated
code follows a **tag/payload pair** convention:

| Register | Meaning |
|---|---|
| `rax` | value tag |
| `rdx` | value payload |

For a binary operation, the left operand is saved on the stack, the right
operand is evaluated, and both are moved into the runtime call's argument
registers:

```text
rdi = left tag      rsi = left payload
rdx = right tag     rcx = right payload
```

Runtime functions return the result in `rax`/`rdx`.

### Statements

Statements are emitted directly into `fn_body_buf` (for `main`) or
`single_fn_buf` (for a function being parsed, later appended to
`all_fns_buf`). Labels are generated by `new_label` and are unique per
compilation.

Control flow uses ordinary conditional jumps to generated labels. `&&` and
`||` emit short-circuit branches. Loops push break/continue labels onto stacks
so nested `bas kar bhai` / `agla dekh bhai` bind correctly.

### Functions

A user function is emitted as:

```asm
__bfn_name:
    push rbp
    mov rbp, rsp
    sub rsp, <aligned frame size>
    ; body
    xor rax, rax
    xor rdx, rdx
    mov rsp, rbp
    pop rbp
    ret
```

Arguments are passed on the stack as 16-byte tag/payload pairs. The callee
maps parameters to positive `rbp` offsets; locals occupy 16-byte slots below
`rbp`. A function's maximum stack offset is tracked while parsing and used to
size the frame. Because parameters and locals are ordinary stack values,
recursion works naturally.

`main` is emitted like a function with its own `rbp` frame. The runtime
`_start` reads `argc`/`argv` from the initial stack, calls `main`, and exits
with status 0 if `main` returns.

### Static memory checks

The symbol table records each variable's `region_id` and an `is_dead` flag:

```text
name[64] | name_len | stack_offset | var_type | region_id | is_dead
```

- Entering `jagah bhai` allocates a new region id.
- `arena_free(identifier)` marks that identifier dead.
- Reads, writes, and indexed accesses check the dead flag.
- A direct `outer = inner;` assignment checks whether the right-hand region id
  is deeper than the left-hand one and rejects the escape.

See [Memory and arenas](memory-and-arenas.html#compile-time-safety-checks).

## Runtime values

The runtime is emitted into every program. It defines the tag constants:

| Tag | Type |
|---:|---|
| 0 | `nalla` |
| 1 | integer / `i64` |
| 2 | boolean |
| 3 | string |
| 4 | `i8` |
| 5 | `i16` |
| 6 | `i32` |
| 7 | buffer |
| 8 | arena |
| 9 | `f64` |
| 10 | `f32` (reserved) |
| 11 | struct / protocol reference (internal) |

An `f64` value stores its IEEE-754 bits directly in the payload, so floats are
never heap-allocated. The runtime converts integers and booleans to `f64` on
demand with `__rt_to_f64`, compares with `__rt_cmp_f64`, and formats with
`__rt_f64_to_str`.

Structs and protocol values use internal tag 11 and carry the address of the
value in the payload. A struct is laid out inline with no header. A protocol
value is `[dispatch-table pointer][payload]`, where the payload is a byte-for-byte
copy of the concrete struct. Protocol method calls load the table pointer and
perform one indirect call at `[table + 24 + slot * 8]`; table offset 0 holds the
concrete struct id, 8 the payload size, and 16 a promotion hook. Runtime helpers
`__bhai_mem_copy`, `__bhai_mem_zero`, `__bhai_proto_copy`,
`__bhai_proto_size`, and `__bhai_proto_promote` support boxing, copying, and
string promotion across arenas.

Runtime helpers include:

- value printing and conversion (`__bhai_print_val`, `__bhai_val_to_str`,
  `__rt_f64_to_str`),
- truthiness, arithmetic, bitwise, and comparison (`__bhai_add`,
  `__bhai_div`, ...),
- casts (`__bhai_cast_i8` ... `__bhai_cast_f64`, `__rt_f64_to_i64`),
- allocation (`__bhai_alloc`, `__bhai_arena_*`, `__bhai_promote`),
- strings and buffers (`__bhai_len`, `__bhai_buf_*`, `__bhai_index_*`),
- file, network, and syscall wrappers,
- `__bhai_die` for fatal runtime errors.

Runtime objects are described in [Memory and arenas](memory-and-arenas.html).

## String constants

String literals are emitted into `.rodata` with a length prefix and a NUL
terminator:

```asm
.Lstr_0:
    .quad 5
    .byte 72, 101, 108, 108, 111, 0
```

Escapes are unescaped at compile time. String labels are numbered per
compilation, and the rodata buffer is capped at 512 KiB.

## Assembling and linking

Unless `-S` is given, the compiler:

1. writes the generated assembly to `.__bhaic_tmp.s` in the current directory,
2. forks and executes `/usr/bin/as .__bhaic_tmp.s -o .__bhaic_tmp.o`,
3. forks and executes `/usr/bin/ld .__bhaic_tmp.o -o <output>`,
4. waits for each child and checks its exit status,
5. unlinks both temporary files.

The compiler passes its own environment to the child processes. Errors from
`as` or `ld` are printed by those tools; `bhaic` then prints a short summary
and exits with status 1.

Because the temporary names are fixed, concurrent compilations in the same
working directory collide. This is a property of the current implementation,
not of the language.

## Diagnostics

Lexer and parser errors are printed to stderr and exit with status 1:

```text
Lexer error on line 3: unterminated string literal
Syntax error on line 7: expected ';'
Syntax error on line 7: undefined variable
Syntax error on line 9: compile-time memory error: ...
```

The line number comes from the current token. The parser does not attempt
error recovery; it stops at the first error.

## Limits

The capacities are compile-time constants in `src/constants.s`:

| Constant | Value | Meaning |
|---|---:|---|
| `SRC_BUF_SIZE` | 1,048,576 | source bytes |
| `MAX_TOKENS` | 65,536 | token count |
| `OUT_BUF_SIZE` | 4,194,304 | generated assembly bytes |
| `RODATA_BUF_SIZE` | 524,288 | string constant bytes |
| `MAX_SYMBOLS` | 1,024 | locals in a scope/function |
| `MAX_USER_FNS` | 256 | functions |
| `MAX_PARAMS` | 16 | parameters per function |
| `MAX_STRUCTS` | 64 | struct types |
| `MAX_STRUCT_SIZE` | 256 | bytes per struct |
| `MAX_PROTOCOLS` | 32 | protocol types |
| `MAX_PROTO_METHODS` | 16 | methods per protocol |
| `MAX_PROTO_IMPLS` | 8 | implementors per protocol |
| `MAX_SCOPES` | 64 | nested lexical scopes |
| `MAX_REGIONS` | 64 | nested `jagah bhai` regions |
| `MAX_LOOP_DEPTH` | 64 | nested loops |
| `MAX_MODULES` | 9 | embedded standard library modules |

If a limit is exceeded, the compiler prints a specific error (for example
`loop nesting too deep` or `too many function parameters`) or exits during
lexing with `too many tokens`.

## Extending the compiler

### Adding a built-in

1. Add the name string(s) near the other `bi_*` / `hi_*` strings in
   `src/parser.s`.
2. Add an entry to `hinglish_bi_table` (name, length, arity, instruction
   snippet label) for a Hinglish alias.
3. Add the English dispatch branch and arity class (`.Lp_bi_emit0` through
   `.Lp_bi_emit3`, or a custom path for variadic calls) in the built-in
   dispatch section.
4. Add an `ins_call_bi_*` snippet and implement the runtime helper in
   `src/runtime_emit.s`.
5. Document it in [Built-ins](builtins.html) and add a test.

### Adding a statement or expression form

1. Add a token type in `src/constants.s`.
2. Teach the lexer to recognise it in `src/lexer.s`.
3. Add a parse branch in `src/parser.s` and emit the required assembly.
4. Add any runtime helper to `src/runtime_emit.s`.
5. Extend the grammar section of the [language reference](language-reference.html)
   and add positive and negative tests.

### Adding a value type

A new type needs:

- a tag constant,
- a runtime representation,
- printing and truthiness rules,
- equality and conversion behaviour,
- allocation and lifetime rules,
- parser/codegen support for literals and operations.

## Design constraints

The implementation deliberately favours simplicity and a tiny dependency
surface over optimisation:

- no register allocator: every expression result is in `rax`/`rdx`,
- no intermediate representation: parsing emits text directly,
- no optimiser: generated code mirrors the source,
- no standard library beyond the built-ins,
- no garbage collector: arenas only,
- no runtime type checking for raw syscalls.

These choices keep the compiler auditable and make the generated assembly
easy to inspect with `-S`.
