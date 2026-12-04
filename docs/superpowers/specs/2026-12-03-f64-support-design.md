# f64 support — design

**Status:** proposed, awaiting approval
**Date:** 2026-12-03
**Scope:** Phase B — 64-bit floating point first; 32-bit floating point follows later.

## Intent

Bhailang currently has integers, booleans, strings, buffers, and arenas, but no
floating-point values. The language should support real decimal numbers in a
way that fits the existing tagged value model and keeps generated programs
statically linked with no libc.

This phase adds `f64` (IEEE-754 binary64). It deliberately does **not** add
`f32` yet, but reserves everything needed so `f32` can be added without
changing the value layout or breaking `f64` programs.

The same work adds the full, reviewable grammar to the repository:
`grammar/bhailang.ebnf` plus a generated `docs/grammar.html` page. The grammar
describes the language as implemented after this change. `f32` is documented as
reserved, not accepted.

## Why phase B

Adding both widths at once doubles the runtime matrix: two payload encodings,
two conversion directions, mixed-width arithmetic, and two printing paths. The
hard parts are the same for both widths:

1. parsing decimal literals into IEEE bits without libc, and
2. turning IEEE bits back into readable decimal text without libc.

Phase B proves those two parts with `f64`, which is also the natural default for
unsuffixed literals. `f32` then becomes a second tag and a second set of
conversions, not a second design.

## Goals

- `f64` values with IEEE-754 binary64 semantics.
- Decimal literals with optional fraction and exponent.
- `f64` type annotations, `f64(expr)` casts, and assignment casts.
- Mixed integer/float arithmetic with clear promotion rules.
- Float comparisons, truthiness, unary negation, and string concatenation.
- Float printing without libc.
- Float-to-integer casts with defined out-of-range behaviour.
- Full grammar file and docs page.
- End-to-end tests covering values, errors, and printing.
- No new shared-library dependency; the compiler and generated programs remain
  static x86-64 Linux binaries.

## Non-goals

- `f32` implementation. The tag and lexical token are reserved; using `f32`
  produces a clear "not implemented in this release" compile error.
- Correctly rounded decimal-to-binary conversion for every possible literal.
  This phase targets at least 15 significant decimal digits, with common values
  matching the host's correctly rounded result. The exact guarantee is stated
  below.
- Shortest round-trip float printing. Printing uses a documented fixed/scientific
  format instead.
- `f64("1.5")` string parsing, `f64(nalla)`, or conversions from buffers/arenas.
- Floating-point `%` (`fmod`) or bitwise/shift operations.
- Hexadecimal float literals.
- SIMD/vector floats, `long double`, or decimal floating point.
- Structs, protocols, interfaces, or traits. Those are separate work.

## Constraints

- The compiler is a single-pass recursive-descent compiler written in Intel
  x86-64 assembly. It emits assembly, then invokes `as` and `ld`.
- Runtime values use `rax` = tag, `rdx` = payload. Binary operators receive the
  left tag/payload in `rdi`/`rsi` and the right tag/payload in `rdx`/`rcx`.
- Tags 0–8 are already used:
  `0 nalla`, `1 integer`, `2 boolean`, `3 string`, `4 i8`, `5 i16`, `6 i32`,
  `7 buffer`, `8 arena`.
- Generated programs are static and have no libc. Float arithmetic, conversion,
  and formatting must use SSE/x87 instructions and Linux syscalls only.
- SSE2 is part of the x86-64 baseline, so `movq`, `movd`, `cvtsi2sd`,
  `cvttsd2si`, `addsd`, `subsd`, `mulsd`, `divsd`, and `ucomisd` are available
  without feature checks.
- Source, token, symbol, function, scope, and loop limits stay unchanged unless
  a change is explicitly noted.

## Approaches considered

### A. Full `f32` + `f64` now

Implement both widths and all mixed-width rules in one change.

- **Pros:** one release, no migration.
- **Cons:** two payload encodings, two operation paths, two print paths, and a
  much larger test matrix before the literal parser and formatter are proven.
- **Verdict:** rejected for this phase. The user chose to start with `f64`.

