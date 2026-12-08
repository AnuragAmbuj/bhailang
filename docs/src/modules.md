# Modules and standard library (`mangao bhai`)

Bhailang supports explicit imports of embedded standard library modules via
`mangao bhai "name";`.

## Importing modules

Imports must appear immediately after `hi bhai`, before any declarations or
statements:

```bhai
hi bhai
    mangao bhai "io";
    mangao bhai "paath";

    bhai ye hai r = io.padho("notes.txt");
    agar bhai (r.ok) {
        bol bhai paath.lambai(r.data);
    } warna bhai {
        bol bhai "error:", r.err;
    }
bye bhai
```

- Only imported modules are parsed and emitted into the generated binary.
- Duplicate imports are idempotent.
- Imported module names occupy the top-level namespace; declaring a variable,
  function, struct, or protocol with the same name as an imported module is a
  compile-time error.
- Module sources live under `lib/` and are embedded into `bhaic` at build time
  with `.incbin`, so compiled binaries and `bhaic` itself have no external file
  dependencies at runtime.

## `io` module

Result structs:

- `io.PadhoNatija`: `{ ok: sach; data: shabd; err: i32; }`
- `io.LikhoNatija`: `{ ok: sach; likhe: i64; err: i32; }`

Functions:

- `io.padho(path: shabd): io.PadhoNatija` — reads the whole file; returns
  `ok = galat, data = "", err = -1` on open failure.
- `io.likho(path: shabd, data: shabd): io.LikhoNatija` — writes `data` to
  `path`; returns `likhe` bytes written or `err = -errno`.
- `io.chhapo(data: shabd): io.LikhoNatija` — writes `data` to standard output.

## `paath` module

Result struct:

- `paath.KaatNatija`: `{ ok: sach; data: shabd; err: i32; }`

Functions:

- `paath.lambai(s: shabd): i64` — byte length of `s`.
- `paath.jodo(a: shabd, b: shabd): shabd` — concatenates `a` and `b`.
- `paath.barabar(a: shabd, b: shabd): sach` — string equality.
- `paath.kaato(s: shabd, shuru: i64, lambai: i64): paath.KaatNatija` —
  bounds-checked O(n) substring extraction.
