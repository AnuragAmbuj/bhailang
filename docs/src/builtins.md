# Built-ins

> **New here?** A built-in is a function that already exists in the language, so
> you can call it without writing it yourself. Start with
> [Getting started](getting-started.html) if the examples below look unfamiliar.

Bhailang ships with a small set of built-in functions. Every one has an English
name and a Hinglish alias; both spellings compile to the same runtime call.
Built-ins are ordinary calls in expression position, for example
`len(name)` or `lambai(name)`.

```bhai
hi bhai
    bhai ye hai b = dabba_banao(4);
    dabba_daalo(b, 79);
    dabba_daalo(b, 75);
    bol bhai dabba_se_shabd(b);   // OK
bye bhai
```

Arguments are evaluated left to right and passed by value. Wrong argument
counts are compile-time errors. Type errors are detected at runtime and
terminate the program with `Runtime error: invalid operand types`.

Where a built-in expects an integer or a byte (indices, sizes, file
descriptors, flags, modes, ports, syscall numbers, and buffer values), an `f64`
argument is a type error rather than being reinterpreted through its bits. Use
an explicit integer cast such as `i64(x)` when a float must be converted.

## Core

| English | Hinglish | Arguments | Returns |
|---|---|---|---|
| `len(x)` | `lambai(x)` | string or buffer | integer length in bytes |
| `argc()` | `ginti_arg()` | none | argument count, including program name |
| `argv(i)` | `arg_dikhao(i)` | integer index | string, or `nalla` if out of range |
| `syscall(n, ...)` | `hukum(n, ...)` | number plus up to six arguments | raw syscall result |
| `exit_bhai(status)` | `niklo_bhai(status)` | integer status | never returns |

### `len` / `lambai`

Returns the number of bytes in a string or the logical length of a buffer.
Using any other type is a runtime type error. The length does not include a
terminating NUL byte.

```bhai
bol bhai len("BHAI");        // 4
bol bhai lambai("नमस्ते");    // 18 bytes in UTF-8
```

### `argc` / `ginti_arg`

Returns the number of command-line arguments, including the program name.
`argc()` is at least 1 for a normally launched program.

### `argv` / `arg_dikhao`

Returns argument `i` as a newly allocated string. `argv(0)` is the program
name. An index below 0 or at/above `argc()` returns `nalla`.

```bhai
hi bhai
    bhai ye hai i = 1;
    jab tak bhai (i < argc()) {
        bol bhai argv(i);
        i += 1;
    }
bye bhai
```

### `syscall` / `hukum`

Invokes the Linux x86-64 `syscall` instruction directly. The first argument is
the syscall number; subsequent arguments are placed in the Linux argument
registers in order, up to six:

| Bhailang argument | Register |
|---|---|
| 1st after the number | `rdi` |
| 2nd | `rsi` |
| 3rd | `rdx` |
| 4th | `r10` |
| 5th | `r8` |
| 6th | `r9` |

Strings are passed as a pointer to their first byte, and buffers as a pointer
to their data. Integers and booleans are passed as their 64-bit payload. The
return value is an integer containing the raw kernel result (a negative errno
on failure).

```bhai
hi bhai
    bhai ye hai pid = syscall(39);      // getpid
    bol bhai "pid:", pid;

    bhai ye hai path = "/tmp/bhai-demo.txt";
    syscall(87, path);                  // unlink, ignore result
bye bhai
```

Raw syscalls bypass all safety checks. You are responsible for argument types,
pointers, and lengths.

### `exit_bhai` / `niklo_bhai`

Terminates immediately with the given integer status. No deferred cleanup runs;
arenas are reclaimed by the kernel when the process exits.

```bhai
agar bhai (argc() < 2) {
    bol bhai "usage: program <name>";
    exit_bhai(2);
}
```

## Buffers

| English | Hinglish | Arguments | Returns |
|---|---|---|---|
| `buf_new(n)` | `dabba_banao(n)` | integer size | zero-filled buffer of length `n` |
| `buf_push(b, byte)` | `dabba_daalo(b, byte)` | buffer, integer | new length |
| `buf_to_str(b)` | `dabba_se_shabd(b)` | buffer | new string copy |
| `buf_set_len(b, n)` | — | buffer, integer | `nalla` (updates logical length, clamped to capacity) |
| `buf_slice_to_str(b, start, len)` | — | buffer, start, length | new string copy of slice |