### B. `f64` first with reserved `f32` space (chosen)

Implement `f64` fully. Reserve tag 10 and the `f32` keyword so a later phase can
add the second width without changing existing programs.

- **Pros:** proves the expensive parts with one width; keeps the value layout
  stable; gives users useful decimal numbers sooner.
- **Cons:** `f32` users must wait; the runtime still grows by roughly the same
  amount eventually.
- **Verdict:** chosen.

### C. Boxed float objects or string-only floats

Store floats as heap objects or as formatted strings.

- **Pros:** could reuse string handling.
- **Cons:** breaks the scalar value model, makes arithmetic allocate, and does
  not give IEEE semantics. It is slower and harder to reason about.
- **Verdict:** rejected.

## Chosen design

### 1. Value representation

Add:

```text
TAG_F64 = 9    payload: IEEE-754 binary64 bits in rdx
TAG_F32 = 10   reserved for the next phase; not produced by this release
```

An `f64` value is an immutable scalar. It is never heap-allocated. The existing
16-byte local/parameter slot layout is unchanged: one qword tag, one qword
payload.

`nalla` remains tag 0. Type annotations only control how values are stored;
they do not add static typing to expressions. An `f64` variable declared without
an initialiser stores `nalla`, exactly like the existing typed-integer
behaviour. Reads of that variable are ordinary dynamic reads: `x + 1` follows
the integer path until `x` is assigned an `f64`, while `x + 1.0` selects the
float path and fails with `invalid operand types` because `nalla` is not a
numeric operand.

Assigning `nalla` to an `f64`-typed variable is a runtime error, because the
assignment goes through the same cast as `f64(nalla)`. The only way a typed
`f64` variable holds `nalla` is a declaration without an initialiser.

### 2. Lexical syntax

Add a `float` token. A float literal is:

```ebnf
float_literal =
      digits "." [ digits ] [ exponent ]
    | "." digits [ exponent ]
    | digits exponent ;

exponent = ( "e" | "E" ) [ "+" | "-" ] digits ;
digits   = digit { digit } ;
```

Examples:

```bhai
1.5
0.0
.5
1.
1e3
1.5e-2
2E+10
```

Rules:

- A literal containing `.` or an exponent is `f64`.
- A bare integer such as `42` stays an integer. Use `f64(42)` to convert.
- `-1.5` is unary minus applied to the `f64` literal `1.5`, not part of the
  literal token.
- An exponent marker must be followed by at least one digit, optionally after a
  sign. `1e` and `1e+` are lexer errors.
- A lone `.` remains a lexer error. `1..2` lexes as `1.` then `.2` and fails in
  the parser; there is no range operator.
- Hexadecimal floats are not supported. `0x10` remains an integer.
- There is no `f32`/`f64` suffix. `1.5f64` is not accepted. Use `f64(1.5)` if a
  cast is ever needed; in this phase every decimal literal is already `f64`.
- `f32` is reserved. Writing it in a type or cast position produces a compile
  error that says `f32 is reserved for a future release; use f64`.

### 3. Compile-time literal conversion

The compiler converts the literal's raw text to IEEE-754 bits while parsing.
This cannot call libc.

Accepted accuracy:

- Up to 18 significant decimal digits are accumulated.
- Additional digits are ignored for the value; they do not cause a compile
  error.
- Common decimal values are expected to match the host's nearest binary64
  representation. Correct rounding for every 18-digit input is not promised in
  this phase.
- A literal whose magnitude rounds to a finite binary64 value is accepted.
  Overflow — including a value at or above the round-to-infinity midpoint — is
  a compile error: `float literal out of range on line N`.
- Underflow is not an error. A non-zero literal smaller than the smallest
  subnormal rounds to positive zero; subnormal inputs such as `5e-324` are
  accepted and rounded to the nearest subnormal.
- `0e400`, `0.0e-400`, and `1e-400` are accepted and evaluate to positive zero.
  `1.8e308` is an overflow error.
- Exponent digits may be arbitrarily long. The converter must classify them as
  a finite value, zero, or overflow without overflowing its own arithmetic.
