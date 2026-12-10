# Lifting compiler, stdlib, and runtime constraints — design

**Status:** proposed, awaiting approval
**Date:** 2026-12-08
**Scope:** Phased 4-PR roadmap (PR9, PR10, PR11, PR12) to lift practical
ergonomic, language, concurrency, networking, and C-interoperability
constraints in Bhailang after the value structs, protocols, modules, and stdlib
data-structures/networking work.

## Intent

Bhailang now has static x86-64 compilation, value structs (`dhancha bhai`),
protocols (`niyam bhai`), embedded modules (`mangao bhai`), heap-backed data
structures (`soochi`, `katara`, `naksha`, `samuh`), and raw TCP/UDP networking
(`jaal`, `tcp`, `udp`). However, real-world programs and parallel test/build
workflows still hit several concrete constraints:

1. **Parallel compiler invocations collide** because `bhaic` writes fixed
   `.__bhaic_tmp.s` / `.__bhaic_tmp.o` filenames in the current directory.
2. **Functions cannot be mutually recursive or forward-referenced** because the
   single-pass parser requires every `kaam bhai` to be defined before its first
   call site.
3. **Maps and sets cannot be iterated** (`naksha`, `samuh`) and **string
   utilities are minimal** (`paath` lacks `ShabdJod` builder, search, split,
   trim, replace, case conversion, and integer parsing).
4. **Top-level variables are invisible inside functions**, forcing state to be
   threaded through every parameter list.
5. **Concurrency is limited to raw `fork`**, with no `poll`/`epoll` event loop,
   no structured pipe/process spawning module, and no safe multi-threading
   story.
6. **Networking lacks hostname resolution and TLS**, leaving `tcp`/`udp` tied
   to raw IPv4 literals and plaintext sockets.

This specification defines a 4-PR roadmap to lift these constraints cleanly
while preserving Bhailang's static x86-64 ELF output and zero-libc runtime:

- **PR9 (`feat/pr9-ergonomics`)**: Compiler quick wins (PID temp files, 2-pass
  function signature pre-registration) + stdlib ergonomics (`naksha`/`samuh`
  cursor iteration, `paath` `ShabdJod` & string utilities).
- **PR10**: `.bss` global variables accessible inside functions (with closures
  explicitly scoped out) + non-blocking I/O (`poll`/`epoll` in `lib/jaal.bhai`)
  and process/pipe management (`lib/prakriya.bhai`), with `clone`-thread safety
  analysis.
- **PR11**: Pure-Bhailang UDP DNS resolver (`lib/dns.bhai`) + TLS integration
  options (BearSSL static linking vs. PR10 subprocess wrapper).
- **PR12**: C Library Porting vs. C Static Interoperability (`bahar kaam bhai`
  SysV x86-64 ABI bridge, `ld` static library pass-through, and freestanding
  vs. musl `libc.a` linking boundaries).

## Why now

- Parallel test runners and concurrent `bhaic` builds fail intermittently on
  shared temp filenames.
- Writing non-trivial stdlib modules (`dns.bhai`, parsers, state machines)
  without string search/trim/split, `ShabdJod`, map iteration, or mutual
  recursion forces awkward workarounds.
- Staging the work into PR9 → PR10 → PR11 keeps each PR small, reviewable, and
  independently testable: PR9 unblocks `paath` utilities needed by PR11's DNS
  parser; PR10 provides `poll`/`epoll` and `pipe2`/`fork`/`execve` needed by
  event-driven servers and optional TLS subprocess fallback.

## Goals

### PR9: Compiler Quick Wins + Stdlib Ergonomics
- Parallel-safe `bhaic` temp filenames using `SYS_GETPID` (`39`) in `.bss`.
- Mutual recursion and forward-declared functions via a 2-pass function
  signature pre-registration pass in `parse_program` and `module_parse_one`.
- Zero-allocation cursor iteration (`shuru`, `agla`, `kunji_at`, `maan_at`,
  `tattva_at`) on `naksha` (`ShabdIntNaksha`, `ShabdNaksha`, `IntIntNaksha`)
  and `samuh` (`IntSamuh`, `ShabdSamuh`).
- `ShabdJod` string builder and rich string utilities (`khojo`, `khojo_se`,
  `shamil`, `shuru_hota`, `khatam_hota`, `chhota`, `bada`, `kaato_kinare`,
  `badlo`, `ank_banao`, `todo_count`/`todo_at`) in `lib/paath.bhai`.

### PR10: Globals & Non-Blocking / Multi-Process Concurrency
- Top-level `bhai ye hai` variables allocated in `.bss` (`__g_<id>`) and
  accessible inside `kaam bhai` functions, with local/parameter shadowing.
- Clear documented rationale for keeping closures out of scope.
- `poll_many` (`SYS_POLL = 7`) and `epoll` (`epoll_create1 = 291`,
  `epoll_ctl = 233`, `epoll_wait = 232`) wrappers with `EpollGhatna` in
  `lib/jaal.bhai`.
- Process and pipe management (`pipe2`, `fork`, `waitpid`, `kill`, `dup2`,
  `execve`) in `lib/prakriya.bhai` + optional `proc_spawn` helper in
  `src/runtime_emit.s`.
- Clear documented safety rationale for rejecting `clone(CLONE_VM)` threads
  without thread-local arenas.

### PR11: Pure-Bhailang DNS + TLS Options
- Pure-Bhailang UDP DNS resolver in `lib/dns.bhai` supporting IPv4 literals,
  `/etc/hosts`, `/etc/resolv.conf`, RFC 1035 UDP queries, and DNS name
  compression (`0xC0` pointers).
- Concrete TLS integration plan: static **BearSSL** (`libbearssl.a`) via `ld`
  pass-through + `__bhai_tls_*` ABI shims as the recommended path, with a
  PR10-based `openssl s_client` / `stunnel` subprocess fallback.

## Non-goals

- **Closures / first-class function values**: Bhailang has no function pointer
  types or indirect call syntax, and heap-captured stack locals conflict with
  `jagah bhai` region lifetimes.
- **`clone(CLONE_VM)` OS threads**: Unsafe against global `.bss` arena state
  (`__rt_cur_arena`, `__rt_default_arena`, non-atomic `__rt_arena_bump`)
  without `%fs:` TLS and allocator locking.
- **Pure-Bhailang TLS 1.3**: Implementing X25519, AES-GCM/ChaCha20-Poly1305,
  SHA-256/384, HKDF, RSA/ECDSA, ASN.1 X.509, and trust-store verification in
  Bhailang is out of scope for PR11.
- **IPv6 (`AF_INET6`) sockets or `AAAA` DNS resolution**: Deferred until `jaal`,
  `tcp`, and `udp` support `AF_INET6`.
- **Full `struct`/`protocol` forward-declaration**: Only `kaam bhai` signatures
  are pre-registered in PR9; `dhancha bhai` and `niyam bhai` still must be
  declared before functions whose signatures reference them.

## Anti-goals

The design fails if any of these are true:

- Concurrent `bhaic` processes overwrite or unlink each other's temp files.
- Mutually recursive functions fail to compile or silently mis-type arguments
  or return values.
- `naksha`/`samuh` cursor iteration allocates heap/arena memory per step.
- `ShabdJod` exhibits $O(N^2)$ arena copy behaviour on repeated `jodo` calls.
- A function reading/writing a global variable corrupts `main`'s stack frame or
  bypasses `jagah bhai` escape checks.
