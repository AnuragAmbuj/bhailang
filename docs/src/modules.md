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

Result structs:

- `paath.KaatNatija`: `{ ok: sach; data: shabd; err: i32; }`
- `paath.AnkNatija`: `{ ok: sach; val: i64; err: i32; }` (`err = 1` on invalid syntax, `err = 2` on `i64` overflow)

Builder struct (`paath.ShabdJod`):

- Constructors: `paath.shabd_jod(): paath.ShabdJod` (initial capacity 16), `paath.shabd_jod_cap(cap: i64): paath.ShabdJod`
- Methods: `.naya()`, `.naya_cap(cap: i64)`, `.daalo(s: shabd)`, `.daalo_byte(b: i64)`, `.daalo_ank(n: i64)`, `.lambai(): i64`, `.saaf()`, `.banao(): shabd`

Functions:

- `paath.lambai(s: shabd): i64` — byte length of `s`.
- `paath.jodo(a: shabd, b: shabd): shabd` — concatenates `a` and `b`.
- `paath.barabar(a: shabd, b: shabd): sach` — string equality.
- `paath.kaato(s: shabd, shuru: i64, lambai: i64): paath.KaatNatija` —
  bounds-checked O(n) substring extraction.
- `paath.khojo(s: shabd, sub: shabd): i64` — first index of `sub` in `s`, or `-1`.
- `paath.khojo_se(s: shabd, sub: shabd, start: i64): i64` — first index of `sub` at or after `start`, or `-1`.
- `paath.shamil(s: shabd, sub: shabd): sach` — returns `sahi` if `sub` occurs in `s`.
- `paath.shuru_hota(s: shabd, pfx: shabd): sach` — prefix check.
- `paath.khatam_hota(s: shabd, sfx: shabd): sach` — suffix check.
- `paath.chhota(s: shabd): shabd` — ASCII lowercase copy.
- `paath.bada(s: shabd): shabd` — ASCII uppercase copy.
- `paath.kaato_kinare(s: shabd): shabd` — trims leading and trailing ASCII whitespace.
- `paath.badlo(s: shabd, old: shabd, new: shabd): shabd` — replaces all occurrences of `old` with `new`.
- `paath.ank_banao(s: shabd): paath.AnkNatija` — parses a signed 64-bit integer (trimming ASCII whitespace, supporting optional `+`/`-` and `i64` min `-9223372036854775808`).

## `soochi` module

Dynamic arrays (`IntSoochi` and `ShabdSoochi`).

Result structs:

- `soochi.IntNatija`: `{ ok: sach; val: i64; err: i32; }`
- `soochi.ShabdNatija`: `{ ok: sach; val: shabd; err: i32; }`

Constructors:

- `soochi.int_soochi(): soochi.IntSoochi` (initial capacity 8)
- `soochi.int_soochi_cap(cap: i64): soochi.IntSoochi`
- `soochi.shabd_soochi(): soochi.ShabdSoochi` (initial capacity 8)
- `soochi.shabd_soochi_cap(cap: i64): soochi.ShabdSoochi`

Methods on `IntSoochi` / `ShabdSoochi` (using `i64` or `shabd` and `IntNatija` / `ShabdNatija`):

- `.naya()`, `.naya_cap(cap: i64)`
- `.daalo(x)` — append to end, doubling capacity when full.
- `.nikalo(): *Natija` — pop from end (`ok = galat, err = 1` when empty).
- `.pao(i: i64): *Natija` — bounds-checked get.
- `.rakho(i: i64, x): *Natija` — bounds-checked set.
- `.hatao(i: i64): *Natija` — bounds-checked remove at index `i`, shifting later elements left.
- `.lambai(): i64`, `.khali(): sach`, `.saaf()`

## `katara` module

Ring-buffer deques, stacks, and FIFO queues for `i64` and `shabd`.

Result structs: `katara.IntNatija`, `katara.ShabdNatija`.

Constructors:

- `katara.int_deque(): katara.IntDeque`, `katara.shabd_deque(): katara.ShabdDeque`
- `katara.int_dher(): katara.IntDher`, `katara.shabd_dher(): katara.ShabdDher` (stack)
- `katara.int_katar(): katara.IntKatar`, `katara.shabd_katar(): katara.ShabdKatar` (FIFO queue)