- A literal that is exactly zero is positive zero. `-0.0` is produced by unary
  negation at runtime.

The literal emitter writes:

```asm
    mov rax, 9
    mov rdx, <64-bit bits>
```

Implementation location: a new `src/f64_literal.s` included by `src/main.s`,
or an equivalent function in `src/parser.s` if the builder prefers to keep it
local. The design recommends a separate file because the routine is sizable and
testable in isolation.

### 4. Types, declarations, casts

New type spelling: `f64`.

```bhai
bhai ye hai pi: f64 = 3.14159;
bhai ye hai ratio: f64;          // nalla until assigned
bhai ye hai third = f64(1) / 3;  // cast an integer
ratio = 0.5;                     // assignment casts to f64
```

Declarations and assignments behave like existing typed declarations:

- `: f64` stores the type tag in the symbol table.
- An initialiser is converted to `f64` before storing.
- Later assignments convert to `f64` before storing.
- `f64(expr)` is a cast and can appear anywhere an expression can.
- `x = nalla` on an `f64`-typed variable is a runtime error. Only a declaration
  without an initialiser stores `nalla` directly.

Cast rules:

| Source | `f64(...)` result |
|---|---|
| `f64` | unchanged |
| integer tags (`1`, `4`, `5`, `6`) | nearest binary64 |
| boolean (`2`) | `0.0` or `1.0` |
| `nalla`, string, buffer, arena | runtime error: invalid operand types |

| Source | `i8/i16/i32/i64(...)` result |
|---|---|
| `f64` | truncate toward zero, then narrow/wrap like the existing integer casts |
| integer/bool | existing behaviour |
| NaN or outside int64 range | runtime error: `Runtime error: invalid float conversion` |

Truncation is toward zero: `i32(3.9)` is `3`, `i32(-3.9)` is `-3`.

Converting integers larger than 2^53 to `f64` loses precision. This is normal
IEEE behaviour and will be documented.

### 5. Arithmetic and truthiness

Operator dispatch order for `+`:

1. If either operand is a string, concatenate. This preserves the existing
   `"x" + value` behaviour, now including `f64` values via the formatter.
2. If either operand is `f64`, do float addition.
3. Otherwise do integer addition.

For `-`, `*`, and `/`, a float operand selects the float path.

In the float path, the valid numeric operands are `f64`, all integer tags
(`1`, `4`, `5`, `6`), and boolean (`2`). Booleans promote to `0.0` or `1.0`,
matching the cast table. Any other tag (`nalla`, string, buffer, arena) in the
float arithmetic path is a runtime error: `invalid operand types`.

Because string concatenation is checked first for `+`, `"x" + 1.5` concatenates
and does not raise a type error. `1.5 + nalla`, `1.5 - "x"`, and
`1.5 * buf_new(4)` are runtime type errors.

Rules:

- Result tag is always `f64` in this phase.
- Division by zero follows IEEE: `1.0 / 0.0` is `inf`, `-1.0 / 0.0` is `-inf`,
  and `0.0 / 0.0` is `nan`. Integer division by zero still terminates with the
  existing `division by zero` runtime error.
- `%`, `&`, `|`, `^`, `~`, `<<`, and `>>` with a float operand are runtime
  errors: `Runtime error: invalid operand types`.
- Unary `-` on `f64` flips the sign bit. Unary `+` is a no-op.
- `!` uses the truthiness rules below.

Truthiness:

- `+0.0` and `-0.0` are false.
- `nan` is true.
- Every other `f64` is true.

The implementation can test `f64` truthiness without SSE by shifting the
payload left by one bit; both signed zeros become zero, while `nan` and all
non-zero values stay non-zero.

### 6. Comparisons

Equality stays total; it never raises a type error.

`==` and `!=`:

- String comparison keeps its current content-based behaviour. If exactly one
  side is a string, the result is false.
- `nalla` equals only `nalla`; `nalla` against anything else is false.
- If either side is `f64` and the other is `f64`, an integer tag, or boolean,
  compare numerically. Integer and boolean operands convert to `f64`.