- `epoll_wait` passes a mis-sized `struct epoll_event` (16 bytes instead of
  packed 12 bytes on x86-64), corrupting adjacent array elements.
- DNS compression pointer parsing enters an infinite loop on malformed packets.
- Generated binaries lose static linking (outside explicit `-l` opt-in if
  requested, though BearSSL uses static `libbearssl.a`).

## Constraints

- The compiler is written in Intel x86-64 assembly (`src/*.s`) and invokes
  `as` and `ld` to produce static x86-64 ELF binaries with no libc.
- `USER_FN_SIZE` is `240` bytes (`src/constants.s:161`), with 8 bytes of
  trailing padding at offset `232`.
- `SYMBOL_SIZE` is `112` bytes (`src/constants.s:158`): `name(64) + name_len(8)
  + stack_offset(8) + var_type(8) + region_id(8) + is_dead(8) + var_size(8)`.
- `src/modules.s:389-392` currently forbids `mangao bhai` inside embedded
  modules, so `lib/*.bhai` modules cannot import `soochi` unless module-to-module
  imports are explicitly enabled.
- Runtime arena pointers `__rt_cur_arena` and `__rt_default_arena`
  (`src/runtime_emit.s:27-28`) are process-global `.bss` qwords, and
  `__rt_arena_bump` (`src/runtime_emit.s:98-132`) is non-atomic.
- `lib/paath.bhai` already defines `KaatNatija`, `lambai`, `jodo`, `barabar`,
  and `kaato`; `lib/naksha.bhai` already defines `IntNatija` and `ShabdNatija`.

## Terminology

| Term | Meaning |
|---|---|
| `ShabdJod` | Mutable string builder struct in `lib/paath.bhai` |
| `EpollGhatna` | Event result struct (`fd`, `events`, `data`) in `lib/jaal.bhai` |
| `PrakriyaNatija` | Process/pipe operation result struct in `lib/prakriya.bhai` |
| `DnsNatija` | DNS lookup result struct (`ok`, `ip`, `err`) in `lib/dns.bhai` |
| `shuru` / `agla` | Cursor start / next slot methods (`-1` when exhausted) |
| `ank_banao` | Parse `shabd` to `IntNatija` (`i64`) |
| `kaato_kinare` | Trim leading/trailing ASCII whitespace |

---

## PR9: Compiler Quick Wins + Stdlib Ergonomics

### 1. Parallel-safe `bhaic` temp filenames

**Files:** `src/constants.s`, `src/main.s`

#### Design
- Add `.equ SYS_GETPID, 39` to `src/constants.s`.
- Move `tmp_asm_path` and `tmp_obj_path` (`src/main.s:128-129`) from `.rodata`
  into `.bss` as 64-byte buffers (`tmp_asm_path: .skip 64`,
  `tmp_obj_path: .skip 64`).
- At startup in `_start`, invoke `syscall` with `SYS_GETPID` (`39`) to obtain
  the compiler process ID, then format `.__bhaic_tmp_<pid>.s` and
  `.__bhaic_tmp_<pid>.o` using `int_to_str` (`src/strings.s:69`), appending the
  null terminator.

#### Edge cases
- `-S` (`cli_emit_asm == 1`) skips writing temp `.s`/`.o` files and writes
  directly to the output `.s` path; no temp file is created or unlinked.
- `.Lerr_as` (`src/main.s:439`) and `.Lerr_ld` (`src/main.s:447`) already unlink
  both `tmp_asm_path` and `tmp_obj_path` on assembler/linker failure, so
  per-PID temp files are cleaned up on both success and error paths.

---

### 2. Mutual recursion and forward-declared functions

**Files:** `src/constants.s`, `src/symtab.s`, `src/parser.s`, `src/modules.s`

#### Design
Currently `parse_program` (`src/parser.s:2044`) and `module_parse_one`
(`src/modules.s:350`) parse and emit each `kaam bhai` in a single pass, so
calling a function declared later in the same file fails lookup.

- **Pre-registration pass**: Add a Pass 1 loop immediately before `.Lpp_loop`
  in `parse_program` (`src/parser.s:2066`) and before `.Lmpo_loop` in
  `module_parse_one` (`src/modules.s:379`).
- **Signature extraction**: Factor `parse_fn_sig` out of `parse_fn_def`
  (`src/parser.s:2160-2265`) to parse `(name, receiver, params, ret_type)` and
  register the entry via `fn_add` without emitting body code.
- **Body skipping in Pass 1**: After `parse_fn_sig`, scan tokens from `{`
  (`TOK_LBRACE`) to the matching `}` (`TOK_RBRACE`) by tracking brace depth.
  Non-`kaam bhai` top-level items are skipped or left for Pass 2.
- **`body_parsed` flag**: Repurpose the unused 8 bytes of padding at offset
  `232` in `USER_FN_SIZE` (`240` bytes, `src/constants.s:161`) as `body_parsed`
  (initialized to `0` by `fn_add`). In Pass 2, `parse_fn_def` looks up the
  pre-registered entry, checks `body_parsed == 0`, sets `body_parsed = 1`, and
  emits the function body. Duplicate function definitions are detected when
  `body_parsed == 1` (or during Pass 1 if already registered).

#### Edge cases
- Brace skipping is exact even when strings contain `{` or `}`, because the
  lexer tokenizes string literals as `TOK_STR`.
- `dhancha bhai` and `niyam bhai` types referenced in function parameter or
  return annotations must still appear before functions that use them in their
  signatures (unless structs/protocols are also pre-registered in Pass 1, which
  is out of scope here).
- Module-qualified calls (`mod.fn(...)`) in Pass 2 resolve against all
  pre-registered functions in that module.

---

### 3. Hash map & set cursor iteration

**Files:** `lib/naksha.bhai`, `lib/samuh.bhai` (and optionally `src/modules.s`)

#### Design
Because `src/modules.s:389-392` currently forbids `mangao bhai` inside embedded
modules, `naksha.bhai` and `samuh.bhai` cannot import `soochi` to return list
collections without lifting that restriction. Adding **zero-allocation cursor
iteration** directly on the map and set structs works immediately with zero
compiler changes and zero heap allocation:

- **On `ShabdIntNaksha`, `ShabdNaksha`, `IntIntNaksha` (`lib/naksha.bhai`)**:
  - `shuru(): i64` — returns the first slot index `i` in `[0, cap)` where
    `states[i] == 1` (occupied), or `-1` if empty.
  - `agla(slot: i64): i64` — scans from `slot + 1` to `cap - 1` and returns the
    next index with `states[i] == 1`, or `-1` when exhausted.
  - `kunji_at(slot: i64)` — returns the key (`shabd` or `i64`) at `slot`.
  - `maan_at(slot: i64)` — returns the value (`i64` or `shabd`) at `slot`.
- **On `IntSamuh`, `ShabdSamuh` (`lib/samuh.bhai`)**:
  - `shuru(): i64` — first occupied slot index, or `-1`.
  - `agla(slot: i64): i64` — next occupied slot index after `slot`, or `-1`.
  - `tattva_at(slot: i64)` — returns the element (`i64` or `shabd`) at `slot`.
