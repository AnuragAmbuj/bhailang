# Testing and troubleshooting

This page shows how to verify your setup, read compiler errors, debug generated
programs, and avoid common beginner mistakes.

## First check: does the compiler build?

```bash
as src/main.s -o bhaic.o
ld bhaic.o -o bhaic
rm -f bhaic.o
```

Or, if `make` is installed:

```bash
make
```

Then run the test suite:

```bash
./test.sh
```

A healthy run looks like this:

```text
[PASS] 01_hello
[PASS] 02_variables_math
[PASS] 03_control_flow
[PASS] 04_loops
[PASS] 05_sized_ints_bitwise
[PASS] 06_functions
[PASS] 07_buffers_files
[PASS] 08_network
[PASS] 10_arena_memory
[PASS] 11_hinglish_syntax
[PASS] 12_jagah_scoped
[PASS] 13_floats
[PASS] 14_structs
[PASS] 15_protocols
[PASS] 15b_protocols_multi
[PASS] 16_modules
[PASS] 17_geometry_pipeline
[PASS] 18_ledger_parser
[PASS] 19_data_structures
[PASS] 20_networking
[PASS] stdlib_edge_cases
[PASS] mod_dup_import
[PASS] unified_pr6
[PASS] compile_uaf
[PASS] compile_escape
[PASS] compile_f32_decl
[PASS] compile_f32_cast
[PASS] compile_float_overflow
[PASS] struct_missing_field
[PASS] struct_dup_field
[PASS] struct_unknown_field
[PASS] struct_uninitialized
[PASS] struct_scalar_mismatch
[PASS] struct_khud_outside
[PASS] struct_print_rejected
[PASS] struct_param_mismatch
[PASS] proto_no_impl
[PASS] proto_late_impl
[PASS] proto_missing_method
[PASS] proto_sig_mismatch
[PASS] proto_field
[PASS] proto_nalla
[PASS] proto_print
[PASS] proto_sig_type
[PASS] proto_untyped_param
[PASS] mod_unknown
[PASS] mod_not_imported
[PASS] mod_no_member
[PASS] mod_import_order
[PASS] mod_alias_var
[PASS] mod_alias_fn
[PASS] mod_alias_struct
[PASS] mod_alias_proto
[PASS] mod_type_not_imported
[PASS] runtime_f64_from_nalla
[PASS] runtime_float_bad_arith
[PASS] runtime_float_cast_range
[PASS] runtime_float_cast_nan
[PASS] emit_asm_flag
[PASS] mod_selective_emit
[PASS] mod_selective_emit_soochi
Summary: 61 passed, 0 failed
```

`test.sh` compiles each example, runs the resulting binary, and compares the
full stdout. It also checks that compile-time memory, float, struct, and
protocol errors are rejected, that float runtime errors fire, and that `-S`
emits a non-empty assembly file.

The TCP example (`09_tcp_server`) is not in the suite because it needs a free
local port. Run it manually:

```bash
./bhaic examples/09_tcp_server.bhai -o /tmp/tcp_demo
/tmp/tcp_demo
```

Expected:

```text
received: Ping from Bhailang TCP client!
```

## Compiler errors

All compile errors go to stderr and exit with status 1. The binary is not
produced.

### Lexer errors

| Message | Meaning | Fix |
|---|---|---|
| `Lexer error on line N: unterminated string literal` | A quote was never closed | Add the matching `"` or `'` |
| `Lexer error on line N: unterminated block comment` | `/*` has no `*/` | Close the comment |
| `Lexer error on line N: unexpected character` | A character is not part of the language | Remove it or use a string |
| `Lexer error: too many tokens` | The file exceeds 65,536 tokens | Split the program or reduce generated code |

### Syntax errors