`buf_new(n)` allocates a buffer with **logical length `n`** and capacity
`max(n, 16)`. The bytes start at zero. Negative sizes are treated as zero.

`buf_push` appends one byte (the low 8 bits of the integer), growing the
capacity if needed, and returns the new logical length.

`buf_to_str` copies exactly the logical length bytes into a new string. Extra
capacity is not included.

Buffers support indexing for reads and writes:

```bhai
bhai ye hai b = buf_new(3);   // length 3: [0, 0, 0]
b[0] = 65;
b[1] = 66;
b[2] = 67;
bol bhai buf_to_str(b);       // ABC
bol bhai len(b);              // 3
```

Indexing is bounds checked against the logical length. Assigning to
`buffer[i]` truncates the value to its low byte.

## Files

| English | Hinglish | Arguments | Returns |
|---|---|---|---|
| `file_open(path, flags, mode)` | `panna_kholo(path, flags, mode)` | string, integer, integer | file descriptor or negative errno |
| `file_read(fd, buffer, count)` | `panna_padho(fd, buffer, count)` | integer, buffer, integer | bytes read or negative errno |
| `file_write(fd, data, count)` | `panna_likho(fd, data, count)` | integer, string/buffer, integer | bytes written or negative errno |
| `file_close(fd)` | `panna_band(fd)` | integer | `0` or negative errno |
| `file_read_all(path)` | `pura_padho(path)` | string | string, or `nalla` on open failure |
| `file_write_all(path, data)` | `pura_likho(path, data)` | string, string/buffer | bytes written or negative errno |

`file_open` passes `path`, `flags`, and `mode` straight to the Linux `open`
syscall. Common flag values are:

| Flag | Value |
|---|---:|
| `O_RDONLY` | 0 |
| `O_WRONLY` | 1 |
| `O_RDWR` | 2 |
| `O_CREAT` | 64 |
| `O_TRUNC` | 512 |
| `O_APPEND` | 1024 |

For example, `O_WRONLY | O_CREAT | O_TRUNC` is `577`.

`file_read` writes up to `count` bytes into the **existing storage** of a
buffer (starting at offset 0) and returns the number of bytes read. It does
**not** change the buffer's logical length. Create the buffer with the target
size, or inspect the returned count and index the bytes directly.

`file_write` writes exactly `count` bytes from the start of a string or buffer.
It does not append a NUL byte.

`file_read_all` opens the file read-only, reads until EOF in 4 KiB chunks, and
returns the contents as a string. If the file cannot be opened it returns
`nalla`; read errors also end the read early.

`file_write_all` opens with `O_WRONLY | O_CREAT | O_TRUNC` and mode `0644`,
writes the whole value, and closes the descriptor. It returns the byte count.

```bhai
hi bhai
    bhai ye hai path = "/tmp/hello.txt";
    file_write_all(path, "hello\n");
    bol bhai file_read_all(path);

    bhai ye hai fd = file_open(path, 0, 0);
    bhai ye hai b = buf_new(16);
    bhai ye hai n = file_read(fd, b, 16);
    bol bhai "read:", n, "first:", b[0];
    file_close(fd);
    syscall(87, path);
bye bhai
```

## Networking

| English | Hinglish | Arguments | Returns |
|---|---|---|---|
| `net_socket(domain, type, protocol)` | `jaal_socket(...)` | integers | socket fd or negative errno |
| `net_bind(socket, host, port)` | `jaal_bandho(socket, host, port)` | fd, IPv4 string, integer | `0` or negative errno |
| `net_listen(socket, backlog)` | `jaal_suno(socket, backlog)` | fd, integer | `0` or negative errno |
| `net_accept(socket)` | `jaal_pakdo(socket)` | fd | new fd or negative errno |
| `net_accept_addr(socket, addr_buf)` | — | fd, 6-byte buffer | new fd or negative errno; writes 4-byte IP + 2-byte big-endian port |
| `net_connect(socket, host, port)` | `jaal_jodo(socket, host, port)` | fd, IPv4 string, integer | `0` or negative errno |
| `net_send(socket, data, count)` | `jaal_bhejo(socket, data, count)` | fd, string/buffer, integer | bytes sent or negative errno |
| `net_recv(socket, buffer, count)` | `jaal_lo(socket, buffer, count)` | fd, buffer, integer | bytes received or negative errno |
| `net_sendto(fd, data, len, ip, port)` | — | fd, string/buffer, count, IPv4 string, port | bytes sent or negative errno |
| `net_recvfrom(fd, buf, len, addr_buf)` | — | fd, buffer, count, 6-byte buffer | bytes received or negative errno; writes peer IP+port |