- **Optional follow-up**: If module-to-module `mangao bhai` (with visited-set
  deduplication in `src/modules.s`) is enabled, also expose `.kunjis():
  ShabdSoochi` / `IntSoochi` and `.maans()` convenience methods.

#### Edge cases
- Empty containers (`cap == 0 || len == 0`) return `-1` from `shuru()` and
  `agla()`.
- Out-of-bounds `slot` (`slot < 0 || slot >= cap`) or non-occupied `slot`
  (`states[slot] != 1`) in `kunji_at`, `maan_at`, or `tattva_at` safely returns
  the default (`0` for `i64`, `""` for `shabd`) without out-of-bounds memory
  reads.
- Mutating the container (`rakho`, `hatao`, `saaf`) during cursor iteration
  invalidates the cursor because `_rehash` can resize and relocate slots; this
  is documented as undefined iteration order / invalidated cursor.

---

### 4. String transformations & builder

**Files:** `lib/paath.bhai`

#### Design
Add a mutable string builder and standard string utilities to `lib/paath.bhai`:

- **`ShabdJod` (StringBuilder)**:
  - Backed by `mem_alloc` / `mem_realloc` (`src/runtime_emit.s:2013, 2026`)
    with `len` and `cap` fields, avoiding $O(N^2)$ arena string concatenation.
  - Methods: `shabdjod_naya()` / `jodo(s: shabd)`, `jodo_byte(b: i64)`,
    `jodo_ank(n: i64)`, `banao(): shabd` (allocates exact buffer via `buf_new`
    and converts via `buf_to_str`), `saaf()`, and `mukt()` (frees backing
    heap buffer via `mem_free`).
- **Search & predicates**:
  - `khojo(haystack: shabd, needle: shabd): i64` — first index or `-1`.
  - `khojo_se(haystack: shabd, needle: shabd, start: i64): i64` — first index
    at or after `start`, or `-1`.
  - `shamil(haystack: shabd, needle: shabd): sach` — substring containment.
  - `shuru_hota(s: shabd, prefix: shabd): sach` — prefix check.
  - `khatam_hota(s: shabd, suffix: shabd): sach` — suffix check.
- **Transformations**:
  - `chhota(s: shabd): shabd` — ASCII lowercase (`A-Z` → `a-z`).
  - `bada(s: shabd): shabd` — ASCII uppercase (`a-z` → `A-Z`).
  - `kaato_kinare(s: shabd): shabd` — trim leading/trailing ASCII whitespace
    (`' '`, `'\t'`, `'\n'`, `'\r'`).
  - `badlo(s: shabd, old: shabd, new: shabd): shabd` — replace all
    non-overlapping occurrences of `old` with `new` using `ShabdJod`.
- **Parsing & splitting**:
  - `ank_banao(s: shabd): IntNatija` — parse signed base-10 `i64` (leading
    `+`/`-`, digit validation, overflow detection). Note: define `IntNatija`
    (or reuse `AnkNatija` if avoiding name collision when both `naksha` and
    `paath` are imported in the same program).
  - `todo_count(s: shabd, delim: shabd): i64` and `todo_at(s: shabd, delim:
    shabd, idx: i64): shabd` — zero-cross-module-import delimiter splitting
    (or `todo(): ShabdSoochi` if module-to-module `mangao bhai` is added).

#### Edge cases
- **Empty needle `""`**: `khojo(s, "")` returns `0` (if `len(s) >= 0`);
  `badlo(s, "", new)` must return `s` unchanged (or avoid infinite loop when
  advancing index by `0`).
- **`i64` minimum & overflow in `ank_banao`**: `-9223372036854775808` must
  parse cleanly without signed overflow on negation; values outside
  `[-9223372036854775808, 9223372036854775807]`, empty strings, or non-digit
  characters return `ok: galat`.
- **Empty string construction**: `banao()` on an empty `ShabdJod` or `kaato_kinare`
  on an all-whitespace string uses `buf_new(0)` + `buf_to_str`.

---

## PR10: Globals & Non-Blocking / Multi-Process Concurrency

### 5. Globals accessible inside functions (and closures feasibility)

**Files:** `src/constants.s`, `src/symtab.s`, `src/parser.s`, `src/main.s`

#### Design
Currently top-level `bhai ye hai` variables in `main` are allocated on `main`'s
stack (`[rbp - off]`), and `parse_fn_def` (`src/parser.s:2160`) saves and wipes
`symtab_buf`, making top-level variables invisible inside `kaam bhai`.

- **`.bss` global allocation**: When `in_function == 0 && scope_depth == 1`,
  allocate top-level `bhai ye hai` variables in a new `bss_buffer` emitted in
  `src/main.s` before `all_fns_buf`:
  `__g_<id>: .skip <size>` (`16` bytes `[tag, payload]` for scalars,
  `type_size` bytes for structs/protocols).
- **`SYMBOL_SIZE` expansion**: Grow `SYMBOL_SIZE` (`src/constants.s:158`) from
  `112` to `128` bytes to store `global_id` (`-1` for stack locals, `>= 0` for
  globals).
- **Codegen updates**: Update `emit_load_var` (`src/parser.s:434`),
  `emit_store_var` (`src/parser.s:467`), and `emit_addr_stack`
  (`src/parser.s:559`) to emit RIP-relative addressing `[__g_<id> + rip]` when
  `global_id >= 0`.
- **Symbol table visibility**: Maintain a separate `global_symtab_buf` (or
  preserve global entries in `sym_lookup_full` fallback) so `kaam bhai`
  functions resolve globals while local variables and parameters shadow them.

#### Edge cases
- **Pre-initialization state**: Globals in `.bss` start zero-initialized
  (`TAG_NALLA` / `0`) until `main` executes their top-level initializer.
  Calling a function from a top-level initializer before a later global is
  initialized observes `nalla`/`0`.
- **`jagah bhai` escape safety**: Existing `jagah bhai` escape checks
  (`src/parser.s`) already compare target `region_id` against source
  `region_id`. Globals have `region_id == 0`, so assigning a region-local
  string/buffer into a global inside `jagah bhai` is naturally blocked at
  compile time.

#### Closures feasibility: Out of scope
Closures are **explicitly out of scope**:
1. Bhailang has no first-class function values, no function pointer types, and
   no indirect call syntax.
2. Capturing mutable stack locals across `return` requires heap-allocated
   capture environments and reference lifetime tracking, which conflicts with
   Bhailang's `jagah bhai` arena reset model.
3. Globals combined with `dhancha bhai` / `niyam bhai` cover stateful
   callbacks cleanly without GC or capture environments.

---

### 6. Concurrency beyond raw `fork` (`epoll`/`poll`, `prakriya`, and `clone` feasibility)

**Files:** `lib/jaal.bhai`, `lib/prakriya.bhai` (new), `src/modules.s`,
`src/runtime_emit.s`

#### `clone`-based threads (`CLONE_VM`) feasibility: Unsafe / Not recommended
Shared-memory `clone(CLONE_VM)` threads are **unsafe** in the current runtime:
- `__rt_cur_arena` and `__rt_default_arena` (`src/runtime_emit.s:27-28`) are
  process-global `.bss` qwords.
- `__rt_arena_bump` (`src/runtime_emit.s:98-132`) performs non-atomic loads,
  increments, and stores.
