# Memory and arenas

Bhailang has no garbage collector. Strings and buffers are allocated from
**arenas**: mmap-backed bump regions that can be reset or freed as a unit. The
language exposes this model directly, and the compiler adds a few static checks
to catch the most common lifetime mistakes.

> **The short version:** think of an arena as a notebook. You write new things
> on the next blank page. When you are done with the whole batch, you either
> tear out all the pages at once (`arena_reset`) or throw the notebook away
> (`arena_free`). You cannot tear out just one page in the middle.

## Why this memory model?

A program creates values all the time. A string for a message, a buffer for a
file, a temporary name. Someone has to reclaim that memory, or the program will
keep growing.

There are four common ways to handle this:

| Strategy | How it works | Main cost |
|---|---|---|
| **Manual** | You call allocate and free yourself | Easy to leak or double-free |
| **Garbage collection** | A runtime finds unused objects | Large runtime, pauses, extra memory |
| **Reference counting** | Each object counts its references | Bookkeeping on every assignment |
| **Arenas** | Allocate from a region; free the region as a whole | Cannot free one object at a time |

Bhailang chooses arenas because they are a good match for a small compiler and
for programs that create lots of temporary data:

- **Allocation is fast.** Most allocations just move a pointer forward.
- **Cleanup is fast.** Resetting or freeing an arena does not walk every object.
- **Cleanup is predictable.** A `jagah bhai` block cleans up when it ends, even
  on `wapas bhai`, `bas kar bhai`, or `agla dekh bhai`.
- **The runtime stays small.** No tracing collector, no object graph, no
  background threads.
- **Ownership is easy to see.** A value belongs to the arena that was current
  when it was created.

The cost is that lifetimes must be managed in groups. You cannot free one string
while keeping its neighbours. You must also avoid using a value after its arena
has been freed. The compiler catches two common forms of that mistake, and
`jagah bhai` gives you a safe structured way to use temporary memory.