- If either side is `f64` and the other is `nalla`, string, buffer, or arena,
  `==` is false and `!=` is true. No payload or pointer bits are compared.
- `nan == nan` is false, `nan != nan` is true.
- `-0.0 == 0.0` is true.

`<`, `<=`, `>`, `>=`:

- If either side is `f64`, compare numerically. The other operand must be
  `f64`, an integer tag, or boolean; convert it to `f64`. Any other tag is a
  runtime error: `invalid operand types`. This prevents `1.5 < "x"` from
  silently comparing bits or pointers.
- `nan` makes every ordered comparison false.
- Integer/integer comparisons keep the existing signed payload comparison.
- String/string ordering keeps its current pointer comparison, which is already
  documented as not meaningful for text. This phase does not change it.

### 7. Built-ins and indexing

An `f64` is valid only where a numeric value is accepted: arithmetic, numeric
comparison, casts, truthiness, and string conversion/printing.

Any argument or operand position that expects an integer, size, index, file
descriptor, address, port, count, or byte value rejects `f64` with
`Runtime error: invalid operand types`. The runtime must check the tag before
using the payload; it must never silently use the low bits of the double.

This applies at least to:

- `argv(index)`
- `buf_new(size)` and `buf_push(buffer, value)`
- string and buffer indexes, including the value in `buffer[index] = value`
- integer arguments of `file_*`, `net_*`, `syscall`, `exit_bhai`, and `arena_*`
- `arena_alloc(arena, size)`

String, buffer, and arena argument positions keep their existing tag checks.
`len` already rejects non-string, non-buffer values and therefore rejects `f64`.

### 8. Printing and string conversion

`__bhai_val_to_str` gains an `f64` branch. `bol bhai` and string concatenation
both use it, so they print floats identically.

Output format:

- `nan`, `inf`, and `-inf` are printed by name.
- Negative zero prints as `0`.
- For `1e-6 <= |x| < 1e15`, use fixed-point notation with up to 6 fractional
  digits. Trailing zeros are removed. A zero fraction prints no decimal point.
  Examples: `1.0 -> "1"`, `1.5 -> "1.5"`, `0.25 -> "0.25"`,
  `1.0 / 3.0 -> "0.333333"`.
- Outside that range, use scientific notation with up to 6 significant digits
  and a lowercase `e`. Examples: `1e-7 -> "1e-7"`, `1.2e20 -> "1.2e20"`.
- Round half away from zero at the last printed digit.
- Printing is for humans; it does not guarantee a round-trip. Equality still
  uses the stored binary value. For example, `0.1 + 0.2` prints `0.3` but is not
  equal to `0.3`.

Implementation sketch:

1. Convert `f32`/`f64` payload to a binary64 value. In this phase only `f64`
   exists, so the payload is already binary64.
2. Detect `nan` with `ucomisd xmm0, xmm0`.
3. Extract and clear the sign bit; remember the sign.
4. Detect infinity by comparing the absolute bits with `0x7ff0000000000000`.
5. Detect zero.
6. Choose fixed or scientific from the magnitude thresholds.
7. Build digits in a stack buffer, then allocate `len + 16` bytes with
   `__bhai_alloc`, write the length at offset 0, copy the bytes to offset 8, and
   append a NUL. This matches the existing string object layout.

### 9. Grammar and documentation

Add the full grammar as:

- `grammar/bhailang.ebnf` — canonical machine-readable grammar.
- `docs/src/grammar.md` — explanatory page that includes the grammar file and
  documents lexical quirks, precedence, and limits.
- `scripts/build-docs.mjs` — add the grammar page to the navigation and support
  a simple `<!-- include:grammar/bhailang.ebnf -->` directive so the page and
  the canonical file cannot drift.

The grammar must cover:

- Character-level lexical rules: whitespace, comments, identifiers, integers,
  float literals, strings and escapes, keywords, multi-word keywords, and
  operators.
- Token-level syntax: program, top-level items, functions, every statement,
  blocks, declarations, assignments, and the full expression precedence chain.