- Concurrent threads would corrupt arena bump pointers, interleave string
  allocations, and hijack each other's `jagah bhai` regions. Supporting threads
  safely would require per-thread `%fs:` TLS via `arch_prctl` plus locking
  around `mem_alloc` and containers. Multi-process concurrency (`fork` + pipes
  + `epoll`) avoids all shared-memory hazards.

#### Design
1. **Event loop (`lib/jaal.bhai`)**:
   - Add `EpollGhatna` struct (`fd: i64`, `events: i64`, `data: i64`).
   - Add `poll_many` wrapping `SYS_POLL` (`7`) over an array/buffer of
     `struct pollfd` entries with millisecond timeout.
   - Add `epoll_create` (`SYS_EPOLL_CREATE1 = 291`), `epoll_ctl`
     (`SYS_EPOLL_CTL = 233`, ops `EPOLL_CTL_ADD = 1`, `DEL = 2`, `MOD = 3`),
     and `epoll_wait` (`SYS_EPOLL_WAIT = 232`) returning `EpollGhatna` results
     and event counts.
2. **Process & pipe management (`lib/prakriya.bhai` + optional `proc_spawn` in `src/runtime_emit.s`)**:
   - Wrap Linux syscalls: `pipe2` (`293`, with `O_CLOEXEC`/`O_NONBLOCK` flags),
     `fork` (`57`), `waitpid` (`61`, supporting `WNOHANG`), `kill` (`62`), and
     `dup2` (`33`).
   - Provide `proc_exec` / `proc_spawn` helper (in `runtime_emit.s` or
     Bhailang) to build null-terminated `argv` and `envp` C-string pointer
     arrays for `SYS_EXECVE` (`59`).
   - Provide high-level `Prakriya` struct (`pid`, `stdin_fd`, `stdout_fd`,
     `stderr_fd`) for spawning child processes with piped stdio.

#### Edge cases
- **Packed `struct epoll_event` on x86-64**: On x86-64 Linux, `struct
  epoll_event` is **packed 12 bytes** (`4B events` + `8B data`), *not* 16
  bytes. Buffer allocation and stride indexing in `lib/jaal.bhai` must use
  `12 * max_events` and offsets `+0` (4B) / `+4` (8B).
- **`EINTR` retries**: `poll`, `epoll_wait`, and `waitpid` can return `-4`
  (`EINTR`) when a signal (e.g. `SIGCHLD`) arrives; wrappers should retry or
  surface `EINTR` cleanly.
- **`SIGPIPE` / `MSG_NOSIGNAL`**: Writing to a closed pipe or socket raises
  `SIGPIPE` by default, terminating the process. Use `MSG_NOSIGNAL` (`0x4000`)
  on `sendto`/`send` and document/ignore `SIGPIPE` (`rt_sigaction`) when using
  pipes.

---

## PR11: Pure-Bhailang DNS + TLS Options

### 7. Pure-Bhailang UDP DNS resolver

**Files:** `lib/dns.bhai` (new), `src/modules.s` (register `"dns"`)
**Dependencies:** PR9 `lib/paath.bhai` utilities (`kaato_kinare`, `khojo`,
`todo_count`/`todo_at`, `ank_banao`) and existing `lib/udp.bhai` (`lib/tcp.bhai`
for optional TC fallback).

#### Design
Implement `dns.suljhao(host: shabd): DnsNatija` (and `dns.suljhao_sab` if
multiple records are needed) in pure Bhailang:

1. **IPv4 literal fast-path**: If `host` parses as `a.b.c.d` (`0..255` each),
   return `DnsNatija(ok: sahi, ip: host, err: 0)` immediately without network I/O.
2. **`/etc/hosts` lookup**: Read `/etc/hosts` via `file_read_all`, strip `#`
   comments and whitespace, and match exact hostnames to IPv4 addresses.
3. **`/etc/resolv.conf` nameserver discovery**: Parse `nameserver <ip>` lines
   (skipping IPv6 addresses), falling back to `1.1.1.1` / `8.8.8.8` if none
   are found.
4. **RFC 1035 UDP query**:
   - Build DNS header: random/monotonic 16-bit `ID`, flags `RD = 1` (`0x0100`),
     `QDCOUNT = 1`.
   - Encode `QNAME` as length-prefixed labels terminated by `0x00`, followed by
     `QTYPE = A (1)` and `QCLASS = IN (1)`.
   - Send to nameserver port `53` via `udp.client()` with `set_timeout` and
     bounded retries.
5. **Response parsing**:
   - Validate matching `ID`, `QR = 1`, `RCODE == 0`, and `ANCOUNT > 0`.
   - Skip question section, then iterate answer RRs, following **DNS name
     compression pointers** (`(byte & 0xC0) == 0xC0`, 14-bit offset).
   - Extract the first `TYPE == A (1)`, `CLASS == IN (1)`, `RDLENGTH == 4`
     record and format `RDATA` as `"a.b.c.d"`.

#### Edge cases
- **Compression pointer loops & bounds**: Guard pointer dereferencing against
  infinite loops (cap at `16` hops) and verify every offset/length against the
  received packet length.
- **Truncated responses (`TC = 1`)**: Detect the truncation bit in header
  flags; optionally retry over TCP port `53` (2-byte big-endian length prefix)
  via `lib/tcp.bhai`, or return a clear error.
- **IPv6 nameservers**: Skip `nameserver` entries containing `:` while `jaal`
  / `udp` only support `AF_INET`.

---

### 8. TLS feasibility and integration options

#### Pure-Bhailang TLS 1.3: Infeasible for PR11
Implementing TLS 1.3 natively in Bhailang requires X25519 key exchange,
AES-GCM / ChaCha20-Poly1305 AEAD, SHA-256/384, HKDF, RSA/ECDSA signature
verification, ASN.1 DER X.509 certificate parsing, and CA trust-store
verification. This is thousands of lines of cryptographic code with severe
security risk if hand-rolled.

#### Recommended Option A: Static BearSSL (`libbearssl.a`) via `ld`
- **Why BearSSL**: `libbearssl.a` has **zero libc dependency** — it requires
  only `memcpy`, `memset`, `strlen` (already easy to provide or present in
  `runtime_emit.s`) plus socket read/write callbacks.
- **Compiler changes**: Add `.a` / `-l` pass-through flags in `src/main.s` so
  `bhaic` passes `libbearssl.a` to `ld`, and add thin `__bhai_tls_*` ABI shims
  in `src/runtime_emit.s` bridging Bhailang's `(rax=tag, rdx=payload)` calling
  convention to BearSSL's C ABI (`rdi, rsi, rdx, rcx`).
- **Stdlib**: Expose `lib/tls.bhai` wrapping `__bhai_tls_connect`,
  `__bhai_tls_send`, `__bhai_tls_recv`, `__bhai_tls_close`, and system CA
  loading.
- **Benefit**: Preserves Bhailang's single static x86-64 ELF binary property
  with no runtime external dependencies.

#### Fallback Option B: PR10 subprocess (`openssl s_client` / `stunnel`)
- **Design**: Use PR10's `lib/prakriya.bhai` (`pipe2` + `fork` + `execve`) to
  spawn `openssl s_client -quiet -connect host:port` or `stunnel` and
  communicate over stdin/stdout pipes.
- **Benefit**: Zero compiler or linker changes (`src/main.s` and
  `src/runtime_emit.s` untouched), at the cost of requiring `openssl` or
  `stunnel` installed on the host at runtime.

