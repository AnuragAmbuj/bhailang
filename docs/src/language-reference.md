# Language reference

> **New here?** Start with [Big ideas, explained simply](concepts.html) or
> [Getting started](getting-started.html). Come back to this page when you need
> the exact rule.

This page is the complete reference for Serious Bhailang as implemented by
`bhaic`. It describes the syntax accepted by the compiler, the runtime value
model, operator semantics, scoping, and the limits of the implementation.

## Source files

- Source files conventionally use the `.bhai` extension.
- The compiler reads bytes; source files are expected to be UTF-8, but
  identifiers are ASCII and strings are byte strings.
- A source file is limited to **1 MiB**.
- Line endings may be `\n` or `\r\n`.

## Lexical structure

### Whitespace and comments

Whitespace separates tokens. Comments are ignored:

```bhai
// single-line comment

/*
   multi-line
   comment
*/
```

Block comments do not nest. Unterminated strings and block comments are
compile errors.

### Identifiers

An identifier starts with an ASCII letter or `_` and continues with ASCII
letters, digits, or `_`:

```text
[a-zA-Z_][a-zA-Z0-9_]*
```

Identifiers are truncated to **63 bytes** internally. Keep names shorter than
that.

### Numeric literals

Decimal and hexadecimal integers are supported:

```bhai
42
0
0x55
0xFF
```

Integers are signed 64-bit values at runtime. Negative values are written with
unary minus.

A literal containing a decimal point or an exponent is an `f64` value:

```bhai
1.5
0.0
.5
1.
1e3
1.5e-2
2E+10
```

The `f64` type is IEEE-754 binary64. Negative values again use unary minus, so
`-1.5` is unary minus applied to the literal `1.5`. A bare integer such as `42`
stays an integer; use `f64(42)` to convert it. An exponent marker must be
followed by at least one digit, so `1e` and `1e+` are lexer errors. Hexadecimal
floats and an `f64` suffix (`1.5f64`) are not supported.

A decimal literal that rounds to infinity is a compile error
(`float literal out of range`). Underflow rounds to zero, and subnormal values
are accepted. `f32` is reserved for a future release and is rejected.

### String literals

Strings use double or single quotes:

```bhai
"hello"
'hello'
```

Both forms produce the same string value. Strings are byte strings; a UTF-8
character may occupy several bytes and indexing returns one byte.

The following escapes are recognised:

| Escape | Meaning |
|---|---|
| `\n` | newline (0x0A) |
| `\t` | tab (0x09) |
| `\r` | carriage return (0x0D) |
| `\0` | NUL |
| `\\` | backslash |
| `\"` | double quote |
| `\'` | single quote |

Any other `\x` sequence produces the character `x` literally.

### Keywords and literals

```text
hi bye bhai ye hai bol agar nahi to warna
jab tak bas kar agla dekh
sahi galat nalla
kaam wapas jagah
dhancha niyam mangao khud
i8 i16 i32 i64 ank ank8 ank16 ank32 ank64
f64 sach shabd
```

`f32` is reserved for a future release and cannot be used yet. `sach` and
`shabd` are the type spellings for boolean and string values; they are also
valid as field types in a struct.

The multi-word forms are recognised as sequences of word tokens, so
`hi bhai`, `bhai ye hai`, `agar bhai`, `nahi to bhai`, `warna bhai`,
`jab tak bhai`, `bas kar bhai`, `agla dekh bhai`, `kaam bhai`,
`wapas bhai`, `jagah bhai`, `dhancha bhai`, `niyam bhai`, `mangao bhai`,
and `bahar kaam bhai` must be written with whitespace between the words. Line
breaks between the words are allowed.

## Program structure

Every program has exactly one top-level body:

```bhai
hi bhai
    // statements and function declarations
bye bhai
```

Functions may be declared between statements at the top level. A function
must be declared before its first call. Function bodies and top-level
statements may contain blocks, but function declarations cannot be nested.

A program with no `hi bhai` / `bye bhai` delimiters is rejected.

## Values and types

Bhailang is dynamically tagged. The runtime value tags are:

| Type | Tag | Written as | Notes |
|---|---:|---|---|
| `nalla` | 0 | `nalla` | absent / uninitialised value |
| integer | 1 | `42`, `-7`, `0x2A` | signed 64-bit |
| boolean | 2 | `sahi`, `galat` | true / false |
| string | 3 | `"text"` | immutable byte string |
| `i8` | 4 | `i8(255)`, `: i8` | signed 8-bit |
| `i16` | 5 | `i16(65535)`, `: i16` | signed 16-bit |
| `i32` | 6 | `i32(...)`, `: i32` | signed 32-bit |
| buffer | 7 | `buf_new(n)` | growable byte buffer |
| arena | 8 | `arena_new(n)` | bump-allocated memory region |
| `f64` | 9 | `1.5`, `f64(42)`, `: f64` | IEEE-754 binary64 |
| `f32` | 10 | — | reserved; rejected by this release |
| struct | 11 | `Point(...)`, `: Point` | inline value; no heap allocation |
| protocol | 11 | `: Shape` | inline boxed value; table pointer + payload |

`i64`/`ank64`/`ank` use the ordinary integer tag (1). Arithmetic always
produces an ordinary 64-bit integer; sized types are enforced when a value is
stored into a typed variable or produced by an explicit cast.

`sach` is the type spelling for a boolean value (tag 2) and `shabd` is the type
spelling for a string value (tag 3). The struct and protocol tags are internal:
those values are only valid in the positions listed under [Structs](#structs)
and [Protocols](#protocols), and using one as a scalar is a compile-time error.

An `f64` value carries its IEEE-754 bits in the payload and is not allocated
per value. A typed `f64` declaration without an initialiser stores `nalla`.
Assigning `nalla` to an `f64` variable is a runtime error.

### Truthiness

A condition is true unless the value is:

- `nalla`
- `galat` (the boolean false)
- the integer `0` (or a sized integer with payload `0`)
- the float `0.0` or `-0.0`
- the empty string `""`

Everything else, including non-empty strings and non-zero integers, is true.
`nan` is truthy because it is not equal to zero. `!value` produces the boolean
opposite.

### Equality and comparison

`==` and `!=` compare:

- **strings** by contents (length and bytes),
- **`nalla`** only with `nalla`,
- **`f64`** numerically against `f64`, integers, and booleans,
- all other values by their 64-bit payload.

Because tags are not part of the numeric comparison, `sahi == 1` is true and
`i8(5) == 5` is true. Prefer comparing values of the same type.

If either side of `==`/`!=` is `f64` and the other side is `nalla`, a string, a
buffer, or an arena, `==` is `galat` and `!=` is `sahi`; no pointer bits are
compared. Equality never raises a type error. `nan == nan` is `galat` and
`nan != nan` is `sahi`; `-0.0 == 0.0` is `sahi`.

`<`, `<=`, `>`, and `>=` are signed numeric comparisons. When either side is
`f64`, the other side must be `f64`, an integer, or a boolean; any other kind
raises `Runtime error: invalid operand types`. `nan` makes every ordered
comparison false. Ordered comparison is not defined for strings; use `==`/`!=`
for text.

## Declarations and assignment

### Variable declarations

```bhai
bhai ye hai name = expression;
bhai ye hai name: type = expression;
bhai ye hai name;
bhai ye hai name: type;
```

Examples:

```bhai
bhai ye hai count = 10;          // untyped 64-bit integer
bhai ye hai small: i8 = 127;     // signed 8-bit
bhai ye hai label = "hello";     // string
bhai ye hai empty;               // nalla
bhai ye hai total: ank64 = 0;    // Hinglish alias for i64
bhai ye hai ratio: f64 = 1.5;    // IEEE-754 binary64
bhai ye hai pending: f64;        // nalla until assigned
```

A declaration without an initialiser stores `nalla`. When a type is present,
the initialiser is cast to that width immediately. An `f64` initialiser may be
a float, an integer, or a boolean; other kinds raise a runtime error.

A struct-typed declaration **must** have an initialiser: a struct value cannot
be `nalla`. The initialiser must be a value of the same struct type. See
[Structs](#structs).

Variables are scoped to the enclosing block and must be declared before use.
Redeclaring a name in the same scope shadows the outer binding; the new
binding ends at the closing brace.

### Assignment

```bhai
name = expression;
name += expression;
name -= expression;
name *= expression;
name /= expression;
name %= expression;
```

The variable must already exist in an enclosing scope. Assignment to a typed
variable casts the result back to its declared width. There is no chained
assignment expression (`a = b = c` is not valid).

### Indexed assignment

```bhai
buffer[index] = value;
```

Indexed assignment is supported on byte buffers. The index must be in range;
the value is truncated to its low byte. Indexed reads work on both strings and
buffers:

```bhai
bhai ye hai s = "ABC";
bol bhai s[0];        // 65
bhai ye hai b = buf_new(4);
b[0] = 90;            // 'Z'
```

## Operators and precedence

From lowest to highest precedence:

| Precedence | Operators | Associativity |
|---:|---|---|
| 1 | `\|\|` | left |
| 2 | `&&` | left |
| 3 | `\|` | left |
| 4 | `^` | left |
| 5 | `&` | left |
| 6 | `==` `!=` | left |
| 7 | `<` `<=` `>` `>=` | left |
| 8 | `<<` `>>` | left |
| 9 | `+` `-` | left |
| 10 | `*` `/` `%` | left |
| 11 | unary `-` `!` `~` | right |
| 12 | call `()` and index `[]` | postfix |

Use parentheses to make intent explicit; the parser accepts them anywhere an
expression is expected.

### Arithmetic

| Expression | Result |
|---|---|
| `a + b` | integer or float addition, or string concatenation if either side is a string |
| `a - b` | integer or float subtraction |
| `a * b` | integer or float multiplication |
| `a / b` | signed integer division (truncates toward zero) or float division |
| `a % b` | signed integer remainder (integers only) |

If either operand is `f64`, the other is converted to `f64` and the result is
`f64`. Integers and booleans promote; `nalla`, strings, buffers, and arenas are
runtime errors, except that `+` still concatenates when a string is involved.
Unary `-` on an `f64` flips its sign bit.

Integer division or remainder by zero terminates the program with
`Runtime error: division by zero`. Float division by zero follows IEEE-754 and
produces `inf`, `-inf`, or `nan` instead of raising. `%` is not defined for
floats.

### String concatenation

If either operand of `+` is a string, both operands are converted to text and a
new string is allocated:

```bhai
bol bhai "Result is: " + 123 + " (" + sahi + ")";
// Result is: 123 (sahi)
```

Booleans become `sahi`/`galat`, `nalla` becomes `nalla`, integers are printed in
decimal, and sized integers are printed as their numeric value. Floats use the
same format as `bol bhai`: fixed-point for values between `1e-6` and `1e15`,
scientific notation outside that range, and `nan`/`inf`/`-inf` for specials.

### Bitwise operators

`&`, `|`, `^`, `~`, `<<`, and `>>` operate on 64-bit integers. `>>` is an
arithmetic shift (the sign bit is preserved), and the shift count uses the low
six bits. These operators return an ordinary integer. Any float operand raises
`Runtime error: invalid operand types`.

### Logical operators

`&&` and `||` short-circuit and return a boolean. They evaluate the left
operand first; the right operand is evaluated only when needed. `!` converts
its operand to a boolean and negates it.

## Statements

### Print

```bhai
bol bhai expression;
bol bhai expression, expression, ...;
```

Each argument is converted to text and printed. Arguments are separated by a
single space, and a newline follows the last one. An empty string prints
nothing but still occupies its argument position.

Floats are printed in fixed-point form when their magnitude is at least `1e-6`
and less than `1e15`, with up to six fractional digits and trailing zeros
trimmed. Outside that range they use scientific notation. `nan`, `inf`, and
`-inf` are printed by name, and negative zero prints as `0`.

### If / else

```bhai
agar bhai (condition) {
    ...
} nahi to bhai (condition) {
    ...
} warna bhai {
    ...
}
```

- `agar bhai` requires a parenthesised condition.
- Any number of `nahi to bhai (condition)` branches may follow.
- A single optional `warna bhai` block runs when no earlier branch matched.
- Conditions are evaluated with the truthiness rules above.
- Braces are required.

### While

```bhai
jab tak bhai (condition) {
    ...
}
```

The condition is checked before each iteration. `bas kar bhai;` exits the
innermost loop; `agla dekh bhai;` jumps to the next iteration. Using either
outside a loop is a compile error.

### Blocks

```bhai
{
    bhai ye hai tmp = 1;
}
```

A bare block introduces a new lexical scope. Variables declared inside are not
visible afterwards.

### Scoped arenas

```bhai
jagah bhai {
    bhai ye hai s = "temporary";
    bol bhai s;
}
```

`jagah bhai` opens a new 64 KiB arena, makes it current, executes the block,
then restores the previous arena and frees the temporary one. A value returned
from the block with `wapas bhai` is deep-copied into the caller's arena before
the temporary arena is freed. `bas kar bhai` and `agla dekh bhai` also clean up
regions opened inside the loop.

See [Memory and arenas](memory-and-arenas.html) for details and the compile-time
escape checks.

### Return

```bhai
wapas bhai expression;
wapas bhai;
```

`wapas bhai;` returns `nalla`. In `main`, returning ends the program with status
0.

### Expression statements

A function call may be used as a statement:

```bhai
greet("Bhai");
```

Other expression statements are accepted but have no effect.

## Functions

```bhai
kaam bhai name(parameter1, parameter2) {
    // body
    wapas bhai expression;
}

kaam bhai typed(p1: i32, p2: shabd): i32 {
    wapas bhai p1;
}
```

Methods use the same form with a dotted name:

```bhai
kaam bhai Point.sum(): i32 {
    wapas bhai khud.x + khud.y;
}
```

Rules:

- Functions are declared at the top level only.
- A function must be declared before its first call.
- At most **16** parameters per function.
- A parameter may be given a type; typed parameters are cast on entry.
- A return type may be given after `)`. Scalar returns are converted to it;
  struct returns must match the declared struct exactly.
- Parameters are passed by value.
- Functions may call themselves recursively.
- Functions do not capture top-level or caller local variables; each function
  has its own local scope.
- A function with no `wapas bhai` returns `nalla` when control reaches the end
  of its body.
- Function names share the identifier namespace with variables at the call
  site, but are registered separately.

Example:

```bhai
kaam bhai fact(n) {
    agar bhai (n <= 1) {
        wapas bhai 1;
    }
    wapas bhai n * fact(n - 1);
}

bol bhai fact(6);   // 720
```

### External C functions (`bahar kaam bhai`)

```bhai
bahar kaam bhai strlen(s: shabd): i64;
bahar kaam bhai mix(a: i64, x: f64, s: shabd): f64;
bahar kaam bhai notify(code: i32);
```

`bahar kaam bhai` declares an external C-ABI symbol resolved at link time
against static archives (`.a`), object files (`.o`), or `-L` / `-l` linker
arguments passed to `bhaic`:

- Parameters and return values are marshalled using the System V AMD64 ABI
  (up to 6 general-purpose arguments in registers and 6 `f64` arguments in
  `xmm0`–`xmm5`).
- `shabd` and byte-buffer values are unwrapped to their underlying pointers;
  `shabd` returns convert a C `const char *` (or `NULL` to `nalla`) back into
  a Bhailang string.
- Omitting `: type` treats the function as returning `void` (`nalla` in
  Bhailang).

## Structs

A struct groups fixed-size fields into a single **value** type. The struct data
is stored inline in the variable or parameter that holds it; creating a struct
never allocates on the heap. Assignment, parameter passing, and return copy the
whole value.

### Declaration

```bhai
dhancha bhai Point {
    x: i32;
    y: i32;
}

dhancha bhai Line {
    start: Point;
    end: Point;
    label: shabd;
}
```

Rules:

- A struct must declare at least one field and is declared before it is used.
- A field type is one of `i8`, `i16`, `i32`, `i64`, `f64`, `sach`, `shabd`, or
  an already-declared struct. Buffers, arenas, `nalla`, and protocol fields are
  not allowed.
- A struct may not contain itself, directly or indirectly. Because a struct
  must be declared before use, recursive layouts are rejected.
- Field names are unique, and a field name may not equal a method name on the
  same struct.
- A struct may have at most **32** fields and at most **256 bytes** in total.
- A struct name may not also be used as a variable or function name.

### Literals and fields

```bhai
bhai ye hai p: Point = Point(x: 1, y: 2);
bhai ye hai q = Point(x: 10, y: 20);   // type inferred as Point

p.x = 5;                 // write a field
bol bhai p.x, p.y;       // read a field
```

Every field must be named exactly once in a literal, in any order. An unknown
or duplicate field is a compile error. A struct-typed variable must be
initialised at its declaration.

### Methods and `khud`

A method is a function attached to a struct. Its first parameter is the
receiver, available inside the body as `khud`.

```bhai
kaam bhai Point.sum(): i32 {
    wapas bhai khud.x + khud.y;
}

kaam bhai Point.shift(dx: i32, dy: i32) {
    khud.x = khud.x + dx;
    khud.y = khud.y + dy;
}

p.shift(3, 4);
bol bhai p.sum();
```

- `kaam bhai Type.method(...)` declares a method on an already-declared struct.
- `khud` is statically typed as `Type` and is valid only inside a method.
- A direct method call (`p.shift(...)`) may mutate the receiver through `khud`.
- Assignment, parameter passing, and return still copy the value; only the
  direct call receiver is mutated in place.

### Value semantics

```bhai
bhai ye hai a = Point(x: 1, y: 2);
bhai ye hai b = a;   // b is a copy
a.x = 99;
bol bhai b.x;        // 1 — b was not changed
```

Structs are copied on declaration, assignment, argument passing, and return.
There is no aliasing and no heap allocation for the struct itself. This makes
structs predictable, but copying a large struct on every call costs time. To
keep memory and copying small:

- Prefer the smallest field width that fits (`i8`/`i16` instead of `i64`).
- Keep structs at or below a few dozen bytes when they are passed frequently.
- Return one struct from a helper instead of returning several values.
- For large read-only data, use a buffer or arena and keep only a handle or a
  small descriptor struct on the stack.

### Where struct values are allowed

A struct value is valid only as:

- a struct literal,
- the initialiser of a struct-typed variable,
- the right-hand side of a whole-struct assignment,
- a field of another struct,
- a struct-typed parameter or return value,
- the receiver of a method call,
- `khud` inside a method.

Using a struct where a scalar is required — printing it, a condition, an
arithmetic or comparison operand, a cast, an index, or a scalar parameter — is a
compile error (`struct value not allowed here` or `struct types do not match`).

## Protocols

A protocol is an explicit, nominal contract: a named set of method signatures
that a struct may promise to implement. Protocol-typed variables, parameters,
and return values hold any struct that implements the protocol, and method
calls dispatch through a per-`(protocol, struct)` table in O(1).

### Declaration

```bhai
niyam bhai Shape {
    kaam bhai area(): f64;
    kaam bhai name(): shabd;
}
```

- A protocol must declare between **1 and 16** methods.
- Method order in the declaration defines the dispatch slot order; it is part of
  the contract.
- Method parameter and return types may be scalars or already-declared structs.
  They may **not** mention a protocol type in v1.
- A protocol must be declared before any struct that implements it, and the
  protocol name shares the type namespace with structs, functions, and values.

### Implementation

A struct claims one or more protocols with a `niyam bhai` clause after its name.
It may use a comma-separated list or repeat the keyword:

```bhai
dhancha bhai Circle niyam bhai Shape {
    r: f64;
}

dhancha bhai Rect niyam bhai Shape, Printable {
    w: f64;
    h: f64;
}
```

The methods themselves are ordinary struct methods:

```bhai
kaam bhai Circle.area(): f64 {
    wapas bhai 3.14 * khud.r * khud.r;
}

kaam bhai Circle.name(): shabd {
    wapas bhai "circle";
}
```

Implementation is explicit. A struct that happens to have matching methods but
does not list the protocol does **not** implement it. A claimed protocol must
have every method with an exactly matching signature: name, parameter count,
parameter types, and return type (parameter names may differ). A missing method,
a signature mismatch, or a duplicate method is a compile error.

### Ordering rule

All implementors of a protocol, and all methods those structs need for the
protocol, must be declared **before the protocol is first used as a type** — for
example, before the first `bhai ye hai s: Shape = ...`, protocol-typed
parameter, or protocol-typed return.

The first use freezes the protocol's maximum payload size and emits its
dispatch tables, so the compiler never needs a second pass. At that point the
protocol must have at least one implementor. A struct declared later is rejected
even if it would fit, which keeps sizing deterministic.

```bhai
niyam bhai Shape { kaam bhai area(): f64; }

dhancha bhai Circle niyam bhai Shape { r: f64; }
kaam bhai Circle.area(): f64 { wapas bhai 3.14 * khud.r * khud.r; }

// First use: from here Shape's payload is frozen.
kaam bhai show(s: Shape) { bol bhai s.area(); }

dhancha bhai Rect niyam bhai Shape { w: f64; h: f64; }   // error: too late
```

### Values, boxing, and copies

A protocol-typed value is stored inline as:

```text
offset 0    dispatch-table pointer (never null in a well-formed program)
offset 8    payload: a byte-for-byte copy of the concrete struct
```

The total size is `8 + max_implementor_size`, rounded to 8, and never exceeds
`8 + 256 = 264` bytes. Assigning a struct to a protocol variable **boxes** a
copy of the struct. Assigning or returning an existing protocol value copies the
table pointer and the payload and zeroes the unused tail. No protocol value
stores a pointer to the source struct, so there is no aliasing.

```bhai
bhai ye hai c = Circle(r: 2.0);
bhai ye hai s: Shape = c;   // s holds an independent copy of c
c.r = 10.0;                 // s is unchanged
bol bhai describe(s);       // uses the copy
```

Protocol values may be:

- initialised from a struct that implements the protocol, or from another value
  of the same protocol type;
- passed to a protocol-typed parameter;
- returned from a protocol-returning function (a struct return is boxed; a
  protocol return is copied);
- used as the receiver of a protocol method call.

### Restrictions

In v1 a protocol value may **not** be:

- a struct field (`protocol fields are not supported`);
- initialised or assigned `nalla` (`protocol value cannot be nalla`) — every
  protocol value must be initialised;
- printed, compared, used in arithmetic or conditions, indexed, or cast
  (`struct value not allowed here`);
- converted back to its concrete struct (there is no downcast; keep the original
  struct if you need its fields);
- assigned to a different protocol type, even if the concrete struct implements
  both.

### Memory advice

Protocol values are compact and heap-free, but they are still copies. To keep
memory and copying predictable:

- Keep implementor structs small; the protocol's size is the largest
  implementor's size plus 8 bytes, and every assignment copies that much.
- Prefer passing protocol values by value only when the payload is small. For
  large read-only data, store a handle (an index or a small descriptor struct)
  in the struct instead of embedding the data.
- A protocol value lives on the stack or inside another value, so it is
  reclaimed automatically when the scope ends. Strings inside the payload still
  live in arenas; returning a protocol from a `jagah bhai` region promotes its
  string fields to the caller's arena before the region is freed.
- Do not build long-lived protocol values inside a short-lived region unless
  they are returned (which promotes them) — a copy that outlives the region
  would otherwise reference freed arena memory.

## Modules

Embedded standard library modules are imported immediately after `hi bhai`
with `mangao bhai "name";` before any declarations or statements:

```bhai
hi bhai
    mangao bhai "io";
    mangao bhai "paath";

    bhai ye hai r: io.PadhoNatija = io.padho("notes.txt");
    agar bhai (r.ok) {
        bol bhai paath.lambai(r.data);
    }
bye bhai
```

- Only imported modules are parsed and emitted into the output binary.
- Duplicate imports are idempotent.
- Imported module names occupy the top-level namespace; declaring a variable,
  function, struct, or protocol with the same name is a compile error.
- Exported functions and structs are accessed through `module.member`, and
  module struct types are written `module.StructName`. See the
  [Modules page](modules.html) for all 14 embedded modules (`io`, `paath`,
  `soochi`, `katara`, `naksha`, `samuh`, `jaal`, `tcp`, `udp`, `prakriya`,
  `dns`, `tls`, `json`, `krypto`).

## Grammar

The complete, canonical EBNF grammar lives on the [Grammar](grammar.html) page
and in [`grammar/bhailang.ebnf`](https://github.com/AnuragAmbuj/bhailang/blob/mainline/grammar/bhailang.ebnf).
The grammar page is generated from that file.

The built-in names listed in [Built-ins](builtins.html) are parsed as calls;
the type names (`i8`, `ank32`, `f64`, ...) are casts and behave like unary
operators.

## Runtime errors

The generated program terminates with exit status 1 and a message on stderr in
these cases:

| Message | Cause |
|---|---|
| `Runtime error: division by zero` | `/` or `%` with a zero right operand |
| `Runtime error: invalid operand types` | an operation received a value of the wrong kind, including a float where an integer or byte is required |
| `Runtime error: invalid float conversion` | casting `nan` or an out-of-range `f64` to an integer |
| `Runtime error: index out of bounds` | negative index or index `>= len` |
| `Runtime error: nil protocol value` | a protocol value with a null dispatch-table pointer (only reachable through a compiler bug or hand-written assembly) |

## Implementation limits

| Limit | Value |
|---|---:|
| Source file | 1 MiB |
| Tokens | 65,536 |
| Generated assembly | 4 MiB |
| Read-only string data | 512 KiB |
| Local variables per scope | 1,024 |
| Functions and methods | 256 |
| Parameters per function | 16 |
| Structs per program | 64 |
| Fields per struct | 32 |
| Struct size | 256 bytes |
| Protocols per program | 32 |
| Methods per protocol | 16 |
| Implementors per protocol | 8 |
| Protocol payload | 256 bytes (value at most 264 bytes) |
| Nested lexical scopes | 64 |
| Nested `jagah bhai` regions | 64 |
| Nested loops | 64 |
| Identifier length | 63 bytes |
| Embedded modules | 9 |

See [Compiler internals](compiler-internals.html) for how these limits map to
the implementation.