- `f64` in the type production and `f64(expr)` in the cast production.
- `f32` listed as reserved, with a note that the current compiler rejects it.

Existing documentation to update:

- `docs/src/language-reference.md`: types table, literals, operators, casts,
  truthiness, equality, printing, and the grammar section link.
- `docs/src/compiler-internals.md`: tag table and value convention.
- `docs/src/testing-and-troubleshooting.md`: replace the "no floating point"
  FAQ answer.
- `docs/src/builtins.md`: state that any argument position expecting an
  integer, size, index, file descriptor, address, port, count, or byte value
  rejects `f64` with `Runtime error: invalid operand types`.
- `docs/src/examples.md`: add the new float example.
- `man/bhaic.1`: add `f64`, literals, and the new runtime errors.
- `README.md`: mention floating-point support.

### 10. Error behaviour

New or changed messages:

| Situation | Message |
|---|---|
| `f32` used | `: 'f32' is reserved for a future release; use 'f64'` |
| Float literal exponent malformed | `Lexer error on line N: invalid float exponent` |
| Float literal out of range | `Syntax error on line N: float literal out of range` |
| Float-to-int NaN/out-of-range | `Runtime error: invalid float conversion` |
| `%`/bitwise/shift with float | `Runtime error: invalid operand types` |
| `f64(...)` on unsupported value | `Runtime error: invalid operand types` |

## Files expected to change

| File | Change |
|---|---|
| `src/constants.s` | `TOK_FLOAT`, `TOK_F64`, `TOK_F32`, `TAG_F64`, reserved `TAG_F32` |
| `src/lexer.s` | scan decimal floats and exponents; recognise `f64`/`f32` keywords |
| `src/codegen.s` | emit a 64-bit immediate in hex/decimal without sign ambiguity |
| `src/parser.s` | float primary, `f64` type, `f64` cast, `f32` rejection |
| `src/f64_literal.s` (new) | compile-time decimal text to binary64 bits |
| `src/runtime_emit.s` | float arithmetic, comparisons, truthiness, casts, formatter |
| `src/main.s` | include the new source file |
| `Makefile` | add the new source file to `SRCS` |
| `examples/13_floats.bhai` (new) | worked example |
| `test.sh` | positive and runtime-error float tests |
| `grammar/bhailang.ebnf` (new) | full grammar |
| `docs/src/grammar.md` (new) | grammar page |
| `scripts/build-docs.mjs` | nav entry and grammar include |
| docs listed in section 9 | content updates |

## Testing and acceptance

### Positive tests

- Literals: `3.14`, `.5`, `1.`, `1e3`, `1.5e-2`.
- Printing: `1.0 -> 1`, `1.5 -> 1.5`, `1.0 / 3.0 -> 0.333333`,
  `1e-7 -> 1e-7`, `1.2e20 -> 1.2e20`.
- Arithmetic: `+`, `-`, `*`, `/` with floats and with mixed int/float operands.
- Unary minus and unary plus.
- Comparisons: `==`, `!=`, `<`, `<=`, `>`, `>=`, including `-0.0 == 0.0`.
- Equality with non-numeric values: `1.5 == "x"` is false, `1.5 != "x"` is
  true, `1.5 == nalla` is false.
- Boolean promotion: `1.5 + sahi` is `2.5`.
- NaN: `0.0 / 0.0` prints `nan`; equality with itself is false; ordered
  comparisons are false; truthiness is true.
- Infinity: `1.0 / 0.0` prints `inf`, `-1.0 / 0.0` prints `-inf`.
- Literal underflow: `1e-400` prints `0`; `5e-324` is accepted as a subnormal.
- Casts: `f64(42)`, `i32(3.9)`, `i32(-3.9)`, `i8(127.9)`.
- Typed declarations and assignment casts.
- String concatenation: `"pi=" + 3.14`.
- Truthiness: zero false, non-zero true, `!0.0` true.

### Error tests

- `f32` in a declaration or cast produces the reserved error.
- `%`, `&`, `|`, `^`, `~`, `<<`, `>>` with a float produce the runtime type
  error.