---

## PR12: C Library Porting vs. C Static Interoperability

### 9. Decision boundary: pure-Bhailang ports vs. C static FFI

As Bhailang's ecosystem grows, libraries fall into two distinct tiers:

1. **What to port in pure Bhailang** (small, zero-dependency algorithms):
   - **JSON parser/serializer** (`lib/json.bhai`) — recursive-descent parser
     over `shabd` + `ShabdJod` serializer (benefits from PR9 mutual recursion
     and `paath` utilities).
   - **Encoding, checksums & hashing** (`lib/krypto.bhai`) — Base64, hex,
     CRC32, and SHA-256 over byte buffers (`buf_new`).
   - **HTTP/1.1 parser & client/server helpers** (`lib/http.bhai`) — header/body
     framing on top of `lib/tcp.bhai`, `lib/dns.bhai`, and `lib/paath.bhai`.
   - **CLI flag & INI/config parser** — lightweight parsers over `argv` and
     `io.padho`.
   - **Rationale**: Pure-Bhailang modules require zero external build artifacts,
     compile cleanly with `bhaic` alone, integrate natively with `dhancha bhai`
     result structs, and stay 100% libc-free.

2. **C Static Interoperability (FFI)** for heavy, battle-tested C libraries
   (e.g., **BearSSL**, **miniz/zlib**, **SQLite3**, **regex/PCRE2**):
   - **Compiler ABI bridge (`bahar kaam bhai` / `extern`)**:
     - Declare external C symbols with explicit parameter and return types:
       e.g., `bahar kaam bhai br_ssl_client_init_full(...)` (exact keyword
       syntax finalized in PR12).
     - **SysV x86-64 ABI marshaling**: Marshal Bhailang arguments into
       `rdi, rsi, rdx, rcx, r8, r9` (and stack for `> 6` args), unwrapping
       tagged values (`TAG_INT` → raw `i64`/`i32`, `TAG_FLOAT` → `xmm0..xmm7`
       `f64`, `TAG_STR` → raw `const char*` pointer, `TAG_BUF` → raw data
       pointer) and validating tags before the `call`.
     - Wrap C return values (`rax` / `xmm0`) back into Bhailang's `(rax=tag,
       rdx=payload)` tagged representation.
   - **Linker pass-through in `bhaic` (`src/main.s`)**:
     - Forward `-L<dir>`, `-l<lib>`, and `.a`/`.o` object arguments directly to
       `ld` alongside `tmp_obj_path`.
   - **Minimal libc-free runtime shims (`src/runtime_emit.s`)**:
     - Provide optional static implementations of `memcpy`, `memset`, `memmove`,
       `strlen`, `strcmp`, and arena/heap-backed `malloc`/`free`/`realloc`
       wrappers (using existing `__bhai_mem_alloc`/`__bhai_mem_realloc`).
     - Freestanding C libraries (**BearSSL**, **miniz**, `stb_*`) link cleanly
       into a single static x86-64 ELF binary with **no glibc dependency**.
     - Full POSIX C libraries (**SQLite3**, **PCRE2**) that require `stdio`,
       `pthread`, or `dlopen` can link against static **musl `libc.a`** when
       explicitly passed via `-L`/`-l`, keeping static ELF output intact.

### Edge cases
- **Null-termination of `TAG_STR` and `TAG_BUF`**: Ensure `shabd` strings
  passed as `const char*` are null-terminated (Bhailang string literals and
  `buf_to_str` already null-terminate; verify any slice/view assumptions).
- **C callback lifetimes & `jagah bhai`**: C libraries must not retain pointers
  into Bhailang `jagah bhai` arenas after the region exits; pass `mem_alloc`
  buffers or static/global storage for long-lived C state.
- **Symbol collisions**: Gate minimal C shims (`memcpy`, `malloc`, etc.) behind
  weak symbols or a linker flag when linking musl `libc.a` so `ld` does not
  fail with duplicate symbol definitions.

---

## Files expected to change

### PR9
- `src/constants.s` — `SYS_GETPID`, `USER_FN_SIZE` `body_parsed` offset (`232`)
- `src/main.s` — `.bss` `tmp_asm_path` / `tmp_obj_path`, PID formatting
- `src/symtab.s` — `fn_add` `body_parsed` initialization
- `src/parser.s` — 2-pass function pre-registration, `parse_fn_sig`, brace
  skipping
- `src/modules.s` — 2-pass pre-registration in `module_parse_one` (and optional
  visited-set for module-to-module `mangao bhai`)
- `lib/naksha.bhai` — `shuru`, `agla`, `kunji_at`, `maan_at` on all 3 map types
- `lib/samuh.bhai` — `shuru`, `agla`, `tattva_at` on both set types
- `lib/paath.bhai` — `ShabdJod` and string utilities
- `tests/` — parallel `bhaic` test, mutual recursion tests, `naksha`/`samuh`
  cursor tests, `paath` utility tests

### PR10
- `src/constants.s` — `SYMBOL_SIZE` `112` → `128` (`global_id`)
- `src/symtab.s` — `global_symtab_buf` / global lookup fallback
- `src/parser.s` — `.bss` global allocation, RIP-relative load/store/addr
- `src/main.s` — emit `bss_buffer` before `all_fns_buf`
- `src/runtime_emit.s` — optional `proc_spawn` / `argv`/`envp` helper
- `src/modules.s` — register `"prakriya"`
- `lib/jaal.bhai` — `poll_many`, `epoll_create`, `epoll_ctl`, `epoll_wait`,
  `EpollGhatna`
- `lib/prakriya.bhai` — `pipe2`, `fork`, `waitpid`, `kill`, `dup2`, `execve`
- `tests/` — global variable & shadowing tests, `jagah bhai` global escape
  negative test, `epoll`/`poll` tests, `prakriya` pipe/spawn tests

### PR11
- `lib/dns.bhai` — pure-Bhailang UDP DNS resolver
- `src/modules.s` — register `"dns"` (and `"tls"` if Option A chosen)
- `src/main.s`, `src/runtime_emit.s`, `lib/tls.bhai` — if BearSSL Option A is
  implemented
- `tests/` — DNS literal, `/etc/hosts`, mock UDP DNS server (including `0xC0`
  compression & loop guard) tests; TLS smoke test

### PR12
- `lib/json.bhai`, `lib/krypto.bhai`, `lib/http.bhai` — pure-Bhailang stdlib
  ports
- `src/lexer.s`, `src/parser.s`, `src/symtab.s` — `bahar kaam bhai` (`extern`)
  declarations and SysV x86-64 ABI call/return marshaling
- `src/main.s` — `-L`, `-l`, `.a`/`.o` linker pass-through to `ld`
- `src/runtime_emit.s` — minimal freestanding C shims (`memcpy`, `memset`,
  `memmove`, `strlen`, `strcmp`, `malloc`/`free`/`realloc`)
- `tests/` — pure-Bhailang `json`/`krypto`/`http` tests + static C `.a` FFI
  smoke test

## Testing and acceptance

### Verification criteria per PR
- **PR9**:
  - `./test.sh` passes all existing tests plus new PR9 tests.
  - Two concurrent `bhaic` invocations in the same directory succeed without
    clobbering temp files.
  - Mutually recursive `kaam bhai` (`even`/`odd`) and forward-called module
    functions compile and run accurately.
  - `naksha` and `samuh` cursor iteration visits all inserted keys/elements
    exactly once and terminates at `-1`; empty/out-of-bounds slots return
    defaults.
  - `ShabdJod` builds large strings without quadratic slowdown; `ank_banao`
    handles `i64` min/max/overflow; `khojo`/`badlo` handle empty needles.
- **PR10**:
  - `./test.sh` passes all existing tests plus new PR10 tests.
  - Top-level variables are readable and writable from `kaam bhai`, shadowed
    by locals/params, and rejected by `jagah bhai` escape checks when assigned
    region-local strings.
  - `epoll_wait` with multiple pipes/sockets returns exact `EpollGhatna`
    events using 12-byte packed structs.
  - `prakriya` spawns a child process, writes to stdin pipe, reads stdout pipe,
    and reaps exit status via `waitpid`.
- **PR11**:
  - `./test.sh` passes all existing tests plus new PR11 tests.
  - `dns.suljhao` resolves IPv4 literals, `/etc/hosts` entries, and mock
    `lib/udp.bhai` DNS server responses with `0xC0` compression pointers, and
    rejects malformed/cyclic compression pointers cleanly.
  - Static binary verification (`file bhaic`, `ldd` reporting "not a dynamic
    executable") continues to pass for both `bhaic` and compiled programs.
- **PR12**:
  - `./test.sh` passes all existing tests plus pure-Bhailang `json`/`krypto`/
    `http` tests and C static `.a` FFI tests.
  - A Bhailang program calling a freestanding C `.a` library via `bahar kaam
    bhai` compiles to a static x86-64 ELF (`ldd` reports "not a dynamic
    executable").

## Risks and mitigations

| Risk | Mitigation |
|---|---|
| `dhancha bhai` / `niyam bhai` used in forward-declared function signatures | Document ordering requirement (types before functions); keep Pass 1 focused on `kaam bhai` signatures. |
| Mutating `naksha` / `samuh` during cursor iteration | Document cursor invalidation on `_rehash`; guard `kunji_at`/`maan_at`/`tattva_at` against out-of-bounds/empty slots. |
| Name collision between `naksha.IntNatija` and `paath.IntNatija` | Check symbol resolution when both modules are imported; name `paath`'s struct `AnkNatija` if module namespaces share struct names. |
| x86-64 `struct epoll_event` alignment bug (12B vs 16B) | Explicitly test multi-event `epoll_wait` batches (>1 event) to catch stride errors immediately. |
| DNS compression pointer infinite loop on untrusted input | Enforce a strict 16-hop limit and packet-length bounds check on every pointer jump. |
| BearSSL `memcpy`/`memset`/`strlen` symbol requirements | Provide minimal static implementations in `src/runtime_emit.s` if not already exported. |

## What is left to the builder

- Exact register allocation and helper factoring for `parse_fn_sig` and Pass 1
  brace-skipping in `src/parser.s` and `src/modules.s`.
- Whether `paath`'s integer-parse result struct is named `IntNatija` or
  `AnkNatija` based on cross-module struct namespace behaviour.
- Exact `proc_spawn` ABI in `src/runtime_emit.s` vs. pure-Bhailang `argv`
  buffer construction in `lib/prakriya.bhai`.
- Choice between BearSSL (Option A) and subprocess TLS (Option B) in PR11
  based on build-environment availability of `libbearssl.a`.

## Approval checklist

- [ ] PR9 temp files use `SYS_GETPID` in `.bss` and clean up on `-S` and error
      paths.
- [ ] PR9 2-pass function pre-registration uses `USER_FN_SIZE` offset `232`
      and works in both `parse_program` and `module_parse_one`.
- [ ] PR9 `naksha`/`samuh` cursor iteration is zero-allocation and safe on
      empty/OOB slots.
- [ ] PR9 `paath` adds `ShabdJod` (`mem_alloc`/`mem_realloc`) and string
      utilities with empty-needle and `i64` edge-case handling.
- [ ] PR10 globals use `.bss` (`__g_<id>`), `SYMBOL_SIZE = 128`, local
      shadowing, and preserve `jagah bhai` escape safety; closures remain out
      of scope.
- [ ] PR10 `clone(CLONE_VM)` threads remain out of scope; concurrency uses
      `poll`/`epoll` (12-byte packed `epoll_event`) and `lib/prakriya.bhai`.
- [ ] PR11 `lib/dns.bhai` implements IPv4 fast-path, `/etc/hosts`,
      `/etc/resolv.conf`, RFC 1035 UDP queries, and bounded `0xC0` compression.
- [ ] PR11 TLS documents BearSSL (`libbearssl.a`) as primary option and PR10
      subprocess as fallback.
- [ ] PR12 separates pure-Bhailang ports (`json`, `krypto`, `http`) from C
      static FFI (`bahar kaam bhai`, `ld` pass-through, freestanding shims /
      musl `libc.a`).
- [ ] Static x86-64 ELF output is preserved across all PRs.

---

## PR13 (`dhaga` — 1:1 OS Threads)

### Why Threads Are Currently Unsafe

1. **Global `.bss` arena pointers (`src/runtime_emit.s:27-28`)**: `__rt_cur_arena` and `__rt_default_arena` are process-wide `.quad` globals accessed via `[... + rip]` in `__rt_ensure_default_arena`, `__bhai_alloc`, `__bhai_arena_use`, `__bhai_arena_free`, and `__bhai_arena_alloc`.
2. **Non-atomic bump allocator (`src/runtime_emit.s:98-132`)**: `__rt_arena_bump` reads `[rbx + 8]` (offset) and writes `[rbx + 8] = rdx` with plain `mov`, and links new chunks at `[rbx + 24]` without synchronization. Concurrent allocations corrupt offsets, hand out overlapping pointers, and leak/corrupt chunk chains.
3. **`jagah bhai` region hijacking (`src/parser.s:3201-3257`, `3554-3599`)**: `jagah bhai` calls `__bhai_arena_use` to overwrite global `__rt_cur_arena` with Thread A's private region. Thread B's allocations (and `wapas bhai` `__bhai_promote`) land in Thread A's region; when Thread A exits `jagah bhai` (`__bhai_arena_free` -> `SYS_MUNMAP=11`), Thread B's live objects are unmapped (UAF/SIGSEGV). `__bhai_arena_free` also resets `__rt_cur_arena` to `__rt_default_arena`, clobbering other threads.
4. **Shared-arena `mem_alloc` / `mem_realloc` (`src/runtime_emit.s:2013-2065`)**: Both call `__bhai_alloc`, tying dynamic data structures (`soochi`, `naksha`, etc.) to whichever thread's `__rt_cur_arena` was active.
5. **Process vs. thread exit (`src/runtime_emit.s:40, 57, 1912`)**: `_start`, `__bhai_die`, and `__bhai_exit` all use `SYS_EXIT` (60), which exits only the calling thread rather than the thread group (`SYS_EXIT_GROUP=231`).

### Per-Thread TLS (`arch_prctl` + `clone`)

TCB Layout (4096B `mmap` page per spawned thread; static `.bss` 64B-aligned `__rt_main_tcb` for main):

- `fs:[0]` (`+0`): `cur_arena` (`.quad`)
- `fs:[8]` (`+8`): `default_arena` (`.quad`)
- `fs:[16]` (`+16`): `tid` (`.long` + pad — kernel `CLONE_PARENT_SETTID` / `CLONE_CHILD_CLEARTID` operates on 32-bit `int` for `SYS_FUTEX`)
- `fs:[24]` (`+24`): `stack_base` (`.quad`), `fs:[32]`: `stack_size` (`.quad`)
- `fs:[40]` (`+40`): `detached` (`.quad`, 0 = joinable, 1 = detached)
- `fs:[48]` (`+48`): `fn_ptr` (`.quad`), `fs:[56]`: `arg_tag`, `fs:[64]`: `arg_val`
- `fs:[72]` (`+72`): `ret_tag` (`.quad`), `fs:[80]`: `ret_val` (`.quad`)

Main Thread & Runtime TLS Migration:

- In `_start`, before `call main`: invoke `SYS_ARCH_PRCTL` (`rax=158`, `rdi=ARCH_SET_FS=0x1002`, `rsi=__rt_main_tcb`).
- Replace every `qword ptr [__rt_cur_arena + rip]` with `qword ptr fs:[0]` and `qword ptr [__rt_default_arena + rip]` with `qword ptr fs:[8]` across `__rt_ensure_default_arena`, `__bhai_alloc`, `__bhai_arena_use`, `__bhai_arena_free`, `__bhai_arena_alloc`.

Thread Spawn & Join (`SYS_CLONE=56`, `SYS_FUTEX=202`):

- **Spawn (`__bhai_thread_spawn(fn_ptr, arg_tag, arg_val) -> tcb_ptr`)**:
  1. Reap any previously exited detached TCBs/stacks.
  2. `mmap` a 4096B TCB (`PROT_READ|PROT_WRITE`, `MAP_PRIVATE|MAP_ANONYMOUS`) and a 2 MiB stack (`2097152` + 4096B `PROT_NONE` guard page at `stack_base` via `SYS_MPROTECT=10`).
  3. Populate `tcb.fn_ptr`, `tcb.arg_tag/val`, `tcb.stack_base/size`, and set `child_rsp = stack_base + stack_size` (16B-aligned).
  4. `SYS_CLONE` (`rax=56`): `rdi = CLONE_VM | CLONE_FS | CLONE_FILES | CLONE_SIGHAND | CLONE_THREAD | CLONE_SETTLS | CLONE_PARENT_SETTID | CLONE_CHILD_CLEARTID` (`0x01190F00`), `rsi = child_rsp`, `rdx = &tcb.tid`, `r10 = &tcb.tid`, `r8 = tcb_ptr`.
  5. **Child (`rax == 0`)**: `fs` is already `tcb_ptr` (`fs:[0]=0`, `fs:[8]=0`). Call `tcb.fn_ptr` with `(arg_tag, arg_val)`, store `(rax, rdx)` into `tcb.ret_tag/val`, free `fs:[8]` (`__bhai_arena_free` if non-null), and if `tcb.detached == 1` push `tcb` onto a lock-protected `__rt_reap_list`, then `SYS_EXIT` (`rax=60`, `rdi=0`). Kernel atomically clears `tcb.tid = 0` and issues `FUTEX_WAKE` on `&tcb.tid`.
- **Join (`__bhai_thread_join(tcb_ptr) -> (ret_tag, ret_val)`)**:
  - Loop: `mov eax, dword ptr [tcb + 16]; test eax, eax; jz .done; syscall(SYS_FUTEX=202, &tcb.tid, FUTEX_WAIT=0, eax, NULL)` (ignore `-EAGAIN` / `-EINTR`).
  - Once `tid == 0`, child has exited its stack: read `tcb.ret_tag/val`, `SYS_MUNMAP` `stack_base` (`stack_size`), `SYS_MUNMAP` `tcb` (4096), return `(ret_tag, ret_val)`.

### Heap / Allocator Safety & Cross-Thread Sharing

1. **Thread-local arenas (zero-lock fast path)**: `fs:[0]` and `fs:[8]` give every thread an isolated `default_arena` and `jagah bhai` stack. `__rt_arena_bump` stays lock-free.
2. **Thread-safe shared heap (`__bhai_shared_alloc` / `__bhai_shared_realloc` / `__bhai_shared_free`)**:
   - Decouple `mem_alloc` / `mem_realloc` (and add `mem_free(ptr)`) from `__bhai_alloc` so heap-backed structs (`soochi`, `naksha`, `Dhaga`, `Tala`, `Sandesh`) outlive thread arenas and can be mutated concurrently.
   - Implement a 32-bit futex mutex (`__rt_heap_lock`) protecting a simple size-classed freelist + `mmap` backend (16B header `[chunk_size, next_free]` per allocation; allocations >= 64KB `mmap`/`munmap` directly).
3. **Cross-thread data passing**:
   - Value structs (<= 256B of scalars) copy by value safely.
   - `shabd` (`TAG_STR`) and `buf` (`TAG_BUF`) live in a thread's private arena and **must not** be shared raw across threads (dangling pointer if sender exits or leaves `jagah bhai`).
   - **Channels (`Sandesh`)**: `IntSandesh` passes `i64` directly; `ShabdSandesh` deep-copies `shabd` bytes into `__bhai_shared_alloc` on `bhejo(s)` and promotes/copies into the receiver's `fs:[0]` arena on `lo()`, freeing the shared slot.
   - **Shared-memory sync**: `AtomicI64` (`lock xadd`, `lock cmpxchg`, `mfence` on an 8B shared-heap slot) and `Tala` (Mutex: 32-bit futex state `0=unlocked, 1=locked, 2=contended` with `lock cmpxchg` fast path + `SYS_FUTEX` `WAIT/WAKE` slow path).

### Proposed Bhailang API & Edge Cases

- **Builtin `dhaga_spawn(fn, arg)`** in `src/parser.s`: resolves `fn` via `fn_find`, validates `param_count == 1`, emits `lea rax, [__bhai_fn_<name> + rip]`, and calls `__bhai_thread_spawn`.
- **Runtime builtins** in `src/runtime_emit.s` & `src/parser.s`: `__bhai_thread_spawn`, `__bhai_thread_join`, `__bhai_thread_detach`, `__bhai_thread_self_tid`, `__bhai_futex_wait`, `__bhai_futex_wake`, `__bhai_atomic_*` (`load`, `store`, `add`, `cas`), and shared-heap `mem_free`.
- **Module registry** (`src/constants.s`, `src/modules.s`): bump `MAX_MODULES` from `12` to `13`, add `MODULE_ID_DHAGA = 13` (`lib/dhaga.bhai`).
- **`lib/dhaga.bhai` API**:
  - `Dhaga { handle: i64; }`: `dhaga_banao` / `join() -> i64`, `detach()`, `tid() -> i64`
  - `Tala { ptr: i64; }`: `tala_banao() -> Tala`, `lock()`, `unlock()`, `try_lock() -> sach`, `band()`
  - `AtomicI64 { ptr: i64; }`: `atomic_banao(v: i64) -> AtomicI64`, `load() -> i64`, `store(v: i64)`, `add(d: i64) -> i64`, `cas(exp: i64, des: i64) -> sach`, `band()`
  - `IntSandesh` / `ShabdSandesh`: bounded MPMC ring buffer in shared heap (`Tala` + `not_empty`/`not_full` futexes): `sandesh_banao(cap: i64)`, `bhejo(v)`, `lo()`, `try_bhejo(v) -> sach`, `try_lo() -> *Natija`, `band()`
- **Edge cases**:
  - `_start` return, `__bhai_exit`, and `__bhai_die` MUST use `SYS_EXIT_GROUP` (231); worker thread trampoline MUST use `SYS_EXIT` (60).
  - Detached threads push their TCB onto `__rt_reap_list` (protected by `__rt_reap_lock`) before `SYS_EXIT`, and `__bhai_thread_spawn` / `__bhai_thread_reap` `munmap`s entries whose `tid == 0`.
  - Always loop `SYS_FUTEX` `futex_wait` on the condition (`tid != 0` or `lock != 0`) and ignore `-EAGAIN` (`-11`) / `-EINTR` (`-4`).
  - Document that `fork()` (`lib/prakriya.bhai`) in a multithreaded process only duplicates the calling thread; child should `execve` immediately without acquiring `__rt_heap_lock`.

### Phased Implementation Breakdown

1. **Phase 1 (TLS & Arena Isolation)**: Add `__rt_main_tcb` + `arch_prctl(ARCH_SET_FS)` in `_start`; convert all `__rt_cur_arena`/`__rt_default_arena` accesses in `src/runtime_emit.s` to `fs:[0]`/`fs:[8]`; switch `_start`/`__bhai_exit`/`__bhai_die` to `SYS_EXIT_GROUP (231)`.
2. **Phase 2 (Shared Thread-Safe Heap + Atomics/Futex)**: Implement `__rt_heap_lock` + freelist/`mmap` in `__bhai_mem_alloc`/`__bhai_mem_realloc`/`__bhai_mem_free`, plus `__bhai_atomic_*` and `__bhai_futex_wait`/`wake`.
3. **Phase 3 (Thread Spawn/Join + `dhaga_spawn` Builtin)**: Implement `SYS_CLONE` + `CLONE_CHILD_CLEARTID` trampoline, `join`, `detach` + reaper in `src/runtime_emit.s`, and `dhaga_spawn` in `src/parser.s`.
4. **Phase 4 (`lib/dhaga.bhai` + Tests)**: Bump `MAX_MODULES=13`, implement `Dhaga`, `Tala`, `AtomicI64`, `IntSandesh`, `ShabdSandesh`, and add concurrency stress tests.

---

## PR14 (`chala` — M:N Goroutines + Netpoller)

### 1:1 OS Threads vs. M:N Stackful Goroutines

| Dimension | 1:1 OS Threads (`dhaga`) | M:N Goroutines (`chala` + `epoll` netpoller) |
|---|---|---|
| **Backing mechanism** | Linux `SYS_CLONE` (56) + `CLONE_THREAD` + `%fs:` TLS + `SYS_FUTEX` (202) | User-space `G` structs + `M` OS worker threads (`dhaga`) + `epoll` (`291/233/232`) |
| **Stack size & scaling** | ~2 MiB virtual (4 KiB RSS demand-paged) -> ~1K–4K threads | 64–256 KiB `mmap` + 4 KiB `PROT_NONE` guard page -> 50K–100K+ tasks |
| **Context switch** | ~1–2 us kernel trap; preemptive | ~10–20 ns user-space switch (`rbx, rbp, r12-r15, rsp` + arena ptrs); cooperative yield |
| **Blocking I/O** | Kernel suspends only that thread; works with all syscalls | `O_NONBLOCK` sockets park `G` on `epoll` (`EAGAIN` -> yield) without blocking worker `M` |
| **Complexity** | Low (no scheduler, no netpoller, no timer wheel) | High (runqueues, `epoll` poller, timer heap, blocking-syscall handoff) |

### Bhailang-Specific Challenges for M:N Goroutines

1. **`jagah bhai` & Arena Isolation Across Yields**:
   - Store `cur_arena` and `default_arena` inside the `G` struct (`g.cur_arena`, `g.default_arena`), and save/restore `fs:[0]` and `fs:[8]` inside the ~15-instruction `__rt_g_switch(old_g, new_g)` assembly trampoline so `jagah bhai` region stacks remain isolated per-goroutine across yields with zero runtime overhead on `__bhai_alloc`.
2. **Lack of Closures / Function Pointers**:
   - Options: (a) Compiler builtin `chala fn_name(arg)` (same `fn_find` -> `lea rax, [__bhai_fn_<name> + rip]` mechanism as `dhaga_spawn`), or (b) protocol-based `niyam bhai Kaam { kaam bhai chalao(): i64; }` so callers pass a state struct without needing closures.
3. **Fixed vs. Growable Stacks (`TAG_REF` Safety)**:
   - Bhailang has no compiler stack-probe prologue, and `khud` / struct returns pass interior stack pointers (`TAG_REF`). Relocating/copying a stack would invalidate `TAG_REF` pointers.
   - Use **fixed virtual `mmap` stacks** (e.g., 128 KiB + 4 KiB `PROT_NONE` guard page). Linux commits physical 4 KiB pages lazily on page fault, giving near-zero RSS for idle goroutines while preserving `TAG_REF` pointer stability.
4. **Blocking Syscall Starvation**:
   - Provide `chala_soja(ms)` backed by the `epoll_wait` timeout / min-heap timer wheel instead of `nanosleep`, and optionally offload blocking file/DNS ops to a small helper thread pool.

### Context Switch & Netpoller Mechanics (x86-64)

- **User-space switch (`__rt_g_switch(rdi: *G old, rsi: *G new)`)**:
  - Push `rbx, rbp, r12, r13, r14, r15`; save `fs:[0]` & `fs:[8]` into `[rdi + G_CUR_ARENA]` / `[rdi + G_DEF_ARENA]`; store `rsp` to `[rdi + G_RSP]`.
  - Load `rsp` from `[rsi + G_RSP]`; restore `fs:[0]` & `fs:[8]` from `[rsi + ...]`; pop `r15..rbx`; `ret` (jumps into `new`'s saved `rip` or initial trampoline).
- **Netpoller (`lib/tcp.bhai` / `lib/udp.bhai` integration)**:
  - Set `O_NONBLOCK` (`fcntl` 72) on sockets when running under the M:N scheduler; on `-EAGAIN` (`-11`), register `(fd, EPOLLIN/EPOLLOUT | EPOLLET | EPOLLONESHOT, g_ptr)` via `SYS_EPOLL_CTL` (233) and call `g_park()`. An epoll loop (`SYS_EPOLL_WAIT` 232) wakes and re-enqueues `g_ptr` when the fd is ready.

### Two-Stage Concurrency Roadmap

- **PR13 (`dhaga` — 1:1 OS Threads)**: Ship TLS (`arch_prctl` + `clone`), thread-safe shared heap (`__rt_heap_lock`), `Tala` (`Mutex`), `AtomicI64`, `IntSandesh`/`ShabdSandesh`, and `dhaga_spawn` first. Every piece of this infrastructure (worker threads `M`, `%fs:` TLS, shared heap, futexes, and channels) is the exact foundation required for M:N scheduling.
- **PR14 (`chala` — M:N Goroutines + Netpoller)**: Layer `G` stacks, `__rt_g_switch`, per-`M` work-stealing runqueues, and the `epoll` netpoller on top of `dhaga` worker threads for high-concurrency network servers.