`net_socket`, `net_bind`, `net_listen`, `net_accept`, `net_connect`,
`net_send`, and `net_recv` wrap the corresponding Linux syscalls. Domains,
types, and protocols are the raw Linux values: for example
`AF_INET = 2`, `SOCK_STREAM = 1`, and protocol `0`.

`net_bind` and `net_connect` accept dotted-decimal IPv4 strings such as
`"127.0.0.1"`. Ports are host-order integers.

`net_recv` writes into the buffer's existing storage at offset 0 and returns
the byte count; like `file_read`, it does not change the buffer's logical
length. A buffer created with `buf_new(n)` already has length `n`, so the
received bytes are visible by indexing.

For TCP:

```bhai
bhai ye hai srv = net_socket(2, 1, 0);       // AF_INET, SOCK_STREAM
bhai ye hai rc = net_bind(srv, "127.0.0.1", 19876);
net_listen(srv, 4);
bhai ye hai client = net_accept(srv);
bhai ye hai buf = buf_new(64);
bhai ye hai n = net_recv(client, buf, 64);
```

`examples/09_tcp_server.bhai` contains a complete loopback client/server
example using `fork`.

For an `AF_UNIX` socketpair, use the raw `syscall` built-in and read the two
descriptors out of the returned buffer. See
`examples/08_network.bhai`.

## Raw Memory

Low-level arena-backed memory primitives used by the standard library data structures:

| Built-in | Arguments | Returns |
|---|---|---|
| `mem_alloc(bytes)` | integer size | raw `i64` pointer in thread-safe shared heap |
| `mem_realloc(ptr, old_bytes, new_bytes)` | `i64` ptr, old size, new size | new `i64` pointer |
| `mem_free(ptr)` | `i64` ptr | `nalla` |
| `mem_get_i64(ptr, idx)` | `i64` ptr, element index | `i64` value at `ptr[idx * 8]` |
| `mem_set_i64(ptr, idx, val)` | `i64` ptr, element index, `i64` val | `nalla` |
| `mem_get_u8(ptr, idx)` | `i64` ptr, byte index | `i64` unsigned byte `0..255` |
| `mem_set_u8(ptr, idx, val)` | `i64` ptr, byte index, integer val | `nalla` |
| `mem_get_str(ptr, idx)` | `i64` ptr, element index | `shabd` value at `ptr[idx * 8]` |
| `mem_set_str(ptr, idx, s)` | `i64` ptr, element index, `shabd` s | `nalla` |
| `mem_copy(dst, src, nbytes)` | `i64` dst, `i64` src, byte count | `nalla` |
| `str_ptr(s)` | `shabd` s | `i64` pointer to null-terminated C string bytes |

## Threads, Atomics & Futex

1:1 OS thread primitives and lock-free synchronization builtins (each thread gets its own thread-local arena via `%fs`):

| Built-in | Arguments | Returns |
|---|---|---|
| `dhaga_spawn(fn, arg)` | 1-arg function identifier, argument expression | `i64` thread handle |
| `thread_join(handle)` | `i64` thread handle | worker function's return value |
| `thread_detach(handle)` | `i64` thread handle | `nalla` |
| `thread_tid()` | none | `i64` caller OS thread ID (`gettid`) |
| `atomic_load(ptr)` | `i64` ptr | `i64` loaded with `mfence` |
| `atomic_store(ptr, val)` | `i64` ptr, `i64` val | `nalla` (`xchg`) |
| `atomic_add(ptr, delta)` | `i64` ptr, `i64` delta | `i64` previous value (`lock xadd`) |
| `atomic_cas(ptr, expected, desired)` | `i64` ptr, `i64` expected, `i64` desired | `sach` (`lock cmpxchg`) |
| `futex_wait(ptr, expected)` | `i64` ptr, `i64` expected 32-bit value | `i64` (`0` or `-errno`) |
| `futex_wake(ptr, count)` | `i64` ptr, `i64` max waiters to wake | `i64` number of woken waiters |

