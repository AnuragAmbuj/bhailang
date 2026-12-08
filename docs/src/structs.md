# Value structs (`dhancha bhai`)

Value structs group related fields into a single fixed-size, inline block of
stack memory. Constructing, assigning, passing, or returning a struct never
allocates on the heap.

## Declaration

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
- Fields may use `i8`, `i16`, `i32`, `i64`, `f64`, `sach`, `shabd`, or an
  already-declared struct. `buffer`, `arena`, `nalla`, dynamic, and protocol
  fields are rejected.
- Recursive containment (direct or indirect) is rejected.
- A struct may declare at most **32 fields**, and its total size must be at
  most **256 bytes**.

## Layout and alignment

Fields are laid out in declaration order using natural alignment:

| Field type | Size | Alignment |
|---|---|---|
| `sach`, `i8` | 1 | 1 |
| `i16` | 2 | 2 |
| `i32` | 4 | 4 |
| `i64`, `f64`, `shabd` | 8 | 8 |
| nested struct | its size | its alignment (capped at 8) |

Padding bytes are zeroed on construction, assignment, and protocol boxing.

## Construction and value semantics

```bhai
bhai ye hai p: Point = Point(x: 1, y: 2);
bhai ye hai q = Point(y: 20, x: 10);  // field order is free, type inferred
```

- Every field must be named exactly once.
- A struct-typed variable **must be initialized at declaration**.
- Assignment, parameter passing, and return copy the struct's bytes. Mutating a
  copy never mutates the original.

## Methods and `khud`

```bhai
kaam bhai Point.shift(dx: i32, dy: i32) {
    khud.x = khud.x + dx;
    khud.y = khud.y + dy;
}

kaam bhai Point.sum(): i64 {
    wapas bhai khud.x + khud.y;
}
```

A direct method call on a variable or field chain may mutate its receiver
through `khud`. Method names may not collide with field names on the same struct.