Methods:

- `IntDeque` / `ShabdDeque`: `.naya()`, `.naya_cap(cap)`, `.push_front(x)`, `.push_back(x)`, `.pop_front()`, `.pop_back()`, `.peek_front()`, `.peek_back()`, `.lambai()`, `.khali()`, `.saaf()`.
- `IntDher` / `ShabdDher`: `.naya()`, `.naya_cap(cap)`, `.push(x)`, `.pop()`, `.peek()`, `.lambai()`, `.khali()`, `.saaf()`.
- `IntKatar` / `ShabdKatar`: `.naya()`, `.naya_cap(cap)`, `.enqueue(x)`, `.dequeue()`, `.peek()`, `.lambai()`, `.khali()`, `.saaf()`.

## `naksha` module

Open-addressing hash maps with linear probing, tombstones, and 70% load-factor rehashing (FNV-1a for `shabd` keys).

Result structs: `naksha.IntNatija`, `naksha.ShabdNatija`.

Constructors:

- `naksha.shabd_int_naksha(): naksha.ShabdIntNaksha` (`shabd` -> `i64`)
- `naksha.shabd_naksha(): naksha.ShabdNaksha` (`shabd` -> `shabd`)
- `naksha.int_int_naksha(): naksha.IntIntNaksha` (`i64` -> `i64`)

Methods:

- `.naya()`, `.naya_cap(cap)`, `.rakho(k, v)`, `.pao(k): *Natija`, `.hai(k): sach`, `.hatao(k): sach`, `.lambai(): i64`, `.saaf()`.
- Cursor iteration: `.shuru(): i64` (first occupied slot or `-1`), `.agla(slot: i64): i64` (next occupied slot or `-1`), `.kunji_at(slot: i64)` (key at slot, or `""`/`0` if invalid), `.maan_at(slot: i64)` (value at slot, or `0`/`""` if invalid).

## `samuh` module

Open-addressing hash sets (`IntSamuh`, `ShabdSamuh`).

Constructors:

- `samuh.int_samuh(): samuh.IntSamuh`
- `samuh.shabd_samuh(): samuh.ShabdSamuh`

Methods:

- `.naya()`, `.naya_cap(cap)`, `.daalo(x): sach` (returns `sahi` if newly inserted), `.hai(x): sach`, `.hatao(x): sach`, `.lambai(): i64`, `.khali(): sach`, `.saaf()`.
- Cursor iteration: `.shuru(): i64` (first occupied slot or `-1`), `.agla(slot: i64): i64` (next occupied slot or `-1`), `.tattva_at(slot: i64)` (element at slot, or `0`/`""` if invalid).

## `jaal` module

Low-level socket helpers wrapping `setsockopt`, `fcntl`, `poll`, and `close`.

Result struct:

- `jaal.JaalNatija`: `{ ok: sach; val: i64; err: i32; }`
- `jaal.EpollGhatna`: `{ fd: i64; events: i64; }`
- `jaal.EpollGhatnaNatija`: `{ ok: sach; ready: sach; ghatna: EpollGhatna; err: i32; }`
- `jaal.EpollWaitNatija`: `{ ok: sach; count: i64; err: i32; }`

Functions:

- `jaal.set_reuseaddr(fd: i64, on: sach): jaal.JaalNatija`
- `jaal.set_timeout(fd: i64, recv_ms: i64, send_ms: i64): jaal.JaalNatija`
- `jaal.set_nonblocking(fd: i64, on: sach): jaal.JaalNatija`
- `jaal.set_nodelay(fd: i64, on: sach): jaal.JaalNatija`
- `jaal.poll_read(fd: i64, timeout_ms: i64): jaal.JaalNatija` (`val = 1` if readable, `0` on timeout)
- `jaal.close_fd(fd: i64): jaal.JaalNatija`
- `jaal.epoll_create(): jaal.JaalNatija`
- `jaal.epoll_add(epfd: i64, fd: i64, events: i64): jaal.JaalNatija`
- `jaal.epoll_mod(epfd: i64, fd: i64, events: i64): jaal.JaalNatija`
- `jaal.epoll_del(epfd: i64, fd: i64): jaal.JaalNatija`
- `jaal.epoll_wait_one(epfd: i64, timeout_ms: i64): jaal.EpollGhatnaNatija` (retries `EINTR`)
- `jaal.epoll_events_alloc(max_events: i64): i64`, `jaal.epoll_wait_buf(epfd: i64, events_ptr: i64, max_events: i64, timeout_ms: i64): jaal.JaalNatija`, `jaal.epoll_wait(epfd: i64, events_ptr: i64, max_events: i64, timeout_ms: i64): jaal.EpollWaitNatija`, `jaal.epoll_event_fd(events_ptr: i64, idx: i64): i64`, `jaal.epoll_event_events(events_ptr: i64, idx: i64): i64`
- `jaal.pollfd_alloc(n: i64): i64`, `jaal.pollfd_set(ptr: i64, idx: i64, fd: i64, events: i64)`, `jaal.pollfd_revents(ptr: i64, idx: i64): i64`, `jaal.poll_many(fds_ptr: i64, nfds: i64, timeout_ms: i64): jaal.JaalNatija`

