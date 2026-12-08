# Value structs, protocols, and embedded modules — design

**Status:** proposed, awaiting approval
**Date:** 2026-12-05
**Scope:** Stacked work after `f64`: value structs, protocol-typed contracts, explicit
imports, and an embedded safe standard library. This document covers three
implementation layers (PRs #3, #4, #5) and the unified tip PR (#6).

## Intent

Bhailang can already hold integers, booleans, strings, buffers, arenas, and
`f64` values. It has no way to group related data, no way to state a contract
that different types can satisfy, and no standard library beyond raw built-ins.
Every file operation, network operation, or arena operation is a direct,
unchecked call.

This work adds:

1. **Value structs** — fixed-size, inline aggregates with no heap allocation for
   the struct itself. They are copied on assignment, parameter passing, and
   return.
2. **Protocols** — named contracts that a struct can explicitly implement. A
   protocol can be used as the type of a variable, parameter, or return value.
   A protocol value is an inline tagged union with a dispatch-table pointer and
   an inline payload. No heap, no aliasing.
3. **Explicit imports and embedded modules** — `mangao bhai "io";` brings in a
   standard module that is written in Bhailang, embedded into `bhaic` at build
   time, and emitted only when imported. The first modules wrap file and string
   operations in safer, result-returning functions.

The language keeps its Hinglish dialect, its static x86-64 output, its docs
site, its manpage, and its `.deb`/`.rpm` releases.

## Why now

The existing value model is a pair: `rax` = tag, `rdx` = payload. That works
for scalars but cannot represent a group of fields without heap allocation.
Structs are the missing foundation. Protocols are only meaningful once structs
exist, because a protocol describes methods implemented by structs. A safe
standard library is only useful once it can return structured results
(`ok`, `data`, `err`) instead of sentinel integers or `nalla`.

Building these in this order keeps every layer reviewable:

- structs prove inline layout, sizing, copy semantics, and calling conventions;
- protocols reuse that layout and add one dispatch-table indirection;
- modules reuse both and add source embedding and safe wrappers.

## Goals

- `dhancha bhai` value structs with scalar, `shabd`, and nested-struct fields.
- Fixed, compile-time-known struct layout and size; **zero heap allocation for
  the struct itself**.
- Value semantics for assignment, parameter passing, and return.
- Struct methods with an explicit `khud` receiver.
- `niyam bhai` protocols with method signatures and explicit struct
  implementation.
- Protocol-typed variables, parameters, and return values, including runtime
  dispatch.
- Protocol values that are inline, fixed-capacity, and heap-free.
- `mangao bhai "name";` imports with embedded, explicitly selected modules.
- A safe `io` module and a safe `paath` module written in Bhailang.
- Result structs such as `{ ok, data, err }` for safe operations.
- Documentation with memory-use recommendations and best practices.
- Grammar, docs pages, manpage, examples, and end-to-end tests for every layer.
- The compiler and generated programs remain statically linked x86-64 ELF
  binaries with no shared-library dependency.

## Non-goals

- Heap-allocated, reference-counted, or garbage-collected structs.
- Mutable aliasing of structs through pointers or references.
- Recursive structs, self-referential structs, or structs containing themselves
  directly or indirectly.
- Buffers, arenas, `nalla`, or dynamic values as struct fields.
- Protocol values as struct fields. Protocol-typed variables, parameters, and
  returns are supported; protocol fields are deferred.
- Nil protocol values. A protocol-typed variable must hold a real implementing
  struct; assigning `nalla` is a compile error.
- Structural typing ("if it has the methods, it implements the protocol").
  Implementation is explicit and nominal.
- Operator overloading, struct equality, struct printing, struct arithmetic, or
  indexing into a struct.
- Generics, inheritance, or open protocol extension.
- User-file imports (`mangao bhai "./file.bhai";`) in this phase. Only embedded
  modules are importable.
- A safe networking module in this phase. Raw `net_*` stays available and
  documented as unsafe.
- Dead-code elimination inside an imported module. Only imported modules are
  emitted; every function in an imported module is emitted.
- Changing the existing scalar value model or the `f64` work.

## Anti-goals

The design fails if any of these are true:

- Constructing, assigning, passing, or returning a struct allocates heap memory
  for the struct itself.
- A protocol value allocates heap memory or aliases the original struct.
- Protocol dispatch requires a linear search, hash table, or boxing.
- A protocol variable's size depends on a struct declared later in a way that
  silently changes its layout.
- Strings in structs dangle after returning from a `jagah bhai` region.
- Importing one module pulls in code from a different module.
- The safe stdlib is materially slower than the raw built-ins for the same
  operation (beyond one function call and result copying).
- Existing programs that do not use the new features change meaning or stop
  compiling, except for documented new-keyword collisions.

## Constraints

- The compiler is a single-pass recursive-descent compiler written in Intel
  x86-64 assembly. It emits assembly, then invokes `as` and `ld`.
- Runtime values use `rax` = tag, `rdx` = payload. Binary operators receive the
  left tag/payload in `rdi`/`rsi` and the right tag/payload in `rdx`/`rcx`.
- Existing tags: `0 nalla`, `1 integer`, `2 boolean`, `3 string`, `4 i8`,
  `5 i16`, `6 i32`, `7 buffer`, `8 arena`, `9 f64`, reserved `10 f32`.
- `SYMBOL_SIZE` is currently 104: name[64], name_len@64, stack_offset@72,
  var_type@80, region_id@88, is_dead@96. Structs need a size field, so this
  table grows.
- Locals use positive `cur_stack_offset` values mapped to `[rbp - offset]`;
  parameters use negative offsets mapped to `[rbp + offset]`. Each current local
  slot is 16 bytes.
- Function parameters are currently untyped identifiers. Struct and protocol
  parameters require optional `: type` annotations.
- Generated programs are static and have no libc. Copy, zero, and dispatch
  helpers must be hand-written assembly using Linux syscalls only.
- SSE2 is part of the x86-64 baseline.
- Source, token, symbol, function, scope, and loop limits stay unchanged unless
  this document explicitly raises them.

## Terminology

| Hinglish | Meaning |
|---|---|
| `dhancha bhai` | struct declaration |
| `niyam bhai` | protocol (contract) declaration |
| `kaam bhai` | function or method declaration |
| `khud` | the receiver inside a struct method ("self") |
| `mangao bhai "io";` | import the embedded `io` module |
| `sach` | boolean type name |
| `shabd` | string type name |
| `naya` | not used; construction is `Point(x: 1, y: 2)` |

`sach` and `shabd` are new type keywords. They do not replace the existing
`sahi`/`galat` boolean literals or string literals.

## Approaches considered

### Struct representation

**A. Blocks of tagged 16-byte fields.** Each field stores a full `(tag,
payload)` pair. Simple and dynamic, but a two-field struct is 32 bytes plus
padding, and every field read carries a tag. Rejected: wasteful and contrary to
the memory-efficiency requirement.

**B. Compact, statically typed field layout (chosen).** Each field stores its
declared width: `i8` 1 byte, `i16` 2, `i32` 4, `i64`/`f64`/`shabd` 8, `sach` 1,
nested struct inline. Field reads reconstruct the runtime tag from the declared
type. Field writes cast to the declared type. The struct is one contiguous
block; assignment is a byte copy. Chosen: smallest layout, no heap, no per-field
tag storage, and the parser already tracks declared types.

**C. Heap-boxed structs with reference semantics.** Rejected: violates value
semantics, requires allocation, introduces aliasing and lifetime problems.

### Protocol representation

**A. Inline tagged union plus dispatch-table pointer (chosen).** A protocol value
is `[table_ptr][payload[max_implementor_size]]`. The table stores the concrete
struct type, the payload size, a promotion hook, and one function pointer per
protocol method. Dispatch is one indirect call. Boxed protocol values are
byte-copied; no heap and no aliasing.

**B. Compile-time contract labels only.** A protocol is only a static promise; it
cannot be the type of a variable or parameter. The user explicitly rejected
this.

**C. Heap boxing with per-value vtables.** Allocate the struct and store a
vtable pointer. Rejected: heap allocation, aliasing, and lifetime management.

**D. Dynamic linear search over implementors.** Rejected: dispatch must be O(1)
for the "efficient implementation" requirement.

### Module representation

**A. Explicit imports of embedded modules (chosen).** Module source lives under
`lib/`, is embedded into `bhaic` with `.incbin`, and is parsed only when
imported. Names are resolved through a module prefix. Only imported modules are
emitted.

**B. Always-on standard library.** Every program pays for every module. Rejected:
larger binaries, more symbols, no explicit dependency.

**C. User-file imports first.** More general, but requires file resolution,
search paths, and packaging rules. Deferred; the embedded-module machinery is a
subset that can grow into it.

## Chosen design

### 1. Type identities and storage

A type is represented internally by a 64-bit **type id**:

| Range | Meaning |
|---|---|
| `0` | dynamic (untyped) |
| `1`–`10` | existing scalar tags (`nalla` is not a valid storage type) |
| `0x1000 + index` | struct declared in the struct table |
| `0x2000 + index` | protocol declared in the protocol table |

New scalar type spellings:

| Spelling | Type id | Storage width (struct field) | Runtime tag on read |
|---|---|---|---|
| `i8` | 4 | 1 | 4 |
| `i16` | 5 | 2 | 5 |
| `i32` | 6 | 4 | 6 |
| `i64` | 1 | 8 | 1 |
| `f64` | 9 | 8 | 9 |
| `sach` | 2 | 1 | 2 |
| `shabd` | 3 | 8 (pointer) | 3 |

Assignment and explicit casts to the new types follow the same rules used for
struct fields:

- `sach(expr)` normalizes any value through `__bhai_truthy` and returns
  `sahi`/`galat`.
- `shabd(expr)` requires a string value (tag 3); any other value is
  `Runtime error: invalid operand types`. Use `"" + expr` when a string
  representation of a number or boolean is wanted.

`var_type` in the symbol table holds the type id. Existing scalar declarations
keep their current 16-byte tagged slot. Struct and protocol variables use a
sized slot described below.

The parser gains a **compile-time expression type** for expressions whose
storage must be known: identifiers, field accesses, struct literals, `khud`,
and function/method calls. This is not full static typing. Scalar expressions
keep their existing dynamic tag/payload semantics; the compile-time type is used
to decide struct/protocol layout, copy size, field offsets, method resolution,
and whether a struct/protocol value has been used in a scalar-only context.

Implementation warning: the existing `emit_type_cast` falls through to the
`i64` cast for any type id it does not recognise. Add explicit `sach` and
`shabd` cases, and never call `emit_type_cast` with a struct or protocol type id;
those assignments use the copy/box paths instead.

The symbol table grows to `SYMBOL_SIZE = 112`:

```text
name[64]        @ 0
name_len        @ 64
stack_offset    @ 72
var_type        @ 80
region_id       @ 88
is_dead         @ 96
var_size        @ 104      // bytes reserved in the frame; 16 for ordinary slots
```

### 2. Struct declarations

Syntax:

```ebnf
struct_decl   = "dhancha" "bhai" ident [implements] "{" field { field } "}" ;
implements    = "niyam" "bhai" ident { "," ident } ;
field         = ident ":" type ";" ;
```

Example:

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

- A struct must declare at least one field.
- A struct must be declared before it is used as a field type, variable type,
  parameter type, return type, or constructor.
- Struct names are type names. Declaring a variable, function, protocol, or
  module alias with the same name as a struct is a compile error.
- Field names are unique inside a struct.
- A field name may not equal a method name on the same struct.
- Field types are limited to `i8`, `i16`, `i32`, `i64`, `f64`, `sach`, `shabd`,
  and another already-declared struct. `buffer`, `arena`, `nalla`, dynamic, and
  protocol fields are rejected.
- Recursive containment is rejected (directly or indirectly).
- The total size must be at most **256 bytes**.
- A struct may declare at most **32 fields**.
- The compiler limits are 64 structs and 32 protocols per program.

Implementation representation: a struct descriptor table stores the name, field
count, total size, alignment, and, per field, the name, byte offset, type id,
and width. This table is compile-time only; it is not emitted into the program.

### 3. Struct layout

Fields are laid out in declaration order with natural alignment:

| Field type | Size | Alignment |
|---|---|---|
| `sach`, `i8` | 1 | 1 |
| `i16` | 2 | 2 |
| `i32` | 4 | 4 |
| `i64`, `f64`, `shabd` | 8 | 8 |
| nested struct | its size | its alignment (capped at 8) |

The struct's alignment is the maximum field alignment. The total size is rounded
up to that alignment. Padding bytes are zeroed on construction, assignment, and
protocol boxing so that copies are deterministic.

Example: `Point { x: i32; y: i32; }` is 8 bytes. `Line { start: Point; end:
Point; label: shabd; }` is 8 + 8 + 8 = 24 bytes.

Struct fields store values in their declared width, not as `(tag, payload)`
pairs. A field read reconstructs the runtime value:

```asm
; p.x where x is i32 at offset 0
movsxd rdx, dword ptr [rbp - <p_offset> + 0]
mov rax, 6
```

A field write casts to the field type and stores the payload bits. For `i8`,
`i16`, `i32`, `i64`, and `f64` this reuses the existing cast path. For `sach` it
normalizes through `__bhai_truthy` and stores one byte. For `shabd` it checks
that the value is a string (tag 3) and stores the 8-byte pointer. A type
mismatch in a `shabd` field is a runtime error (`invalid operand types`).

### 4. Struct construction and initialization

Construction uses a parenthesised, named-field form:

```bhai
bhai ye hai p: Point = Point(x: 1, y: 2);
bhai ye hai q = Point(y: 20, x: 10);        // order is free
```

Rules:

- Every field must be named exactly once. Missing, duplicate, and unknown fields
  are compile errors.
- Fields may appear in any order.
- Each value is converted to the field type using the same rules as assignment.
- `Point()` is invalid because empty structs are not allowed.
- A struct-typed variable **must be initialized at declaration**. `bhai ye hai
  p: Point;` is a compile error. This guarantees no uninitialized struct bytes.
- A declaration without an explicit type infers the struct or protocol type from
  a struct literal, a struct/protocol-typed variable, a field of a struct, or a
  function/method call with a declared struct or protocol return type. Scalar
  declarations keep their existing dynamic behaviour.
- A dynamic (untyped) variable may not be assigned a struct or protocol later.
  Declare it with the struct/protocol type or initialize it from a typed
  expression.

Construction allocates a temporary stack slot of the struct's size, zeroes it,
stores each field, and then copies the temporary to the destination (or
constructs directly into the destination when the builder can prove it is safe).
No heap allocation is involved.

### 5. Field access and assignment

Postfix dot syntax is added:

```bhai
p.x
p.x = 5;
line.start.y = 7;
```

Rules:

- The base of a field access must be a struct-typed variable, a field access
  chain, or `khud`. Field access on a call result is deferred; in v1 assign the
  call result to a struct-typed variable first, then access its fields.
- The field must exist and be visible.
- Assigning to a field casts to the declared field type.
- Reading a nested struct field yields an lvalue of the nested struct type; it
  cannot be printed, compared, used in arithmetic, or passed to a scalar
  parameter.
- Struct values support `=` only. `==`, `!=`, `<`, arithmetic, `bol bhai`,
  indexing, and casts are compile errors for struct operands.
- Field access on a protocol value is a compile error. Protocols expose methods
  only.

Struct assignment copies exactly `size` bytes:

```asm
lea rdi, [rbp - <dst>]
lea rsi, [rbp - <src>]
mov rdx, <size>
call __bhai_mem_copy
```

The copy is value semantics: after `q = p`, changing `p.x` does not change
`q.x`. String fields are copied as pointers; strings are immutable, so sharing
the string object is safe (subject to the lifetime rule in section 13).

### 6. Struct methods and `khud`

Methods are declared at top level, after their struct:

```bhai
dhancha bhai Point {
    x: i32;
    y: i32;
}

kaam bhai Point.length2(): i32 {
    wapas bhai khud.x * khud.x + khud.y * khud.y;
}

kaam bhai Point.moved(dx: i32, dy: i32): Point {
    wapas bhai Point(x: khud.x + dx, y: khud.y + dy);
}
```

Rules:

- `kaam bhai Type.method(...)` declares a method on the already-declared struct
  `Type`.
- The receiver is available as `khud`, statically typed as `Type`.
- `khud` is only valid inside a method body. Using it elsewhere is a compile
  error.
- `khud` may be used in field access, passed as a struct value, or returned.
- Method names are unique per struct and may not collide with field names.
- A method must be declared before its first call, matching the existing
  function-before-use rule.
- Methods are not global functions. `length2()` without a receiver is a compile
  error.
- Method calls use postfix dot syntax: `p.length2()`, `p.moved(1, 2)`, and
  `khud.moved(1, 2)`.
- The receiver is not counted as an argument and is not written in the call.
- Methods may take normal parameters and may return scalars, structs, or
  protocols.

`khud` is compiled to a hidden local holding a pointer to the receiver struct.
Field accesses through `khud` use the same layout as any other struct. Method
symbols are mangled (for example `__bm_Point_length2`) because a dot is not
valid in an emitted assembly label; the struct method table maps the source
method name to the mangled label.

A direct struct method call passes the address of the receiver lvalue, so a
method that assigns to `khud.field` mutates the receiver in place:

```bhai
kaam bhai Point.shift(dx: i32) {
    khud.x = khud.x + dx;
}

p.shift(3);       // p.x changes
q = p;            // q is a copy
p.shift(1);       // q is unchanged
```

Struct assignment, parameter passing, and return still copy. A protocol method
call passes the address of the payload inside the protocol value, so mutations
affect that boxed payload and never the original struct. A method that should
not mutate simply does not assign to `khud` fields; a method that returns a
modified copy constructs a new struct.

### 7. Protocol declarations and implementation

Syntax:

```ebnf
protocol_decl = "niyam" "bhai" ident "{" { method_sig } "}" ;
method_sig    = "kaam" "bhai" ident "(" [ param_list ] ")" [ ":" type ] ";" ;
param_list    = param { "," param } ;
param         = ident [ ":" type ] ;
```

Example:

```bhai
niyam bhai Shape {
    kaam bhai area(): f64;
    kaam bhai name(): shabd;
}

dhancha bhai Circle niyam bhai Shape {
    r: f64;
}

dhancha bhai Rect niyam bhai Shape {
    w: f64;
    h: f64;
}

kaam bhai Circle.area(): f64 {
    wapas bhai 3.141592653589793 * khud.r * khud.r;
}

kaam bhai Circle.name(): shabd {
    wapas bhai "circle";
}

kaam bhai Rect.area(): f64 {
    wapas bhai khud.w * khud.h;
}

kaam bhai Rect.name(): shabd {
    wapas bhai "rect";
}
```

Rules:

- A protocol must be declared before any struct that implements it.
- A protocol declares between 1 and 16 methods.
- Method order in the protocol declaration defines dispatch slot order.
- Method signatures are compared nominally and exactly: name, parameter count,
  parameter types, and return type must match. Parameter names may differ.
- A struct claims a protocol with `niyam bhai Name` in its declaration. A struct
  may implement multiple protocols.
- Implementation is explicit. Having a matching method without the `niyam bhai`
  clause does **not** implement the protocol.
- A struct that claims a protocol must define every method with a matching
  signature before the protocol is first used as a type.
- A missing, extra-in-signature, or duplicate method is a compile error.
- A method required by two protocols must have one identical signature and one
  implementation.
- Protocol names and struct names share the type namespace and may not collide.
- Protocol method bodies are ordinary struct method bodies. There is no separate
  "protocol implementation" block.
- Protocol method signatures may use scalar types (`i8`…`i64`, `f64`, `sach`,
  `shabd`) and struct types that are already declared. They may not use protocol
  types in v1; this avoids a protocol depending on its own frozen payload size.

Ordering rule (important): **all structs that implement a protocol, and all methods
those structs need for that protocol, must be declared before the protocol is
first used as a type.** The first use fixes the maximum payload size. A protocol
must have at least one implementor at that point. A later implementor is rejected
with the ordering error regardless of its size; the compiler does not grow or
re-freeze the payload. The `implementor exceeds protocol payload` check remains
as a defensive internal check and should be unreachable in a correctly ordered
program. This keeps single-pass sizing deterministic.

### 8. Protocol values and dispatch

A protocol-typed value has the layout:

```text
offset 0                  dispatch table pointer (always non-null)
offset 8                  inline payload, max_implementor_size bytes
```

The value's total size is `8 + max_implementor_size`, rounded up to 8. It is at
most **264 bytes** (`8 + 256`). The payload holds a byte-for-byte copy of the
concrete struct.

The dispatch table for each `(protocol, implementor)` pair has the layout:

```text
offset 0                  concrete struct type id
offset 8                  payload size (struct size)
offset 16                 promotion function pointer (or 0)
offset 24 + 8*i           method i function pointer
```

Protocol assignment and initialization:

```bhai
bhai ye hai c: Circle = Circle(r: 1.0);
bhai ye hai s: Shape = c;            // boxes a copy of c
bhai ye hai t: Shape = c;            // independent copy
c.r = 2.0;                           // s and t are unchanged
```

Rules:

- A struct value may be assigned, passed to a parameter, or returned where a
  protocol type is expected only if the struct explicitly implements that
  protocol.
- Assignment copies the table pointer and the payload, and zeroes the unused
  tail. It never stores a pointer to the source struct, so there is no aliasing.
  The copy uses `__bhai_proto_copy(dst, src, capacity)`, where `capacity` is the
  protocol's compile-time total size. The helper reads the concrete payload size
  from the source table, copies that many bytes, and zeros the rest up to
  `capacity`. Any protocol representation can be copied into any destination of
  the same protocol type, and unused bytes stay deterministic.
- A protocol value may be assigned only to the same protocol type.
- A protocol-typed variable must be initialized at declaration.
- `nalla` may not be assigned to a protocol type; the table pointer is never
  null in a well-formed program.
- Protocol values may not be compared, printed, used in arithmetic, indexed, or
  cast. There is no v1 downcast from a protocol value back to its concrete
  struct; keep the original struct if you need its fields.
- Protocol values may be passed to another protocol-typed parameter and returned
  from a protocol-returning function.
- Method dispatch is one indirect call:

```asm
; s.area(), dispatch slot 0
mov r10, <address of s payload>
mov r11, <return slot>              ; only if the method returns a struct/protocol
mov rax, qword ptr [<address of s>] ; table pointer
call qword ptr [rax + 24 + 0]
```

The callee sees `khud` as a pointer to the payload. Because the payload is a
copy of the concrete struct, the same struct method implementation works for
direct and protocol calls.

If the table pointer is ever zero at runtime (only possible through a compiler
bug or hand-written assembly), a method call raises `Runtime error: nil protocol
value`.

### 9. Calling convention

Existing scalar calls are unchanged: each argument is a 16-byte `(tag, payload)`
pair pushed onto the stack; the callee loads parameters from `[rbp + offset]`;
scalar results return in `rax`/`rdx`.

Additions:

- **Struct argument:** pushed as `(TAG_REF, address_of_struct)` where `TAG_REF`
  is an internal compiler-only marker (tag 11). The callee copies the struct's
  bytes into a local slot during its prologue. Mutating the parameter inside the
  callee does not affect the caller.
- **Protocol argument:** the caller boxes a struct argument into a temporary
  protocol slot (or passes an existing protocol variable directly) and pushes
  `(TAG_REF, address)`. The callee copies the table pointer and payload into a
  local slot.
- **Scalar return:** unchanged, `rax`/`rdx`, but a declared scalar return type
  is cast/checked at each `wapas bhai` site just like a typed assignment.
- **Struct/protocol return:** the caller allocates a temporary slot and puts its
  address in `r11` immediately before the call. The callee saves `r11` at entry
  and copies the result into `[r11]`. The call expression's value is that
  temporary slot.
- **Method receiver:** the caller puts the receiver address in `r10` immediately
  before the call. The callee saves `r10` at entry into a hidden `khud` local.
- `r10` and `r11` are loaded only after all arguments are evaluated, because
  argument evaluation may call other functions and clobber them.
- The callee's prologue saves `r10`/`r11` before any call it makes.

The prologue of a function or method with struct/protocol parameters emits
copy code after `sub rsp, <frame>`:

```asm
lea rdi, [rbp - <local_slot>]
lea rsi, [rbp + <param_offset> + 8]  ; payload slot holds the source address
mov rdx, <size>
call __bhai_mem_copy
```

Typed scalar parameters (`i8`, `i16`, `i32`, `i64`, `f64`, `sach`, `shabd`) are
normalized in the prologue: load the `(tag, payload)` pair, apply the declared
cast or check, and store the normalized pair back into the parameter slot. This
is what makes `io.padho(path: shabd)` reject a non-string at runtime. Untyped
parameters are left unchanged.

Return slots and protocol argument temporaries are allocated with a new
`sym_alloc_hidden_sized(size)` helper. All allocations are rounded to 16 bytes so
the stack stays 16-byte aligned.

New runtime helpers:

| Helper | Inputs | Purpose |
|---|---|---|
| `__bhai_mem_copy` | `rdi` dst, `rsi` src, `rdx` size | byte copy for structs and prologues |
| `__bhai_mem_zero` | `rdi` dst, `rsi` size | zero a new struct/temporary/padding |
| `__bhai_proto_copy` | `rdi` dst, `rsi` src, `rdx` destination capacity | copy table pointer and actual payload, zero tail |
| `__bhai_proto_size` | `rdi` table pointer | read payload size |
| `__bhai_proto_promote` | `rdi` protocol address | call the table's promotion hook if present |
| `__bhai_struct_promote_<id>` | `rdi` struct address | generated per struct; promotes string fields |

All helpers are hand-written assembly with no libc.

Function metadata grows beyond the current `USER_FN_SIZE = 80` (name, length,
parameter count) to record, for each function or method:

- the return type id (0 = dynamic scalar);
- a 16-entry parameter type-id array (0 = dynamic scalar);
- a receiver struct id for methods (0 for plain functions);
- a method flag and dispatch index where needed.

A function that takes or returns a struct/protocol must declare the relevant
`: type` annotations. An untyped parameter is dynamic and may not receive a
struct/protocol value. Argument-count checking is unchanged.

### 10. Struct/protocol promotion across `jagah bhai`

Existing `wapas bhai` promotes a returned string or buffer into the caller's
arena before freeing a `jagah bhai` region. Structs and protocols extend this:

- When a function returns a struct from inside one or more `jagah bhai` regions,
  the compiler calls the struct's generated promotion helper. The helper walks
  the struct's `shabd` fields (including nested structs) and replaces each
  string with `__bhai_promote`'s copy in the caller's arena.
- When a function returns a protocol from inside a region, the compiler calls
  `__bhai_proto_promote`, which uses the concrete type's table entry to call the
  right struct promotion helper.
- Struct assignment does **not** promote. As with existing strings, assigning a
  region-allocated string to an outer variable inside the region is still the
  programmer's responsibility. This is documented and tested.

This keeps the existing escape rule working: a struct containing a string can
be returned from a `jagah bhai` block safely.

### 11. Imports and embedded modules

Syntax:

```ebnf
import = "mangao" "bhai" string ";" ;
```

Example:

```bhai
hi bhai

mangao bhai "io";
mangao bhai "paath";

bhai ye hai r = io.padho("notes.txt");
agar bhai r.ok {
    bol bhai r.data;
} warna bhai {
    bol bhai "galti: " + r.err;
}

bye bhai
```

Rules:

- User programs keep the existing `hi bhai`/`bye bhai` wrapper. Imports appear
  immediately after `hi bhai` and before any declaration or statement. Multiple
  imports are allowed.
- Module sources have no `hi bhai`/`bye bhai` wrapper and no imports; they contain
  declarations only.
- Duplicate imports are idempotent and do not duplicate code.
- The module name is the exact string content and must match an embedded module.
  v1 embeds `io` and `paath`. An unknown name is a compile error:
  `unknown module "name"`.
- Module names are simple lower-case ASCII identifiers (`[a-z][a-z0-9_]*`).
  Paths, dots, and slashes are not accepted. The text module is named `paath`
  rather than `shabd` so the module alias does not collide with the `shabd`
  type keyword.
- Modules may not import other modules in v1. A module may use built-ins and
  define its own private structs, protocols, and helper functions.
- A module contains only top-level declarations: structs, protocols, functions,
  and methods. It has no top-level statements and no `hi bhai`/`bye bhai`
  program block, so importing a module never runs code.
- Every top-level function and struct whose name does not start with `_` is
  exported as `module.name`. Names starting with `_` are private to the module.
  An exported struct carries its methods, so a user can call them on a value of
  that struct type. Module protocols are internal in v1 and are not exported.
- An import creates a module alias equal to the module name. The alias occupies
  the type/value namespace; declaring a variable, function, struct, or protocol
  with that name is a compile error.
- Module exports are accessed through the alias: `io.padho(...)`,
  `paath.kaato(...)`. Unqualified module names are not injected into the user
  namespace.
- Module struct types are written `io.PadhoNatija` in type positions. A
  declaration may infer the type from a module call, so most code does not need
  to spell it.
- Calling `io.padho` without `mangao bhai "io";` is a compile error:
  `module "io" is not imported`.
- Only imported modules are parsed and emitted. If a program imports only
  `paath`, no `io` function or struct appears in the generated assembly.
- Module source is not available at runtime. It is embedded into `bhaic` at
  build time with `.incbin` and compiled into the generated program.

Name mangling:

- Every top-level module symbol is emitted with a prefix:
  `__bhai_mod_<module>_<name>`.
- Module-internal references are resolved with the current module's prefix, so
  two modules may both define a private helper called `madad`.
- Exported functions and types are recorded in a module export table mapping the
  short name to the mangled name and signature.
- The user program never sees mangled names.

Sources and build:

- `lib/io.bhai` and `lib/paath.bhai` are ordinary Bhailang files.
- `src/main.s` includes them with `.incbin` plus start/end labels and an import
  descriptor table.
- `Makefile` adds `lib/io.bhai` and `lib/paath.bhai` as dependencies of the
  compiler object.
- Repository source builds need `lib/`. The release bundle and native packages
  ship the compiled `bhaic`, which already embeds the modules; they do not need
  `lib/` at runtime. If a source-only tarball is published later, it must include
  `lib/`.

Import parsing order:

- Imports are collected first.
- For each imported module, its tokens are parsed in module context before the
  user program.
- Module declaration errors report the module name and the module line.
- Struct/protocol ordering rules apply per compilation unit; a module may use
  its own structs and protocols, and may call built-ins.

### 12. Safe standard library, v1

The v1 modules are thin Bhailang wrappers over existing built-ins. They add
typed parameters, validated results, and no raw file descriptors in the common
path. They do not replace the raw built-ins; `syscall`, `file_*`, `net_*`,
`buf_*`, and `arena_*` remain available and documented as unsafe.

#### `io`

```bhai
dhancha bhai PadhoNatija {
    ok: sach;
    data: shabd;
    err: i32;
}

dhancha bhai LikhoNatija {
    ok: sach;
    likhe: i64;
    err: i32;
}

kaam bhai padho(path: shabd): PadhoNatija;
kaam bhai likho(path: shabd, data: shabd): LikhoNatija;
kaam bhai chhapo(data: shabd): LikhoNatija;
```

Semantics:

- `io.padho(path)` reads the whole file through `file_read_all(path)`. If the
  result is `nalla`, it returns `ok = galat`, `data = ""`, `err = -1`. Otherwise
  `ok = sahi`, `data` is the content, `err = 0`.
- `io.likho(path, data)` writes through `file_write_all(path, data)`. A
  non-negative byte count returns `ok = sahi`, `likhe = count`, `err = 0`; a
  negative result returns `ok = galat`, `likhe = 0`, `err = -result`.
- `io.chhapo(data)` writes `data` to standard output through
  `file_write(1, data, len(data))` and returns the same result shape.
- All parameters are typed, so passing a buffer or number to `io.padho` is a
  compile error at the call site when the argument's static type is known, and a
  runtime type error otherwise.

The module is deliberately path-based in v1. A safe fd-based read needs a way to
set a buffer's logical length after `file_read`; that is deferred.

#### `paath`

```bhai
dhancha bhai KaatNatija {
    ok: sach;
    data: shabd;
    err: i32;
}

kaam bhai lambai(s: shabd): i64;
kaam bhai jodo(a: shabd, b: shabd): shabd;
kaam bhai barabar(a: shabd, b: shabd): sach;
kaam bhai kaato(s: shabd, shuru: i64, lambai: i64): KaatNatija;
```

Semantics:

- `paath.lambai(s)` returns `len(s)`.
- `paath.jodo(a, b)` returns `a + b`.
- `paath.barabar(a, b)` returns `a == b`.
- `paath.kaato(s, shuru, lambai)` checks `shuru >= 0`, `lambai >= 0`,
  `lambai <= len(s)`, and `shuru <= len(s) - lambai` (this form avoids integer
  overflow in `shuru + lambai`). On failure it returns `ok = galat`,
  `data = ""`, `err = 1`. On success it allocates `buf_new(lambai)`, fills it
  with `b[i] = s[shuru + i]`, and returns the substring with `buf_to_str(b)`.
  This is O(n) with no repeated buffer growth.

Performance: each call is one Bhailang function call plus the underlying
built-in. For file and string sizes that matter, the wrapper cost is negligible.
No extra full-buffer copy is introduced beyond what the built-ins already do.

### 13. Memory model and best practices

These rules are written into the docs page:

- A struct is inline stack memory. Constructing, copying, passing, and returning
  it does not call the allocator.
- Copying a struct copies its string fields as pointers. The string data is not
  copied. This is cheap but creates a shared, immutable reference.
- A protocol value reserves `8 + largest_implementor` bytes. Keep implementors
  small, and avoid placing a 256-byte struct in a protocol with many small
  implementors.
- Every struct/protocol local lives for the whole function frame. Deep recursion
  with large structs grows the stack quickly. Prefer small structs and avoid
  large protocol locals in recursive functions.
- Do not concatenate strings in a loop. Each `+` allocates a new string. Use a
  buffer with `buf_push` and convert once with `buf_to_str`.
- Use `jagah bhai` for temporary allocations inside loops. Everything allocated
  in the region is reclaimed when the region ends.
- A struct or protocol returned from a `jagah bhai` region has its string fields
  promoted into the caller's arena. A struct assigned to an outer variable
  inside a region is not promoted; do not let it outlive the region.
- Prefer `io.padho`, `io.likho`, `io.chhapo`, and `paath.*` over raw `file_*`,
  `syscall`, and unchecked buffer operations.
- Close or scope resources promptly. Safe wrappers return errors instead of
  negative file descriptors in the common path.
- Use `shabd` fields for immutable text. Use buffers when you need to build or
  mutate bytes.
- Keep protocol payloads bounded: the maximum implementor size is fixed at the
  first use of the protocol as a type.

### 14. Grammar additions

The canonical `grammar/bhailang.ebnf` gains:

```ebnf
program        = "hi bhai" { import } { program_item } "bye bhai" ;
program_item   = struct_decl | protocol_decl | method_decl | fn_def | statement ;

module         = { module_item } ;              // no hi bhai / bye bhai
module_item    = struct_decl | protocol_decl | method_decl | fn_def ;

import         = "mangao" "bhai" string ";" ;

struct_decl    = "dhancha" "bhai" ident [ implements ] "{" field { field } "}" ;
implements     = "niyam" "bhai" ident { "," ident } ;
field          = ident ":" type ";" ;

protocol_decl  = "niyam" "bhai" ident "{" { method_sig } "}" ;
method_sig     = "kaam" "bhai" ident "(" [ param_list ] ")" [ ":" type ] ";" ;

method_decl    = "kaam" "bhai" ident "." ident
                 "(" [ param_list ] ")" [ ":" type ] block ;

fn_def         = "kaam" "bhai" ident
                 "(" [ param_list ] ")" [ ":" type ] block ;

param_list     = param { "," param } ;
param          = ident [ ":" type ] ;

type           = "i8" | "i16" | "i32" | "i64" | "f64"
               | "sach" | "shabd"
               | ident [ "." ident ] ;
```

User programs keep the existing `hi bhai`/`bye bhai` wrappers. Imports are the
first items inside the wrapper, before any declaration or statement. Module
sources use the separate `module` production: declarations only, no wrapper, no
imports, no top-level statements.

Postfix additions to the expression grammar:

```ebnf
postfix        = primary { "." ident [ "(" [ arg_list ] ")" ] } ;
```

A struct constructor is a primary of the form:

```ebnf
struct_literal = type_name "(" [ field_init { "," field_init } ] ")" ;
type_name      = ident [ "." ident ] ;
field_init     = ident ":" expr ;
```

The parser disambiguates a struct constructor from a function call by checking
whether the leading identifier is a declared struct type and whether the first
argument is `ident ":"`. A name may not be both a function and a struct, so the
check is unambiguous.

Lexer additions:

- single-word keywords: `sach`, `shabd`, `khud`;
- dot token `TOK_DOT` for `.` not consumed by a numeric literal;
- multi-word keywords: `dhancha bhai`, `niyam bhai`, `kaam bhai` (already
  present), `mangao bhai`.

### 15. Error behaviour

New compile-time errors (wording may be polished by the builder, but each case
must be distinct and actionable):

| Situation | Message |
|---|---|
| Duplicate struct | `Semantic error: struct already defined` |
| Struct name collides with value/function/module | `Semantic error: name already used` |
| Duplicate field | `Semantic error: duplicate struct field` |
| Field type unsupported | `Semantic error: invalid struct field type` |
| Recursive struct | `Semantic error: recursive struct type` |
| Struct too large | `Semantic error: struct exceeds 256 bytes` |
| Too many fields | `Semantic error: too many struct fields` |
| Struct variable uninitialized | `Semantic error: struct variable must be initialized` |
| Missing/duplicate/unknown field in literal | `Semantic error: invalid struct literal` |
| Struct in scalar context | `Semantic error: struct value not allowed here` |
| Duplicate protocol | `Semantic error: protocol already defined` |
| Protocol method duplicate | `Semantic error: duplicate protocol method` |
| Missing protocol method | `Semantic error: struct does not implement protocol method` |
| Method signature mismatch | `Semantic error: method signature mismatch` |
| Unknown protocol in implements clause | `Semantic error: unknown protocol` |
| Protocol used before implementors/methods, or with no implementor | `Semantic error: protocol used before all implementors are defined` |
| Implementor larger than frozen payload (defensive; should be unreachable) | `Semantic error: implementor exceeds protocol payload` |
| Protocol payload too large | `Semantic error: protocol payload exceeds 256 bytes` |
| Protocol field | `Semantic error: protocol fields are not supported` |
| Assigning `nalla` to protocol | `Semantic error: protocol value cannot be nalla` |
| Unknown method | `Semantic error: unknown method` |
| Method on non-struct | `Semantic error: method receiver is not a struct` |
| `khud` outside method | `Semantic error: 'khud' is only valid inside a method` |
| Unknown module | `Semantic error: unknown module "name"` |
| Module not imported | `Semantic error: module "name" is not imported` |
| Unknown module member | `Semantic error: module "name" has no member "member"` |
| Import not at top | `Semantic error: imports must appear immediately after 'hi bhai'` |
| Module alias collision | `Semantic error: module name conflicts with declaration` |

New runtime errors:

| Situation | Message |
|---|---|
| `shabd` field assigned a non-string | `Runtime error: invalid operand types` |
| Nil protocol table pointer | `Runtime error: nil protocol value` |
| Struct/protocol passed to a built-in scalar position | `Runtime error: invalid operand types` |

Existing runtime type errors keep their current wording.

### 16. Limits

| Limit | Value |
|---|---|
| Structs per program | 64 |
| Fields per struct | 32 |
| Struct size | 256 bytes |
| Protocols per program | 32 |
| Methods per protocol | 16 |
| Protocol payload | 256 bytes |
| Implementors per protocol | 32 |
| Methods per struct | 64 |
| Modules embedded | 2 in v1 (`io`, `paath`) |
| Imports per program | 16 |
| Parameters per function/method | 16 (unchanged) |
| User functions and methods | 256 total (unchanged count; methods share the table) |

The builder may increase table sizes if the assembly implementation shows no
material binary-size cost, but must not silently lower these limits.

### 17. Interaction with existing features

- `f64` fields and returns work like `i64` fields; mixed arithmetic follows the
  existing `f64` rules.
- `sach` and `shabd` typed variables at top level keep the 16-byte tagged slot
  model. Only struct fields use compact widths.
- `nalla` remains tag 0 and is not a valid struct field or protocol value.
- `buffer`/`arena` values may not be stored in structs. They can still be local
  variables and function arguments.
- `jagah bhai` promotion is extended to structs and protocols as described in
  section 10.
- Existing functions remain untyped unless the user adds `: type` annotations.
- Existing code that uses `sach`, `shabd`, `dhancha`, `niyam`, `mangao`, or
  `khud` as identifiers will now fail. This is a documented pre-1.0 breaking
  change.
- The compiler and generated programs remain static; no shared library is
  added.

### 18. Examples and documentation

New examples:

- `examples/14_structs.bhai` — declaration, construction, fields, nested structs,
  value-copy independence, methods.
- `examples/15_protocols.bhai` — two implementors, protocol-typed variable,
  dispatch, protocol parameter, protocol return.
- `examples/16_modules.bhai` — `mangao bhai "io";`, safe result struct, printing.

New docs pages:

- `docs/src/structs.md` — layout, construction, copying, methods, limits.
- `docs/src/protocols.md` — contracts, implementation, dispatch, ordering rule,
  payload sizing.
- `docs/src/modules.md` — imports, `io`, `paath`, result structs, mangling,
  embedded-module behavior.
- `docs/src/best-practices.md` — memory recommendations from section 13.

Update:

- `docs/src/language-reference.md` — new types, declarations, dot syntax,
  constructors, methods, protocols, imports, error list.
- `docs/src/grammar.md` — include the updated canonical grammar.
- `docs/src/compiler-internals.md` — type ids, struct table, protocol table,
  calling convention, runtime helpers.
- `docs/src/memory-and-arenas.md` — struct/protocol stack use, promotion,
  string-field lifetimes.
- `docs/src/testing-and-troubleshooting.md` — new errors.
- `docs/src/examples.md` — new examples.
- `scripts/build-docs.mjs` — nav entries for the new pages.
- `man/bhaic.1` — keywords, syntax, limits, errors, modules.
- `README.md` — feature summary.

## Files expected to change

| File | Change |
|---|---|
| `src/constants.s` | new tokens (`TOK_DHANCHA`, `TOK_NIYAM`, `TOK_MANGAO`, `TOK_KHUD`, `TOK_DOT`, `TOK_SACH`, `TOK_SHABD`), `TAG_REF`, type-id bases, limits |
| `src/lexer.s` | new single/multi-word keywords, dot token, float/dot disambiguation |
| `src/parser.s` | type tracking, struct declarations/literals/fields/methods, protocols, imports, sized locals, typed params, struct/protocol calls and returns |
| `src/symtab.s` | `SYMBOL_SIZE` growth, `var_size`, sized hidden allocation, typed params, method metadata |
| `src/codegen.s` | sized stack frame emission, struct copy/zero helpers, type-id immediates |
| `src/runtime_emit.s` | mem copy/zero, protocol copy/size/promote, struct promotion, nil protocol check |
| `src/modules.s` (new) | embedded module descriptors, import resolution, module-context parsing support |
| `src/main.s` | include `src/modules.s`, `.incbin` for `lib/*.bhai` |
| `lib/io.bhai` (new) | safe `io` module |
| `lib/paath.bhai` (new) | safe `paath` module |
| `Makefile` | source list, `lib/*.bhai` dependencies, docs targets |
| `test.sh` | struct, protocol, import, stdlib, and error tests |
| `examples/14_structs.bhai` … `16_modules.bhai` | new examples |
| `grammar/bhailang.ebnf` | structs, protocols, methods, imports, dot |
| `scripts/build-docs.mjs` | new nav entries |
| docs listed in section 18 | content updates |
| `man/bhaic.1` | new syntax, limits, errors |
| `README.md` | feature summary |

## Testing and acceptance

### Positive tests

Structs:

- Declare a struct; construct with fields in declaration order and out of order.
- Read and write fields; nested field chains.
- Verify value-copy independence for scalar and nested fields.
- Assign a struct variable to another variable; mutate one; check the other.
- Pass a struct to a function by value; mutate the parameter; check the caller.
- Return a struct; read its fields.
- Return a struct from a `jagah bhai` block; verify a string field survives and
  has the correct contents.
- Method with no parameters returns a scalar; method with parameters returns a
  struct; `khud` field access.
- Struct with `i8`, `i16`, `i32`, `i64`, `f64`, `sach`, `shabd`, and nested
  struct fields.
- Bool field normalizes truthy values; string field accepts a string and
  preserves it.

Protocols:

- Two implementors of one protocol; direct calls on both.
- Protocol-typed variable assigned each implementor; call the method and check
  the result.
- Protocol-typed parameter; pass each implementor; check dispatch.
- Protocol-typed return; return each implementor; check dispatch.
- Copy a protocol variable; mutate the original struct; check the copy is
  unchanged.
- A struct implementing two protocols with one shared method.
- A protocol with zero-argument and with scalar-argument methods.
- A method that returns a struct through a protocol call.
- Protocol return type inference: `bhai ye hai s = make_shape();`.
- Verify a later implementor is rejected with the ordering error, regardless of
  its size.
- Verify a protocol's first use with no declared implementor is rejected.

Modules:

- `mangao bhai "io";` then `io.padho` on a temporary file; check `ok`, `data`,
  `err`.
- `io.likho` writes and returns the byte count; `io.padho` reads it back.
- `io.chhapo` writes to stdout.
- `mangao bhai "paath";` then `paath.lambai`, `paath.jodo`, `paath.barabar`,
  `paath.kaato` (valid and out-of-range).
- Import both modules; use both.
- Declaration type inference from a module call: `bhai ye hai r =
  io.padho(path);`.
- Only imported modules are emitted: compile a program importing only `paath`
  and confirm the generated assembly contains no `__bhai_mod_io_` symbol (add a
  debug/emit-asm test hook if needed).

### Error tests

- Duplicate struct, duplicate field, unknown field, missing field, extra field.
- Struct variable without initializer.
- Recursive struct.
- Struct over 256 bytes.
- `buffer`, `arena`, `nalla`, and protocol fields rejected.
- Struct in `bol bhai`, arithmetic, comparison, indexing, and scalar cast.
- Method unknown, method on non-struct, `khud` outside method, duplicate method.
- Protocol unknown in implements clause, missing method, signature mismatch,
  duplicate protocol, duplicate method.
- Protocol used before implementors are defined; protocol first used with no
  implementor.
- A later implementor rejected by the ordering rule (the payload-size check
  remains a defensive internal error).
- Assigning `nalla` to a protocol variable.
- Protocol value in `bol bhai`, arithmetic, comparison, indexing, cast.
- Import unknown module, import after a declaration, use without import, module
  alias collision.
- `shabd` field assigned a non-string at runtime.
- Struct/protocol passed to a scalar built-in position.
- Existing tests continue to pass unchanged.

### Acceptance criteria

- `./test.sh` passes with all existing tests plus the new tests.
- The compiler builds with
  `as src/main.s -o bhaic.o && ld bhaic.o -o bhaic && rm -f bhaic.o`.
- `file bhaic` reports a statically linked x86-64 executable; `ldd` reports
  "not a dynamic executable".
- A generated program using structs, protocols, and imports is also statically
  linked.
- `node scripts/build-docs.mjs` succeeds and the new pages appear in the nav.
- `grammar/bhailang.ebnf` matches the implemented syntax.
- `man/bhaic.1` renders cleanly.
- `actionlint` still passes the release workflow.
- No new shared-library dependency in the compiler or generated programs.
- Each stacked PR (#3, #4, #5) is reviewable and passes tests on its own.
- Only the unified tip PR (#6) merges to `mainline`.

## Risks and mitigations

| Risk | Mitigation |
|---|---|
| Single-pass parser cannot size a protocol that gains a later implementor | Freeze payload size at first type use; require all implementors and their protocol methods before that point; give a clear error otherwise. |
| Struct stack frames grow unexpectedly | Round sizes to 16 bytes; document recursion costs; cap structs at 256 bytes; test a large-struct program. |
| Protocol payload blowup from one large implementor | Document; cap payload at 256 bytes; recommend small implementors; test the 264-byte worst case. |
| Struct copying is expensive for large structs | Document copy semantics; keep the 256-byte cap; recommend passing only needed fields when hot. |
| String fields dangle after a region ends | Generate promotion helpers for structs; dispatch promotion through protocol tables; test returning a struct with a string from `jagah bhai`. |
| Direct struct assignment inside a region still escapes | Document as an existing lifetime rule; add a best-practice example. |
| Module name collisions | Reserve module aliases in the namespace; mangle all module symbols; test collisions. |
| Module source drift from the compiler | Modules are compiled by the same `bhaic`; add a build-time compile test for every `lib/*.bhai`. |
| New keywords break existing identifiers | Document as a pre-1.0 breaking change; test that no repository example uses them. |
| Dispatch table pointers are wrong | Emit a table per `(protocol, implementor)` in the static data section; test every slot; keep method order stable. |
| `r10`/`r11` clobbered during argument evaluation | Load them only immediately before the call; save them at callee entry. |
| Struct/protocol values slip into scalar built-ins | Add compile-time checks where static types are known; add runtime tag guards where they are not; negative tests for each built-in. |
| Imported module code emits when not imported | Gate module parsing/emission on the import set; add an assembly-symbol test. |
| Safe wrappers are slower than raw built-ins | Wrappers are one call plus the built-in; document the measured shape; no extra full copies. |

## What is left to the builder

- Exact assembly for `__bhai_mem_copy`, `__bhai_mem_zero`,
  `__bhai_proto_copy`, `__bhai_proto_size`, `__bhai_proto_promote`, and generated
  struct promotion helpers.
- Exact struct/protocol descriptor table layouts in the compiler (as long as
  the documented fields and limits hold).
- Whether struct literals construct directly into the destination or through a
  temporary.
- Exact prologue emission order for parameter copies and return-slot saves.
- Whether method metadata lives in the existing function table or a parallel
  table.
- Exact module token-boundary representation and error line reporting.
- Exact wording of new error strings, consistent with existing style.
- Test vector details beyond the examples above.
- Whether to add a debug flag that prints generated assembly, needed for the
  "only imported modules are emitted" test.

## Approval checklist

- [ ] Structs are value types with inline, heap-free storage and compact fields.
- [ ] Struct variables must be initialized; all fields must be provided.
- [ ] Struct fields are limited to scalars, `sach`, `shabd`, and nested structs.
- [ ] Structs are copied on assignment, parameter passing, and return.
- [ ] Struct methods use `khud`; methods are declared with `kaam bhai Type.method`.
- [ ] A direct method call may mutate its receiver through `khud`; assignment,
      parameter passing, and return still copy.
- [ ] Protocols are nominal, explicit contracts implemented by structs.
- [ ] Protocol-typed variables, parameters, and returns are supported.
- [ ] Protocol values are inline `[table_ptr][payload]`, heap-free, copied.
- [ ] No downcast from a protocol value to its concrete struct in v1.
- [ ] All implementors and required methods must be defined before the protocol is
      first used as a type; at least one implementor must exist at first use.
- [ ] Payload is capped at 256 bytes; the worst-case protocol value is 264 bytes.
- [ ] `nalla` is not assignable to a protocol type.
- [ ] Protocol return type inference is allowed, like struct return inference.
- [ ] Imports use `mangao bhai "name";`, appear immediately after `hi bhai`,
      and only embedded modules are supported.
- [ ] User programs keep the `hi bhai`/`bye bhai` wrapper; module sources have
      declarations only.
- [ ] Only imported modules are emitted.
- [ ] `io` and `paath` are written in Bhailang under `lib/`, embedded into
      `bhaic`, and return typed result structs.
- [ ] Struct/protocol string fields are promoted into the caller's arena on
      return from `jagah bhai`.
- [ ] Docs include memory recommendations and best practices.
- [ ] Grammar, docs, manpage, examples, tests, and packaging stay in sync.
- [ ] Static x86-64 output and `.deb`/`.rpm` releases are preserved.
- [ ] No compiler or stdlib implementation starts until this design is approved.