- Ordered comparison of `f64` with `nalla`, string, buffer, or arena produces
  `invalid operand types`.
- Float arithmetic with `nalla`, string, buffer, or arena produces
  `invalid operand types` (except `+` with a string, which concatenates).
- `f64` passed to an integer/byte built-in or index position produces
  `invalid operand types`: `argv(1.5)`, `buf_new(1.5)`, `buf_push(b, 1.5)`,
  `s[1.5]`, `b[1.5] = 65`, `exit_bhai(1.5)`, `syscall(1.5)`, and
  `arena_alloc(a, 1.5)`.
- Assigning `nalla` to an `f64`-typed variable produces
  `invalid operand types`.
- NaN or out-of-range float-to-int cast produces the invalid-conversion error.
- Malformed exponent and overflowing literal produce compile errors; an
  underflowing literal does not.

### Acceptance criteria

- `./test.sh` passes with the existing tests plus the new tests.
- The compiler still builds with `as src/main.s -o bhaic.o && ld bhaic.o -o bhaic`.
- `file bhaic` reports a statically linked x86-64 executable; `ldd` reports
  "not a dynamic executable".
- A generated program using floats is also statically linked.
- `node scripts/build-docs.mjs` succeeds and the grammar page is in the nav.
- `actionlint` still passes the release workflow (no workflow change expected,
  but the check is cheap).
- `sha256sum -c` passes for any rebuilt release artifacts, if a release is cut.

## Risks and mitigations

| Risk | Mitigation |
|---|---|
| Decimal literal conversion is inaccurate | Limit to 18 accumulated digits, test common values against expected binary64 output, document the guarantee. |
| No libc means no `printf`/`strtod` | Hand-written literal parser and formatter; keep both in isolated functions with unit-style CLI tests. |
| SSE register use in the compiler | The compiler currently uses no xmm registers; keep float literal parsing self-contained and do not rely on xmm values across unrelated calls. |
| NaN flag handling is easy to get wrong | Use `ucomisd` plus an explicit `jp` unordered branch in every comparison; add NaN tests. |
| Float printing hides binary rounding | Document that printing is for humans and equality uses stored bits; include the `0.1 + 0.2 != 0.3` example. |
| `-0.0` truthiness/printing | Test signed zero explicitly; print it as `0`; treat it as false. |
| `f32` reserved token breaks existing identifiers | `f32` was not a keyword before, so code using it as an identifier would break. This is acceptable for a pre-1.0 language; document it in the release notes. |
| Large int ↔ float conversions lose precision | Document; test values around 2^53. |
| A float slips into an integer/byte built-in and its bits are used as a value | Audit every built-in and index entry point; add tag checks and negative tests for each. |

## What is left to the builder

- Exact assembly implementation of the literal parser and formatter.
- Stack-buffer sizes and scratch-register choices.
- Whether to share conversion helpers between casts and arithmetic, as long as
  the calling convention above is respected.
- Exact wording of new error strings, consistent with existing style.
- Test vector details beyond the examples above.
- Whether to add a Hinglish alias for `f64` (for example `dashamlav`). This is
  **not** part of the approved scope; the builder should not add it without a
  new request.

## Approval checklist

- [ ] `f64` only; `f32` reserved and rejected.
- [ ] Decimal literals default to `f64`; forms listed in section 2.
- [ ] Literal overflow is a compile error; underflow rounds to zero.
- [ ] Mixed arithmetic promotes to `f64`; booleans promote to `0.0`/`1.0`;
      non-numeric operands are runtime errors.
- [ ] `%`, bitwise, and shifts on floats are errors.
- [ ] Division by zero follows IEEE.
- [ ] Equality is total; ordered comparisons with non-numeric values error.
- [ ] Built-ins and indexes reject `f64` in integer/byte positions.
- [ ] Assigning `nalla` to an `f64`-typed variable is an error.
- [ ] Printing uses fixed/scientific form described in section 8.
- [ ] Float-to-int conversion errors on NaN/out-of-range.
- [ ] Full grammar file and docs page included.
- [ ] No compiler implementation or release until this design is approved.