## `tcp` module

High-level IPv4 TCP server and client sockets.

Structs:

- `tcp.TcpServer`: `{ fd: i64; port: i64; }`
- `tcp.TcpConn`: `{ fd: i64; peer_ip: shabd; peer_port: i64; }`
- `tcp.TcpServerNatija`: `{ ok: sach; server: TcpServer; err: i32; }`
- `tcp.TcpConnNatija`: `{ ok: sach; conn: TcpConn; err: i32; }`
- `tcp.TcpSendNatija`: `{ ok: sach; bheje: i64; err: i32; }`
- `tcp.TcpRecvNatija`: `{ ok: sach; data: shabd; n: i64; eof: sach; err: i32; }`

Functions & methods:

- `tcp.listen(ip: shabd, port: i64, backlog: i64): tcp.TcpServerNatija`
- `tcp.connect(ip: shabd, port: i64): tcp.TcpConnNatija`
- `TcpServer.accept(): tcp.TcpConnNatija`, `TcpServer.set_nonblocking(on: sach): i32`, `TcpServer.band(): i32`
- `TcpConn.bhejo(data: shabd): tcp.TcpSendNatija` (handles partial writes)
- `TcpConn.lo(max_bytes: i64): tcp.TcpRecvNatija`
- `TcpConn.lo_exact(n: i64): tcp.TcpRecvNatija`
- `TcpConn.set_timeout(recv_ms: i64, send_ms: i64): i32`, `TcpConn.shutdown(how: i64): i32`, `TcpConn.band(): i32`

## `udp` module

High-level IPv4 UDP sockets.

Structs:

- `udp.UdpSocket`: `{ fd: i64; port: i64; }`
- `udp.UdpSocketNatija`: `{ ok: sach; sock: UdpSocket; err: i32; }`
- `udp.UdpSendNatija`: `{ ok: sach; bheje: i64; err: i32; }`
- `udp.UdpRecvNatija`: `{ ok: sach; data: shabd; n: i64; peer_ip: shabd; peer_port: i64; err: i32; }`

Functions & methods:

- `udp.bind(ip: shabd, port: i64): udp.UdpSocketNatija`
- `udp.client(): udp.UdpSocketNatija`
- `UdpSocket.bhejo_ko(ip: shabd, port: i64, data: shabd): udp.UdpSendNatija`
- `UdpSocket.lo_se(max_bytes: i64): udp.UdpRecvNatija`
- `UdpSocket.set_timeout(recv_ms: i64, send_ms: i64): i32`, `UdpSocket.set_broadcast(on: sach): i32`, `UdpSocket.band(): i32`

## `prakriya` module

Multi-process and pipe concurrency primitives (`pipe2`, `fork`, `wait4`, `kill`, `dup2`, `execve`).

Structs:

- `prakriya.PrakriyaNatija`: `{ ok: sach; val: i64; err: i32; }`
- `prakriya.PipeNatija`: `{ ok: sach; read_fd: i64; write_fd: i64; err: i32; }`
- `prakriya.WaitNatija`: `{ ok: sach; pid: i64; code: i64; exited: sach; err: i32; }`
- `prakriya.ReadNatija`: `{ ok: sach; data: shabd; n: i64; eof: sach; err: i32; }`

Functions:

- `prakriya.pipe_banao(): prakriya.PipeNatija`
- `prakriya.fork_karo(): prakriya.PrakriyaNatija` (`val = 0` in child, child PID in parent)
- `prakriya.wait_pid(pid: i64, nohang: sach): prakriya.WaitNatija` (retries `EINTR`; extracts exit code when `exited` is `sahi`)
- `prakriya.bhejo_signal(pid: i64, sig: i64): prakriya.PrakriyaNatija`
- `prakriya.dup2_fd(oldfd: i64, newfd: i64): prakriya.PrakriyaNatija`
- `prakriya.band_fd(fd: i64): prakriya.PrakriyaNatija`
- `prakriya.pipe_likho(fd: i64, data: shabd): prakriya.PrakriyaNatija`
- `prakriya.pipe_padho(fd: i64, max_bytes: i64): prakriya.ReadNatija`
- `prakriya.exec_argv(path: shabd, argv_ptr: i64)` (exits with status `127` if `execve` fails)
- `prakriya.exec_cmd(path: shabd, arg1: shabd, arg2: shabd)` (builds `argv` via `str_ptr` and calls `exec_argv`)

## `dns` module

Pure-Bhailang IPv4 DNS resolution (`/etc/hosts`, `/etc/resolv.conf`, RFC 1035 UDP A-record queries with `0xC0` pointer compression and a 16-hop loop guard).

Struct:

- `dns.DnsNatija`: `{ ok: sach; ip: shabd; err: i32; }`

Functions:

- `dns.is_ipv4(s: shabd): sach` — validates dotted-quad IPv4 addresses (rejects leading zeros, out-of-range octets, and malformed inputs)
- `dns.resolve_hosts(host: shabd): dns.DnsNatija` — case-insensitive lookup in `/etc/hosts`
- `dns.resolv_nameserver(): shabd` — reads the first valid IPv4 `nameserver` from `/etc/resolv.conf` (falls back to `"127.0.0.1"`)
- `dns.resolve_with_server(host: shabd, dns_ip: shabd, port: i64): dns.DnsNatija` — sends an RFC 1035 UDP `A` query to `dns_ip:port` with a 3s receive timeout
- `dns.resolve(host: shabd): dns.DnsNatija` — checks `is_ipv4`, then `resolve_hosts`, then `resolve_with_server(host, resolv_nameserver(), 53)`

## `tls` module

TLS client stream over `/usr/bin/openssl s_client -quiet -no_ign_eof -connect` via `pipe2` + `fork` + `dup2` + `execve`.

Structs:

- `tls.TlsConn`: `{ pid: i64; in_fd: i64; out_fd: i64; }`
- `tls.TlsConnNatija`: `{ ok: sach; conn: TlsConn; err: i32; }`
- `tls.TlsSendNatija`: `{ ok: sach; bheje: i64; err: i32; }`
- `tls.TlsRecvNatija`: `{ ok: sach; data: shabd; n: i64; eof: sach; err: i32; }`

Functions & methods:

- `tls.connect(host: shabd, port: i64): tls.TlsConnNatija`
- `TlsConn.bhejo(data: shabd): tls.TlsSendNatija`
- `TlsConn.lo(max_bytes: i64): tls.TlsRecvNatija`
- `TlsConn.band(): i32` (closes pipes and reaps the child `openssl` process)

## `json` module

Pure-Bhailang RFC 8259 JSON validator, top-level key lookup helpers, string escaper, and builder.

Structs:

- `json.JsonNatija`: `{ ok: sach; val: shabd; err: i32; }`
- `json.JsonIntNatija`: `{ ok: sach; val: i64; err: i32; }`
- `json.JsonBoolNatija`: `{ ok: sach; val: sach; err: i32; }`
- `json.JsonBanao`: `{ ptr: i64; len: i64; cap: i64; count: i64; }`

Functions & methods:

- `json.validate(src: shabd): json.JsonNatija` — validates RFC 8259 JSON syntax (strings, escapes, `\uXXXX` hex escapes, numbers, arrays, objects, literals) with a nesting depth guard
- `json.get_str(src: shabd, key: shabd): json.JsonNatija` — extracts a top-level string value by key
- `json.get_int(src: shabd, key: shabd): json.JsonIntNatija` — extracts a top-level integer value by key
- `json.get_bool(src: shabd, key: shabd): json.JsonBoolNatija` — extracts a top-level boolean value by key
- `json.escape_str(s: shabd): shabd` — escapes a string for JSON output
- `json.json_banao(): json.JsonBanao` — creates a new JSON object builder
- `JsonBanao.add_str(k: shabd, v: shabd)` — appends a string field
- `JsonBanao.add_int(k: shabd, v: i64)` — appends an integer field
- `JsonBanao.add_bool(k: shabd, v: sach)` — appends a boolean field
- `JsonBanao.banao(): shabd` — finalizes and returns the `{...}` JSON string