See [Big ideas, explained simply](concepts.html#why-bhailang-uses-arenas) for the
beginner-friendly version of this comparison.

## Value layout

Every runtime value is a 16-byte pair:

```text
+--------+------------------+
|  tag   |     payload      |
| 8 bytes|     8 bytes      |
+--------+------------------+
```

The tag identifies the kind (`nalla`, integer, boolean, string, buffer, arena,
sized integer). The payload is either an immediate value or a pointer.

### Strings

A string object lives in an arena:

```text
+-----------+------------------+-----+
| length    | bytes ...        | NUL |
| 8 bytes   | length bytes     | 1   |
+-----------+------------------+-----+
^
payload points here
```

Strings are immutable in practice: concatenation and `buf_to_str` allocate a
new object. Indexing reads a byte; it does not create a one-character string.

### Buffers

A buffer has a fixed header and a separately allocated data block:

```text
header (24 bytes)            data (capacity bytes)
+--------+----------+-------+------------------------+
| length | capacity | data  | byte 0 | byte 1 | ... |
+--------+----------+-------+------------------------+
```

`length` is the logical length used by `len`, `buf_to_str`, and bounds checks.
`capacity` is the allocated size and is at least `max(length, 16)`. `buf_push`
grows the data block (doubling the capacity) when the logical length reaches
the capacity.

### Arenas

An arena is a linked list of mmap chunks. Each chunk starts with a 32-byte
header:

```text
+--------+--------+----------+--------+-------------------+
| base   | used   | capacity | next   | payload ...       |
| 8      | 8      | 8        | 8      | capacity - 32     |
+--------+--------+----------+--------+-------------------+
```

- `base` is the mmap address (used for `munmap`).
- `used` starts at 32 and grows as allocations are made.
- `capacity` is the mmap length, rounded up to a page.
- `next` points to the next chunk, or zero.

`arena_new(n)` creates a chunk of at least 4096 bytes. When an allocation does
not fit, a new chunk is chained and the bump pointer moves there. Chunks are
never individually freed; `arena_reset` rewinds each chunk to `used = 32`, and
`arena_free` unmaps the whole chain.

## The default arena

The first allocation lazily creates a **1 MiB default arena**. All strings,
buffers, and other heap values allocate from the current arena:

```text
__rt_cur_arena  ──▶ current arena (or 0, meaning "ensure the default")
__rt_default_arena ──▶ the fallback 1 MiB arena
```

If the current arena is `nalla` / zero, allocation uses the default arena. An
explicit `arena_use` changes the current arena for subsequent allocations.

## Allocating directly in an arena

```bhai
hi bhai
    bhai ye hai a = arena_new(4096);

    bhai ye hai prev = arena_use(a);
    bhai ye hai s = "allocated in a";
    bhai ye hai b = buf_new(32);

    arena_use(prev);             // restore the previous arena

    bhai ye hai raw = arena_alloc(a, 128);  // always in a
    raw[0] = 65;
    bol bhai "used:", arena_used(a);

    arena_reset(a);              // keep the memory, rewind the bump pointer
    arena_free(a);               // unmap every chunk
bye bhai
```

Key points:

- `arena_use(a)` returns the **previous** current arena, so you can restore it.
- `arena_alloc(a, n)` temporarily switches to `a`, allocates a zero-filled
  buffer of length `n`, then restores the previous arena.
- `arena_reset(a)` keeps chunks for reuse; it does not unmap them.
- `arena_free(a)` unmaps all chunks. If `a` was current, the default arena
  becomes current.

`arena_used(a)` counts payload bytes across all chunks. A brand-new arena
reports `0` because its 32-byte header is excluded.

## Scoped regions: `jagah bhai`

The `jagah bhai` statement is the safe, structured way to use an arena:

```bhai
hi bhai
    kaam bhai greet(name) {
        jagah bhai {
            bhai ye hai tmp = "Namaste, " + name + "!";
            wapas bhai tmp;
        }
    }

    bol bhai greet("Bhai");
bye bhai
```

Semantics:

1. A **64 KiB** arena is created.
2. It is made current; allocations inside the block use it.
3. On normal exit, the previous arena is restored and the temporary arena is
   freed.
4. A value returned with `wapas bhai` is **promoted** — deep-copied — into the
   caller's arena before the temporary arena is freed.
5. `bas kar bhai` (break) and `agla dekh bhai` (continue) also restore and free
   any regions opened inside the loop.

Promotion applies to strings, buffers, and `shabd` fields inside structs or
protocols:

- a string is copied byte-for-byte,
- a buffer's logical bytes are copied into a new buffer,
- a struct or protocol returned with `wapas bhai` has its `shabd` fields (and
  nested struct `shabd` fields) promoted into the caller's arena before the
  temporary arena is freed,
- other values (`nalla`, integers, booleans, sized integers, `f64`) pass through.

Structs and protocols themselves live on the stack (never heap-allocated), so
returning them copies their bytes and promotes any `shabd` pointers they hold.
Do not assign a struct or protocol containing a region-allocated `shabd` to an
outer variable directly inside a `jagah bhai` block without returning it via
`wapas bhai`.

## Compile-time safety checks

The parser tracks which region each variable belongs to.

### Use after free

When `arena_free(x)` is called with a direct variable name, that variable is
marked dead. Any later read, assignment, or indexed access is a compile error:

```bhai
hi bhai
    bhai ye hai a = jagah_banao(4096);
    jagah_chhodo(a);
    bol bhai jagah_kitni(a);   // error: use after free
bye bhai
```

```text
Syntax error on line 4: compile-time memory error: use of variable after its jagah/arena was freed
```

This check is intentionally simple: it only follows the identifier passed
directly to `arena_free`. Aliasing an arena through another variable defeats
the check, and values allocated *inside* the arena are not individually
tracked.

### Region escape

Assigning an inner region value to an outer variable is rejected when both
sides are untyped and the assignment is the direct form `outer = inner;`:

```bhai
hi bhai
    bhai ye hai outer = "";
    jagah bhai {
        bhai ye hai inner = "hi" + "!";
        outer = inner;             // error: inner value cannot escape
    }
bye bhai
```

```text
Syntax error on line 5: compile-time memory error: inner 'jagah bhai' value cannot escape to outer variable
```

Use `wapas bhai` to promote a value out of a region instead of assigning it
across the boundary.

## Runtime bounds checking

Indexing a string or buffer checks `0 <= index < length` and aborts with:

```text
Runtime error: index out of bounds
```

This applies to both reads and writes. It does not protect you from using a
freed arena, accessing a stale buffer pointer, or passing a bad pointer to a
raw syscall.

## Lifetime rules of thumb

1. Prefer `jagah bhai` for temporary strings and buffers.
2. Return values from a region with `wapas bhai`; do not stash them in outer
   variables.
3. Restore `arena_use` promptly; the current arena is global state.
4. After `arena_free(a)`, treat every value allocated in `a` as invalid, even
   if it is referenced by another name.
5. Use `arena_reset(a)` when you want to reuse the memory for another phase of
   work; use `arena_free(a)` when you are done with it.
6. Do not free the default arena unless you intend to reset all ambient
   allocations.
7. Raw `syscall` calls can write anywhere; they are outside the safety model.

## Limits

- At most 64 nested `jagah bhai` regions.
- At most 64 nested loops (which also bounds region cleanup nesting).
- Arena sizes are `size_t` values; the chunk size is rounded up to a page.
- The default arena starts at 1 MiB and grows by chaining chunks.
- There is no per-object free and no reference counting.

## Related reading

- [Built-ins: arenas](builtins.html#arenas)
- [Language reference: scoped arenas](language-reference.html#scoped-arenas)
- [Compiler internals: value representation](compiler-internals.html#runtime-values)
