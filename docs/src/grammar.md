# Grammar

This page is the exact grammar accepted by `bhaic`. The canonical file is
[`grammar/bhailang.ebnf`](https://github.com/AnuragAmbuj/bhailang/blob/mainline/grammar/bhailang.ebnf);
the copy below is generated from it so the two cannot drift.

> **Reading EBNF.** `=` defines a rule, `,` means “followed by”, `|` means “or”,
> `[ ]` means optional, `{ }` means repeated zero or more times, and `"..."` is
> a literal terminal.

## The full grammar

<!-- include:grammar/bhailang.ebnf -->

## How to read it

The grammar is split into two layers.

1. **Lexical rules** turn characters into tokens: identifiers, numbers,
   strings, comments, and the multi-word keywords.
2. **Syntactic rules** arrange those tokens into programs, statements, and
   expressions.

`bhaic` is a single-pass recursive-descent compiler. The expression rules are
written lowest-precedence first, matching the order in which the parser calls
them. That makes the grammar a direct description of the implementation rather
than an idealised language.

### Multi-word keywords

`hi bhai`, `bhai ye hai`, `agar bhai`, and the other multi-word keywords are
single tokens. The words may be separated by spaces, tabs, or line breaks, but
not by comments:

```bhai
hi bhai          // valid
hi
bhai             // also valid
hi /* x */ bhai  // not a keyword pair: a parse error
```

### Numeric literals

- `42` and `0x2A` are ordinary 64-bit integers.
- `1.5`, `.5`, `1.`, `1e3`, and `1.5e-2` are `f64` literals.
- A sign is not part of a numeric literal. `-1.5` is unary minus applied to
  the `f64` literal `1.5`.
- `1..2` has no range meaning. It lexes as `1.` followed by `.2` and fails in
  the parser.
- `f32` is reserved. It is listed here so tooling can recognise it, but this
  release rejects it with a clear compile error.

### Strings and escapes

Strings may use single or double quotes. The lexer records the raw bytes; the
runtime expands the documented escapes when the string is used. A string may
not contain an unescaped newline.

### Statements and expressions

Almost everything is a statement. The two exceptions are the program wrapper
(`hi bhai ... bye bhai`) and function declarations (`kaam bhai ...`), which may
appear only at the top level.

Expression statements are allowed, so `f();` is valid even though `f()` is a
call expression. Assignments are statements, not expressions: `a = b = c` does
not parse.

## Precedence at a glance

From lowest to highest:

| Level | Operators | Associativity |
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
| 11 | unary `-` `+` `!` `~` | right |
| 12 | call `()` and index `[]` | postfix |
| 13 | `.` field access and `.method()` call | postfix |

Parentheses override precedence anywhere an expression is allowed.

## Limits

The grammar has no fixed size, but the implementation does:

| Limit | Value |
|---|---:|
| Source file | 1 MiB |
| Tokens | 65,536 |
| Identifier length | 63 bytes |
| Parameters per function | 16 |
| Functions | 256 |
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
| Embedded modules | 9 |

See [Language reference](language-reference.html) for the meaning of each
production and [Compiler internals](compiler-internals.html) for how the limits
map to buffers.