## Arenas

| English | Hinglish | Arguments | Returns |
|---|---|---|---|
| `arena_new(bytes)` | `jagah_banao(bytes)` | integer | arena |
| `arena_use(arena)` | `jagah_chun(arena)` | arena or `nalla` | previous current arena |
| `arena_alloc(arena, bytes)` | `jagah_me_banao(arena, bytes)` | arena, integer | zero-filled buffer of length `bytes` |
| `arena_used(arena)` | `jagah_kitni(arena)` | arena | bytes allocated |
| `arena_reset(arena)` | `jagah_saaf(arena)` | arena | `nalla` |
| `arena_free(arena)` | `jagah_chhodo(arena)` | arena | `nalla` |

`arena_new(n)` creates an mmap-backed region of at least 4096 bytes. The region
grows by chaining additional mmap chunks when needed.

`arena_use(a)` makes `a` the current allocation arena and returns the previous
one. Passing `nalla` switches back to the default arena.

`arena_alloc(a, n)` allocates a zero-filled buffer of length `n` inside `a`.
It temporarily switches the current arena, so the allocation is not placed in
whatever arena happened to be active before the call.

`arena_used(a)` returns the number of payload bytes allocated across all chunks
(excluding chunk headers).

`arena_reset(a)` resets every chunk in O(1) per chunk and keeps the memory for
reuse. `arena_free(a)` unmaps all chunks. If `a` was the current arena, the
default arena becomes current again.

See [Memory and arenas](memory-and-arenas.html) for the complete model.

## Casts

The sized-type names are casts, not ordinary functions:

```bhai
i8(expr)    ank8(expr)
i16(expr)   ank16(expr)
i32(expr)   ank32(expr)
i64(expr)   ank64(expr)
ank(expr)   // i64
f64(expr)   // IEEE-754 binary64
```

Casts reinterpret the low bits and sign-extend to 64 bits:

```bhai
bol bhai i8(255);     // -1
bol bhai i16(65535);  // -1
bol bhai i32(4294967295); // -1
bol bhai ank8(127);   // 127
bol bhai f64(42);     // 42
```

`f64(x)` accepts an `f64`, an integer, or a boolean. Anything else is a runtime
type error. Casting an `f64` to a sized integer truncates toward zero; `nan` or
a value outside the signed 64-bit range raises
`Runtime error: invalid float conversion`.

A cast does not modify the expression it is applied to; it produces a new
value of the requested tag. Storing into a typed variable performs the same
cast automatically.

## Aliases at a glance

| English | Hinglish |
|---|---|
| `len` | `lambai` |
| `argc` | `ginti_arg` |
| `argv` | `arg_dikhao` |
| `buf_new` | `dabba_banao` |
| `buf_push` | `dabba_daalo` |
| `buf_to_str` | `dabba_se_shabd` |
| `file_open` | `panna_kholo` |
| `file_read` | `panna_padho` |
| `file_write` | `panna_likho` |
| `file_close` | `panna_band` |
| `file_read_all` | `pura_padho` |
| `file_write_all` | `pura_likho` |
| `net_socket` | `jaal_socket` |
| `net_bind` | `jaal_bandho` |
| `net_listen` | `jaal_suno` |
| `net_accept` | `jaal_pakdo` |
| `net_connect` | `jaal_jodo` |
| `net_send` | `jaal_bhejo` |
| `net_recv` | `jaal_lo` |
| `arena_new` | `jagah_banao` |
| `arena_use` | `jagah_chun` |
| `arena_alloc` | `jagah_me_banao` |
| `arena_used` | `jagah_kitni` |
| `arena_reset` | `jagah_saaf` |
| `arena_free` | `jagah_chhodo` |
| `syscall` | `hukum` |
| `exit_bhai` | `niklo_bhai` |