## `krypto` module

Pure-Bhailang encoding and hashing primitives: hex, RFC 4648 Base64, IEEE 802.3 CRC-32, and FIPS 180-4 SHA-256.

Struct:

- `krypto.KryptoNatija`: `{ ok: sach; data: shabd; err: i32; }`

Functions:

- `krypto.hex_encode(s: shabd): shabd` — lowercase hexadecimal encoding
- `krypto.hex_decode(hex: shabd): krypto.KryptoNatija` — hexadecimal decoding (rejects odd length or invalid hex digits)
- `krypto.b64_encode(s: shabd): shabd` — RFC 4648 Base64 encoding with `=` padding
- `krypto.b64_decode(b64: shabd): krypto.KryptoNatija` — RFC 4648 Base64 decoding with padding validation
- `krypto.crc32(s: shabd): i64` — IEEE 802.3 CRC-32 checksum (returned as unsigned 32-bit value in `i64`)
- `krypto.sha256_hex(s: shabd): shabd` — FIPS 180-4 SHA-256 digest as a 64-character lowercase hex string

## `dhaga` module

1:1 OS threads (`SYS_CLONE` with thread-local arenas), futex-backed mutexes, 64-bit atomics, and bounded MPMC channels in shared heap.

Structs:

- `dhaga.Dhaga`: `{ handle: i64; }`
- `dhaga.Tala`: `{ ptr: i64; }`
- `dhaga.AtomicI64`: `{ ptr: i64; }`
- `dhaga.IntNatija`: `{ ok: sach; val: i64; err: i32; }`
- `dhaga.ShabdNatija`: `{ ok: sach; val: shabd; err: i32; }`
- `dhaga.IntSandesh`: `{ ctrl: i64; }`
- `dhaga.ShabdSandesh`: `{ ctrl: i64; }`

Functions & methods:

- `dhaga.dhaga_banao(handle: i64): dhaga.Dhaga` — wraps a thread handle returned by `dhaga_spawn(fn, arg)`
- `Dhaga.join(): i64` — blocks until the thread exits and returns its return value (`thread_join`)
- `Dhaga.detach()` — detaches the thread so its stack and TCB are reaped automatically (`thread_detach`)
- `Dhaga.tid(): i64` — returns the caller's OS thread ID (`thread_tid`)
- `dhaga.tala_banao(): dhaga.Tala` — allocates and initializes a futex-backed mutex (`0`)
- `Tala.lock()`, `Tala.unlock()`, `Tala.try_lock(): sach`, `Tala.band()`
- `dhaga.atomic_banao(v: i64): dhaga.AtomicI64` — allocates a 64-bit atomic integer initialized to `v`
- `AtomicI64.load(): i64`, `AtomicI64.store(v: i64)`, `AtomicI64.add(d: i64): i64`, `AtomicI64.cas(exp: i64, des: i64): sach`, `AtomicI64.band()`
- `dhaga.int_sandesh(cap: i64): dhaga.IntSandesh` — creates a bounded MPMC `i64` channel with capacity `cap`
- `IntSandesh.bhejo(v: i64)`, `IntSandesh.lo(): i64`, `IntSandesh.try_bhejo(v: i64): sach`, `IntSandesh.try_lo(): dhaga.IntNatija`, `IntSandesh.band()`
- `dhaga.shabd_sandesh(cap: i64): dhaga.ShabdSandesh` — creates a bounded MPMC `shabd` channel (copies string bytes through shared heap into receiver's thread-local arena)
- `ShabdSandesh.bhejo(v: shabd)`, `ShabdSandesh.lo(): shabd`, `ShabdSandesh.try_bhejo(v: shabd): sach`, `ShabdSandesh.try_lo(): dhaga.ShabdNatija`, `ShabdSandesh.band()`