| Message | Meaning | Fix |
|---|---|---|
| `expected 'hi bhai' at start of program` | Missing opening delimiter | Start with `hi bhai` |
| `expected 'bye bhai' at end of program` | Missing closing delimiter | End with `bye bhai` |
| `expected ';'` | Statement not terminated | Add `;` |
| `expected identifier` | A name was required | Use a valid name |
| `expected '('` / `expected ')'` | Condition or call parentheses | Add the missing parenthesis |
| `expected '{'` / `expected '}'` | Block braces | Balance the braces |
| `expected ']'` | Index brackets | Add `]` |
| `expected type (...)` | Unknown type after `:` | Use `i8`–`i64`, `ank8`–`ank64`, or `f64` |
| `'f32' is reserved for a future release; use 'f64'` | `f32` is not implemented | Use `f64` |
| `float literal out of range` | A decimal literal rounds to infinity | Use a smaller magnitude or `1e308`-scale values |
| `unexpected token in expression` | The expression grammar did not match | Check operators and commas |
| `undefined variable` | Name used before declaration or outside scope | Declare it first, in the same or an outer block |
| `undefined function` | Function called before its definition | Move the `kaam bhai` definition earlier |
| `wrong number of arguments` | Built-in or function arity mismatch | Check the signature |
| `'bas kar bhai' / 'agla dekh bhai' used outside loop` | `break`/`continue` outside a loop | Move it into `jab tak` |
| `loop nesting too deep` | More than 64 nested loops | Flatten the loops |
| `nested 'kaam bhai' not allowed` | Function declared inside a function | Move it to the top level |
| `too many function parameters` | More than 16 parameters | Pass a buffer or split the function |
| `compile-time memory error: use of variable after its jagah/arena was freed` | Used an arena after `arena_free` | Allocate a new arena or move the use earlier |
| `compile-time memory error: inner 'jagah bhai' value cannot escape to outer variable` | Assigned an inner region value to an outer variable | Return it with `wapas bhai` instead |
| `'jagah bhai' nesting too deep` | More than 64 nested regions | Flatten the nesting |

### Struct and protocol errors

Structs (`dhancha bhai`) and protocols (`niyam bhai`) are checked while the
program is parsed. These messages identify the specific problem:

| Message | Meaning | Fix |
|---|---|---|
| `struct already defined` | A `dhancha bhai` name was declared twice | Rename one of the structs |
| `duplicate struct field` | Two fields in a struct have the same name | Give every field a unique name |
| `invalid struct field type` | A field uses a type that structs do not allow | Use `i8`–`i64`, `f64`, `sach`, `shabd`, or an already-declared struct |
| `struct must declare at least one field` | A struct declaration is empty | Declare at least one field |
| `struct variable must be initialized` | A struct-typed variable has no initialiser | Initialise it from a struct literal or another value of the same type |
| `invalid struct literal` | A struct literal is not valid for its type | Use `Point(x: 1, y: 2)` and name every field once |
| `missing struct field in literal` | A struct literal omits a field | Supply every field |
| `duplicate struct field in literal` | A struct literal names the same field twice | Name each field exactly once |
| `unknown struct field` | A field name is not part of the struct | Use a declared field name |
| `struct types do not match` | A struct value is used where a different struct or a scalar is required | Use the matching struct type, or read a field instead |
| `struct value not allowed here` | A struct or protocol value was used where a scalar is required | Print or operate on a field or method result instead |
| `unknown method` | A method call names a method the struct does not declare | Declare `kaam bhai Type.method(...)` before the call |
| `method receiver is not a struct` | A method was declared on a non-struct type | Declare the receiver as a `dhancha bhai` struct |
| `'khud' is only valid inside a method` | `khud` was used outside a method body | Move the code into a method, or name the variable directly |
| `protocol already defined` | A `niyam bhai` name was declared twice | Rename one of the protocols |
| `duplicate protocol method` | A protocol lists the same method name twice | Keep one signature per method |
| `unknown protocol` | A `niyam bhai` clause names an undeclared protocol | Declare the protocol before the struct that implements it |
| `struct does not implement protocol method` | A struct claims a protocol but is missing a method | Implement every protocol method on the struct |
| `method signature mismatch` | An implementation differs from the protocol signature | Match the name, parameter count and types, and return type exactly |
| `protocol used before all implementors are defined` | An implementor was declared after the protocol's first use | Declare all implementors and their methods before using the protocol as a type |
| `protocol fields are not supported` | A struct field has a protocol type | Store a concrete struct, or use a protocol-typed variable or parameter |
| `protocol value cannot be nalla` | A protocol value was initialised or assigned `nalla` | Initialise it from an implementing struct or another protocol value |
| `protocol types are not allowed in protocol method signatures` | A protocol method mentions a protocol type | Use scalar types or concrete structs in the signature |

