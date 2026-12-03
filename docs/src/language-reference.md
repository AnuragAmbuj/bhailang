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

### Integer literals

Decimal and hexadecimal literals are supported:

```bhai
42
0
0x55
0xFF
```

Integers are signed 64-bit values at runtime. Negative values are written with
unary minus. There are no floating-point literals.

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
i8 i16 i32 i64 ank ank8 ank16 ank32 ank64
```

The multi-word forms are recognised as sequences of word tokens, so
`hi bhai`, `bhai ye hai`, `agar bhai`, `nahi to bhai`, `warna bhai`,
`jab tak bhai`, `bas kar bhai`, `agla dekh bhai`, `kaam bhai`,
`wapas bhai`, and `jagah bhai` must be written with whitespace between the
words. Line breaks between the words are allowed.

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

`i64`/`ank64`/`ank` use the ordinary integer tag (1). Arithmetic always
produces an ordinary 64-bit integer; sized types are enforced when a value is
stored into a typed variable or produced by an explicit cast.

### Truthiness

A condition is true unless the value is:

- `nalla`
- `galat` (the boolean false)
- the integer `0` (or a sized integer with payload `0`)
- the empty string `""`

Everything else, including non-empty strings and non-zero integers, is true.
`!value` produces the boolean opposite.

### Equality and comparison

`==` and `!=` compare:

- **strings** by contents (length and bytes),
- **`nalla`** only with `nalla`,
- all other values by their 64-bit payload.

Because tags are not part of the numeric comparison, `sahi == 1` is true and
`i8(5) == 5` is true. Prefer comparing values of the same type.

`<`, `<=`, `>`, and `>=` are signed numeric comparisons. They are not defined
for strings (the runtime would compare string pointers), so use `==`/`!=` for
text.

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
```

A declaration without an initialiser stores `nalla`. When a type is present,
the initialiser is cast to that width immediately.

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
| `a + b` | integer addition, or string concatenation if either side is a string |
| `a - b` | integer subtraction |
| `a * b` | integer multiplication |
| `a / b` | signed integer division (truncates toward zero) |
| `a % b` | signed remainder |

Division or remainder by zero terminates the program with
`Runtime error: division by zero`.

### String concatenation

If either operand of `+` is a string, both operands are converted to text and a
new string is allocated:

```bhai
bol bhai "Result is: " + 123 + " (" + sahi + ")";
// Result is: 123 (sahi)
```

Booleans become `sahi`/`galat`, `nalla` becomes `nalla`, integers are printed in
decimal, and sized integers are printed as their numeric value.

### Bitwise operators

`&`, `|`, `^`, `~`, `<<`, and `>>` operate on 64-bit integers. `>>` is an
arithmetic shift (the sign bit is preserved), and the shift count uses the low
six bits. These operators return an ordinary integer.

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
```

Rules:

- Functions are declared at the top level only.
- A function must be declared before its first call.
- At most **16** parameters per function.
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

## Grammar

A compact EBNF description of the accepted syntax:

```ebnf
program     = "hi bhai" { top_level } "bye bhai" ;
top_level   = function | statement ;
function    = "kaam bhai" IDENT "(" [ IDENT { "," IDENT } ] ")" block ;
statement   = var_decl | print | if | while | break | continue
            | return | block | jagah_block | assignment | expr ";" | ";" ;
var_decl    = "bhai ye hai" IDENT [ ":" type ] [ "=" expr ] ";" ;
print       = "bol bhai" expr { "," expr } ";" ;
if          = "agar bhai" "(" expr ")" block
              { "nahi to bhai" "(" expr ")" block }
              [ "warna bhai" block ] ;
while       = "jab tak bhai" "(" expr ")" block ;
break       = "bas kar bhai" ";" ;
continue    = "agla dekh bhai" ";" ;
return      = "wapas bhai" [ expr ] ";" ;
block       = "{" { statement } "}" ;
jagah_block = "jagah bhai" block ;
assignment  = IDENT ( "=" | "+=" | "-=" | "*=" | "/=" | "%=" ) expr ";"
            | IDENT "[" expr "]" "=" expr ";" ;
type        = "i8" | "i16" | "i32" | "i64"
            | "ank8" | "ank16" | "ank32" | "ank64" | "ank" ;
expr        = logical_or ;
logical_or  = logical_and { "||" logical_and } ;
logical_and = bit_or { "&&" bit_or } ;
bit_or      = bit_xor { "|" bit_xor } ;
bit_xor     = bit_and { "^" bit_and } ;
bit_and     = equality { "&" equality } ;
equality    = relational { ( "==" | "!=" ) relational } ;
relational  = shift { ( "<" | "<=" | ">" | ">=" ) shift } ;
shift       = additive { ( "<<" | ">>" ) additive } ;
additive    = multiplicative { ( "+" | "-" ) multiplicative } ;
multiplicative = unary { ( "*" | "/" | "%" ) unary } ;
unary       = ( "-" | "!" | "~" ) unary | postfix ;
postfix     = primary { "[" expr "]" } ;
primary     = INT | STRING | "sahi" | "galat" | "nalla"
            | IDENT | call | "(" expr ")" ;
call        = IDENT "(" [ expr { "," expr } ] ")" ;
```

The built-in names listed in [Built-ins](builtins.html) are parsed as calls;
the sized-type names (`i8`, `ank32`, ...) are casts and behave like unary
operators.

## Runtime errors

The generated program terminates with exit status 1 and a message on stderr in
these cases:

| Message | Cause |
|---|---|
| `Runtime error: division by zero` | `/` or `%` with a zero right operand |
| `Runtime error: invalid operand types` | an operation received a value of the wrong kind |
| `Runtime error: index out of bounds` | negative index or index `>= len` |

## Implementation limits

| Limit | Value |
|---|---:|
| Source file | 1 MiB |
| Tokens | 65,536 |
| Generated assembly | 4 MiB |
| Read-only string data | 512 KiB |
| Local variables per scope | 1,024 |
| Functions | 256 |
| Parameters per function | 16 |
| Nested lexical scopes | 64 |
| Nested `jagah bhai` regions | 64 |
| Nested loops | 64 |
| Identifier length | 63 bytes |

See [Compiler internals](compiler-internals.html) for how these limits map to
the implementation.