### Module and import errors

| Message | Meaning | Fix |
|---|---|---|
| `unknown module "..."` | `mangao bhai` names a module that is not embedded | Import one of `"io"`, `"paath"`, `"soochi"`, `"katara"`, `"naksha"`, `"samuh"`, `"jaal"`, `"tcp"`, or `"udp"` |
| `module "..." is not imported` | A module member or type was used without an import | Add `mangao bhai "...";` right after `hi bhai` |
| `module "..." has no member "..."` | The module does not export that function or struct | Check the exported names on the [modules page](modules.html) |
| `imports must appear immediately after 'hi bhai'` | `mangao bhai` appeared after a declaration or statement | Move all imports to the top of the program |
| `module name conflicts with declaration` | A variable, function, struct, or protocol shadows an imported module | Rename the declaration |

### Tool errors

| Message | Meaning | Fix |
|---|---|---|
| `Error: failed to read input file` | Input path does not exist or is unreadable | Check the path |
| `Error: failed to write output file` | Output path is not writable | Check permissions and directories |
| `Error: assembler (/usr/bin/as) failed` | GNU `as` rejected generated assembly or is missing | Install binutils, inspect with `-S` |
| `Error: linker (/usr/bin/ld) failed` | GNU `ld` failed or is missing | Install binutils, inspect generated assembly |
| `Usage: bhaic <input.bhai> [-o <output>] [-S]` | No input path | Pass a `.bhai` file |

## Runtime errors

A compiled program exits with status 1 and prints a message on stderr:

| Message | Cause | Fix |
|---|---|---|
| `Runtime error: division by zero` | `/` or `%` by zero | Check the divisor; use a condition |
| `Runtime error: invalid operand types` | An operation got the wrong kind of value, including a float where an integer or byte is required | Check types and argument order |
| `Runtime error: invalid float conversion` | Casting `nan` or an out-of-range `f64` to an integer | Check the value is finite and fits in `i64` |
| `Runtime error: index out of bounds` | Negative index, or index ≥ length | Check `len` first |

Example:

```bhai
hi bhai
    bhai ye hai b = buf_new(2);
    bol bhai b[5];
bye bhai
```

```text
Runtime error: index out of bounds
```

Short-circuit operators are a useful guard:

```bhai
agar bhai (len(b) > 5 && b[5] == 65) {
    // safe: b[5] is evaluated only when len(b) > 5
}
```

## Debugging a program

### 1. Read the generated assembly

```bash
bhaic hello.bhai -S -o hello.s
```

The output is Intel-syntax x86-64 assembly. String constants are in
`.rodata`; your code is in `main` and `__bfn_*` functions; the runtime helpers
are prefixed `__bhai_` and `__rt_`.

### 2. Assemble and link manually

```bash
as hello.s -o hello.o
ld hello.o -o hello
./hello
```

This separates compiler problems from assembler/linker problems.

### 3. Inspect the binary

```bash
file hello
ldd hello        # "not a dynamic executable" is expected
```

Generated programs are static x86-64 ELF binaries.

### 4. Trace system calls

```bash
strace -f -e trace=write,read,openat,close ./hello
```

`strace` shows the raw syscalls behind `bol bhai`, file I/O, networking, and
`syscall(...)`. It is the fastest way to see why a file or socket operation is
failing.

### 5. Isolate the smallest failing program

Remove statements until the failure disappears. Compile only that fragment.
This is especially useful for parser errors, where the reported line is usually
the first token the parser could not accept.

## Common beginner mistakes

### Missing semicolon

```bhai
bol bhai "hello"    // error: expected ';'
```

Statements end with `;`. Blocks (`{ ... }`) and control structures do not.

### Using `=` instead of `==`

```bhai
agar bhai (x = 10) { ... }   // error
agar bhai (x == 10) { ... }  // correct
```

`=` is assignment and is only allowed as a statement. Conditions use `==`.

### Missing parentheses around a condition

```bhai
agar bhai x > 0 { ... }       // error
agar bhai (x > 0) { ... }     // correct
```

The same applies to `jab tak bhai` and `nahi to bhai`.

### Using `nahi to bhai` without a condition

```bhai
agar bhai (x < 0) { ... }
warna bhai { ... }             // correct final fallback
```

`nahi to bhai` needs its own `(condition)`. Use `warna bhai` for the final
else.

### Calling a function before defining it

```bhai
bol bhai double(4);
kaam bhai double(x) { wapas bhai x * 2; }   // error: undefined function
```

Move the `kaam bhai` definition above the first call.

### Using a variable outside its block

```bhai
{
    bhai ye hai tmp = 1;
}
bol bhai tmp;    // error: undefined variable
```

Declare it in an outer scope if you need it later.

### Assigning to an undeclared variable

```bhai
x = 10;                   // error: undefined variable
bhai ye hai x = 10;       // correct
```

### Forgetting `bye bhai`

Every program needs both delimiters.

### Nesting functions

```bhai
kaam bhai outer() {
    kaam bhai inner() { ... }   // error: nested 'kaam bhai' not allowed
}
```

Functions are top-level only.

### Expecting `buf_new(n)` to be empty

`buf_new(n)` creates a buffer whose **logical length is `n`**, filled with
zero bytes. Use `buf_new(0)` when you want an empty buffer and then `buf_push`.

```bhai
bhai ye hai empty = buf_new(0);
bol bhai len(empty);        // 0

bhai ye hai sized = buf_new(8);
bol bhai len(sized);        // 8
```

### Expecting `file_read` to resize a buffer

`file_read(fd, buffer, count)` writes into the buffer's existing storage but
does not change its logical length. Create the buffer with the maximum size,
or use `file_read_all(path)`.

### Typed integer surprises

```bhai
bhai ye hai a: i8 = 127;
a += 1;
bol bhai a;    // -128, because i8 wraps
```

Arithmetic uses 64-bit values; the width is applied when storing into a typed
variable or when you cast explicitly.

### Concurrency

`bhaic` writes fixed temporary files (`.__bhaic_tmp.s` and `.o`) in the current
directory. Do not run two compilations there at the same time. This is why a
parallel build can fail with:

```text
/usr/bin/ld: cannot find .__bhaic_tmp.o: No such file or directory
Error: linker (/usr/bin/ld) failed
```

Compile sequentially, or run each compilation in its own directory.

### Networking port already in use

Example 09 binds `127.0.0.1:19876`. If another process owns that port, the
program prints:

```text
bind/listen failed
```

Change the `port` variable or stop the other process. Check with:

```bash
ss -ltn | grep 19876
```

## FAQ

**Does Bhailang support floating point?**
Yes. `f64` is IEEE-754 binary64. Write a decimal literal such as `1.5` or
`1e3`, declare `bhai ye hai x: f64 = 1.5;`, or cast with `f64(42)`. `f32` is
reserved for a future release.

**Are there arrays or structs?**
Yes for structs: inline value structs are declared with `dhancha bhai` and
described in the [language reference](language-reference.html#structs). Use a
byte buffer (`buf_new`) for byte data. There are still no arrays, and strings
are byte-indexed.

**Is there a garbage collector?**
No. See [Memory and arenas](memory-and-arenas.html).

**Can I call C functions?**
No. Generated programs do not link libc. You can call the Linux kernel with
`syscall(...)`.

**Does it work on macOS, Windows, or ARM?**
No. `bhaic` targets Linux x86-64 only.

**Is there a REPL or debugger?**
No. Use `-S` to read the assembly and `strace` to watch runtime behaviour.

**Can I use Unicode?**
Strings are byte strings. UTF-8 text can be stored and printed, but `len` and
indexing count bytes, not characters.

**Why is the language called Bhailang?**
It is a Hinglish-flavoured systems language. The keywords are the joke and the
point: `hi bhai`, `agar bhai`, `jab tak bhai`, `kaam bhai`.

**Why are there so many limits?**
The compiler uses fixed-size buffers to stay small and dependency-free. The
limits are listed in [Compiler internals](compiler-internals.html#limits).

## Getting help

When reporting a problem, include:

1. the smallest `.bhai` program that reproduces it,
2. the exact command you ran,
3. the full error output,
4. the output of `./bhaic -S` if the problem is in code generation,
5. your OS and architecture (`uname -a`).

Open an issue at
<https://github.com/AnuragAmbuj/bhailang/issues>.
