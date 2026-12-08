# Examples cookbook

Every program in this page is part of the `examples/` directory and is
compiled by the test suite (except the TCP server, which is run manually). Use
them as small, complete starting points.

Run one example:

```bash
bhaic examples/01_hello.bhai -o hello
./hello
```

Run all examples sequentially:

```bash
for f in examples/*.bhai; do
    name=$(basename "$f" .bhai)
    bhaic "$f" -o "/tmp/$name" && "/tmp/$name"
done
```

Do not compile examples in parallel in the same directory: `bhaic` uses fixed
temporary file names. Sequential loops are fine.

## 01 — Hello, Bhailang

**Teaches:** program structure, printing, comments, escape sequences.

```bhai
// Hello World in Bhailang
hi bhai
    /* Multi-line
       comment test */
    bol bhai "Hello, Bhailang!";
    bol bhai 42, sahi, galat, nalla;
    bol bhai "Line1\nLine2\tTabbed";
bye bhai
```

Output:

```text
Hello, Bhailang!
42 sahi galat nalla
Line1
Line2	Tabbed
```

## 02 — Variables and math

**Teaches:** declarations, arithmetic, booleans, uninitialised values, compound
assignment, string concatenation.

```bhai
hi bhai
    bhai ye hai a = 10;
    bhai ye hai b = 3;
    bhai ye hai c;

    bol bhai "a + b =", a + b;
    bol bhai "a - b =", a - b;
    bol bhai "a * b =", a * b;
    bol bhai "a / b =", a / b;
    bol bhai "a % b =", a % b;
    bol bhai "neg:", -a, "not_sahi:", !sahi, "not_nalla:", !nalla;
    bol bhai "uninit:", c;

    a += 5;
    a *= 2;
    a -= 4;
    a /= 2;
    a %= 7;
    bol bhai "compound a =", a;

    bhai ye hai msg = "Result is: " + 123 + " (" + sahi + ")";
    bol bhai msg;
bye bhai
```

Output:

```text
a + b = 13
a - b = 7
a * b = 30
a / b = 3
a % b = 1
neg: -10 not_sahi: galat not_nalla: sahi
uninit: nalla
compound a = 6
Result is: 123 (sahi)
```

## 03 — Control flow

**Teaches:** `agar` / `nahi to` / `warna`, string comparison, block scope,
short-circuit evaluation.

```bhai
hi bhai
    bhai ye hai x = 15;

    agar bhai (x < 10) {
        bol bhai "small";
    } nahi to bhai (x == 15 && sahi) {
        bol bhai "exact fifteen";
    } warna bhai {
        bol bhai "other";
    }

    agar bhai ("hello" == "hello" && "a" != "b") {
        bol bhai "strings match";
    }

    // Lexical scoping test
    {
        bhai ye hai x = 99;
        bol bhai "inner x =", x;
    }
    bol bhai "outer x =", x;

    // Short-circuit test: 1/0 would crash if evaluated
    agar bhai (sahi || (1 / 0 == 0)) {
        bol bhai "short-circuit || ok";
    }
    agar bhai (galat && (1 / 0 == 0)) {
        bol bhai "unreachable";
    } warna bhai {
        bol bhai "short-circuit && ok";
    }
bye bhai
```

Output:

```text
exact fifteen
strings match
inner x = 99
outer x = 15
short-circuit || ok
short-circuit && ok
```

## 04 — Loops

**Teaches:** `jab tak`, `agla dekh`, `bas kar`, Fibonacci-style state updates.

```bhai
hi bhai
    // While loop with continue and break
    bhai ye hai i = 0;
    jab tak bhai (i < 10) {
        i += 1;
        agar bhai (i % 2 == 0) {
            agla dekh bhai;
        }
        agar bhai (i > 7) {
            bas kar bhai;
        }
        bol bhai i;
    }

    // First 8 Fibonacci numbers
    bhai ye hai a = 0;
    bhai ye hai b = 1;
    bhai ye hai count = 0;
    jab tak bhai (count < 8) {
        bol bhai "fib:", a;
        bhai ye hai next = a + b;
        a = b;
        b = next;
        count += 1;
    }
bye bhai
```

Output:

```text
1
3
5
7
fib: 0
fib: 1
fib: 1
fib: 2
fib: 3
fib: 5
fib: 8
fib: 13
```

## 05 — Sized integers and bitwise operators

**Teaches:** wraparound, sign extension, hex literals, casts, bitwise math.

```bhai
hi bhai
    // Sized integers with wraparound & sign-extension
    bhai ye hai a: i8 = 127;
    bol bhai "i8 max:", a;
    a += 1;
    bol bhai "i8 wrap:", a;

    bhai ye hai b: i16 = 32767;
    b += 1;
    bol bhai "i16 wrap:", b;

    bhai ye hai c: i32 = 2147483647;
    c += 1;
    bol bhai "i32 wrap:", c;

    bhai ye hai d: i64 = 0x100000000;
    bol bhai "i64 hex:", d;

    // Inline casts
    bol bhai "cast i8(255):", i8(255), "cast i16(65535):", i16(65535);

    // Bitwise operators
    bhai ye hai x = 0x55;
    bhai ye hai y = 0x0f;
    bol bhai "and:", x & y, "or:", x | y, "xor:", x ^ y;
    bol bhai "shl:", 1 << 8, "shr:", 256 >> 4, "not0:", ~0;
bye bhai
```

Output:

```text
i8 max: 127
i8 wrap: -128
i16 wrap: -32768
i32 wrap: -2147483648
i64 hex: 4294967296
cast i8(255): -1 cast i16(65535): -1
and: 5 or: 95 xor: 90
shl: 256 shr: 16 not0: -1
```

## 06 — Functions

**Teaches:** `kaam bhai`, `wapas bhai`, recursion, void functions.

```bhai
hi bhai
    kaam bhai add(x, y) {
        wapas bhai x + y;
    }

    kaam bhai fact(n) {
        agar bhai (n <= 1) {
            wapas bhai 1;
        }
        wapas bhai n * fact(n - 1);
    }

    kaam bhai greet(name, times) {
        bhai ye hai i = 0;
        jab tak bhai (i < times) {
            bol bhai "Namaste", name;
            i += 1;
        }
        wapas bhai;
    }

    bol bhai "add(10, 20):", add(10, 20);
    bol bhai "fact(6):", fact(6);
    bhai ye hai r = greet("Bhai", 2);
    bol bhai "void ret:", r;
bye bhai
```

Output:

```text
add(10, 20): 30
fact(6): 720
Namaste Bhai
Namaste Bhai
void ret: nalla
```

## 07 — Buffers, files, CLI, and syscalls

**Teaches:** byte buffers, indexing, file write/read, unlink, `argc`, raw
`syscall`.

```bhai
hi bhai
    // Byte buffers and string indexing
    bhai ye hai b = buf_new(0);
    buf_push(b, 65);
    buf_push(b, 66);
    buf_push(b, 67);
    b[1] = 90; // 'Z'
    bhai ye hai s = buf_to_str(b);
    bol bhai "buf str:", s, "len:", len(s), "s[1]:", s[1];

    // File write & read
    bhai ye hai path = "/tmp/bhailang_io_test.txt";
    bhai ye hai written = file_write_all(path, "Hello from Bhailang I/O!");
    bhai ye hai content = file_read_all(path);
    bol bhai "written:", written, "content:", content;

    // Unlink via raw syscall(87, path)
    syscall(87, path);

    // CLI args & raw getpid syscall(39)
    bol bhai "argc >= 1:", argc() >= 1, "pid > 0:", syscall(39) > 0;
bye bhai
```

Output:

```text
buf str: AZC len: 3 s[1]: 90
written: 24 content: Hello from Bhailang I/O!
argc >= 1: sahi pid > 0: sahi
```

## 08 — Sockets

**Teaches:** a socketpair, sending and receiving bytes, reading descriptors out
of a buffer with raw syscalls.

```bhai
hi bhai
    // Socket I/O test using AF_UNIX socketpair (syscall 53) + net_send / net_recv
    bhai ye hai sv = buf_new(8);
    bhai ye hai res = syscall(53, 1, 1, 0, sv); // AF_UNIX=1, SOCK_STREAM=1
    agar bhai (res < 0) {
        bol bhai "socketpair failed:", res;
        exit_bhai(1);
    }

    bhai ye hai fd0 = sv[0] | (sv[1] << 8) | (sv[2] << 16) | (sv[3] << 24);
    bhai ye hai fd1 = sv[4] | (sv[5] << 8) | (sv[6] << 16) | (sv[7] << 24);

    bhai ye hai msg = "Ping from Bhailang client!";
    net_send(fd0, msg, len(msg));

    bhai ye hai rbuf = buf_new(64);
    bhai ye hai n = net_recv(fd1, rbuf, 64);

    bhai ye hai out = buf_new(0);
    bhai ye hai i = 0;
    jab tak bhai (i < n) {
        buf_push(out, rbuf[i]);
        i += 1;
    }
    bol bhai "received:", buf_to_str(out);

    file_close(fd0);
    file_close(fd1);
bye bhai
```

Output:

```text
received: Ping from Bhailang client!
```

## 09 — TCP server and client

**Teaches:** `net_socket`, `net_bind`, `net_listen`, `fork`, `net_accept`,
`net_connect`, and a full loopback round trip in one program.

```bhai
hi bhai
    // Loopback TCP server + forked client in pure Bhailang
    bhai ye hai srv = net_socket(2, 1, 0); // AF_INET=2, SOCK_STREAM=1
    bhai ye hai port = 19876;
    bhai ye hai bres = net_bind(srv, "127.0.0.1", port);
    bhai ye hai lres = net_listen(srv, 4);

    agar bhai (bres < 0 || lres < 0) {
        bol bhai "bind/listen failed";
        exit_bhai(1);
    }

    bhai ye hai pid = syscall(57); // fork
    agar bhai (pid == 0) {
        file_close(srv);
        bhai ye hai cli = net_socket(2, 1, 0);
        net_connect(cli, "127.0.0.1", port);
        bhai ye hai msg = "Ping from Bhailang TCP client!";
        net_send(cli, msg, len(msg));
        file_close(cli);
        exit_bhai(0);
    }

    bhai ye hai client_fd = net_accept(srv);
    bhai ye hai rbuf = buf_new(64);
    bhai ye hai n = net_recv(client_fd, rbuf, 64);

    bhai ye hai out = buf_new(0);
    bhai ye hai i = 0;
    jab tak bhai (i < n) {
        buf_push(out, rbuf[i]);
        i += 1;
    }
    bol bhai "received:", buf_to_str(out);

    file_close(client_fd);
    file_close(srv);
    syscall(61, pid, 0, 0, 0);
bye bhai
```

Output:

```text
received: Ping from Bhailang TCP client!
```

> The example binds `127.0.0.1:19876`. If that port is already in use, change
> the `port` variable or stop the other process.

## 10 — Arenas

**Teaches:** creating an arena, switching the current arena, direct allocation,
resetting, reusing, and freeing.

```bhai
hi bhai
    // Create a 4 KB region arena
    bhai ye hai a = arena_new(4096);
    bol bhai "initial used:", arena_used(a);

    // Switch active arena so strings & buffers allocate inside 'a'
    bhai ye hai prev = arena_use(a);
    bhai ye hai s = "hello " + "arena!";
    bhai ye hai b = buf_new(32);
    b[0] = 79;
    b[1] = 75;
    bol bhai s, "used > 0:", arena_used(a) > 0;

    // Restore previous arena and allocate directly in 'a'
    arena_use(prev);
    bhai ye hai b2 = arena_alloc(a, 5000); // forces chained mmap chunk
    b2[0] = 65;
    bol bhai "chained used >= 5000:", arena_used(a) >= 5000;

    // Reset arena in O(1) and reuse
    arena_reset(a);
    bol bhai "after reset:", arena_used(a);

    bhai ye hai b3 = arena_alloc(a, 64);
    b3[0] = 88;
    bol bhai "reused used > 0:", arena_used(a) > 0;

    // Unmap arena back to OS
    arena_free(a);
    bol bhai "arena freed ok";
bye bhai
```

Output:

```text
initial used: 0
hello arena! used > 0: sahi
chained used >= 5000: sahi
after reset: 0
reused used > 0: sahi
arena freed ok
```

## 11 — Hinglish syntax

**Teaches:** every Hinglish alias working together: sized integers, arenas,
buffers, file I/O, and syscalls.

```bhai
hi bhai
    // Hinglish sized integers: ank8, ank16, ank32, ank64, ank
    bhai ye hai chhota: ank8 = 127;
    chhota += 1;
    bhai ye hai madhyam: ank16 = 32767;
    madhyam += 1;
    bhai ye hai bada: ank32 = 2147483647;
    bada += 1;
    bhai ye hai lamba: ank64 = 0x100000000;
    bhai ye hai sidha: ank = ank8(255);
    bol bhai "ank:", chhota, madhyam, bada, lamba, sidha;

    // Hinglish arena + buffer + file I/O + syscall
    bhai ye hai j = jagah_banao(4096);
    bhai ye hai purani = jagah_chun(j);

    bhai ye hai d = dabba_banao(0);
    dabba_daalo(d, 66); // 'B'
    dabba_daalo(d, 72); // 'H'
    dabba_daalo(d, 65); // 'A'
    dabba_daalo(d, 73); // 'I'
    bhai ye hai sh = dabba_se_shabd(d);
    bol bhai "dabba:", sh, "lambai:", lambai(sh), "used > 0:", jagah_kitni(j) > 0;

    bhai ye hai path = "/tmp/bhai_hinglish_test.txt";
    pura_likho(path, sh);
    bol bhai "panna:", pura_padho(path);
    hukum(87, path); // unlink

    jagah_chun(purani);
    jagah_saaf(j);
    bol bhai "saaf:", jagah_kitni(j);
    jagah_chhodo(j);
bye bhai
```

Output:

```text
ank: -128 -32768 -2147483648 4294967296 -1
dabba: BHAI lambai: 4 used > 0: sahi
panna: BHAI
saaf: 0
```

## 12 — Scoped regions

**Teaches:** `jagah bhai` in functions, promotion on return, and cleanup on
`continue` / `break`.

```bhai
hi bhai
    // Function with scoped jagah bhai + auto-promotion on wapas bhai
    kaam bhai make_greeting(name) {
        jagah bhai {
            bhai ye hai tmp = "Namaste, " + name + "!";
            wapas bhai tmp;
        }
    }

    // Function returning a dabba from jagah bhai
    kaam bhai make_buf() {
        jagah bhai {
            bhai ye hai b = dabba_banao(0);
            dabba_daalo(b, 79);
            dabba_daalo(b, 75);
            wapas bhai b;
        }
    }

    bhai ye hai g = make_greeting("Bhai");
    bol bhai g;

    bhai ye hai res = make_buf();
    bol bhai "buf:", dabba_se_shabd(res);

    // Loop with jagah bhai + continue/break
    bhai ye hai i = 0;
    jab tak bhai (i < 5) {
        i += 1;
        jagah bhai {
            bhai ye hai s = "iter " + i;
            agar bhai (i == 2) {
                agla dekh bhai;
            }
            agar bhai (i == 4) {
                bas kar bhai;
            }
            bol bhai s;
        }
    }
bye bhai
```

Output:

```text
Namaste, Bhai!
buf: OK
iter 1
iter 3
```

## 13 — Floating point

**Teaches:** `f64` literals, mixed integer/float arithmetic, comparisons,
casts, special values, and typed declarations.

```bhai
hi bhai
    bol bhai "basic:", 1.5, 0.25, 1e3, 1.5e-2;
    bol bhai "math:", 1.5 + 2, 3.0 * 2, 1.0 / 3.0;
    bol bhai "promote:", 1.5 + sahi, f64(7);
    bol bhai "compare:", 1.5 < 2, 2.0 >= 2, 1.5 == 1.5, 1.5 != "x";
    bol bhai "cast:", i32(3.9), i32(-3.9), i64(1e3);
    bol bhai "special:", 1.0 / 0.0, -1.0 / 0.0, 0.0 / 0.0;

    bhai ye hai x: f64 = 1.25;
    bol bhai "typed:", x;
    x = x * 2;
    bol bhai "doubled:", x;
    bol bhai "truthy:", !0.0, !1.5;
bye bhai
```

Output:

```text
basic: 1.5 0.25 1000 0.015
math: 3.5 6 0.333333
promote: 2.5 7
compare: sahi sahi sahi sahi
cast: 3 -3 1000
special: inf -inf nan
typed: 1.25
doubled: 2.5
truthy: sahi galat
```

Float division by zero follows IEEE-754 and does not raise. Integer division by
zero still does. Use an explicit integer cast before passing a float to a
built-in that expects a size, index, or byte.

## 14 — Structs

**Teaches:** value structs, nested structs, struct literals, field access,
methods with `khud`, struct parameters and returns, and copy semantics.

```bhai
hi bhai
    // Value structs: inline, copied on assignment, no heap for the struct itself.
    dhancha bhai Point {
        x: i32;
        y: i32;
    }

    dhancha bhai Line {
        start: Point;
        end: Point;
        label: shabd;
    }

    // Methods get the receiver as `khud`.
    kaam bhai Point.sum(): i32 {
        wapas bhai khud.x + khud.y;
    }

    kaam bhai Point.shift(dx: i32, dy: i32) {
        khud.x = khud.x + dx;
        khud.y = khud.y + dy;
    }

    kaam bhai add_points(a: Point, b: Point): Point {
        wapas bhai Point(x: a.x + b.x, y: a.y + b.y);
    }

    bhai ye hai p: Point = Point(x: 1, y: 2);
    bhai ye hai q: Point = Point(x: 10, y: 20);
    bol bhai "literal:", p.x, p.y, "sum:", p.sum();

    p.x = 5;
    bol bhai "field write:", p.x, p.sum();

    p.shift(3, 4);
    bol bhai "after shift:", p.x, p.y, p.sum();

    bhai ye hai r: Point = add_points(p, q);
    bol bhai "add_points:", r.x, r.y, r.sum();

    // Assignment copies the value; later changes to p do not touch r.
    bhai ye hai copy: Point = p;
    p.x = 99;
    bol bhai "copy vs source:", copy.x, p.x;

    bhai ye hai l: Line = Line(start: p, end: q, label: "edge");
    l.start.y = 7;
    bol bhai "nested:", l.start.x, l.start.y, l.end.y, l.label;
bye bhai
```

Output:

```text
literal: 1 2 sum: 3
field write: 5 7
after shift: 8 6 14
add_points: 18 26 44
copy vs source: 8 99
nested: 99 7 20 edge
```

Structs are copied, not shared: `copy` keeps its own `x` after `p.x` changes.
A direct method call may mutate its receiver through `khud`, but passing a
struct to a function still passes a copy. Keep hot structs small to avoid
copying more than necessary.

## 15 — Protocols

**Teaches:** explicit protocol contracts, boxing a struct into a protocol value,
protocol-typed parameters and returns, dynamic dispatch, and independent copies.

```bhai
hi bhai
    // Protocols are explicit contracts. A protocol value is an inline
    // [dispatch-table][payload] box, so boxing, passing and assigning never
    // allocate the value on the heap and never alias the source struct.
    niyam bhai Shape {
        kaam bhai area(): f64;
        kaam bhai scaled(f: f64): f64;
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
        wapas bhai 3.14 * khud.r * khud.r;
    }

    kaam bhai Circle.scaled(f: f64): f64 {
        wapas bhai 3.14 * khud.r * khud.r * f;
    }

    kaam bhai Circle.name(): shabd {
        wapas bhai "circle";
    }

    kaam bhai Rect.area(): f64 {
        wapas bhai khud.w * khud.h;
    }

    kaam bhai Rect.scaled(f: f64): f64 {
        wapas bhai khud.w * khud.h * f;
    }

    kaam bhai Rect.name(): shabd {
        wapas bhai "rect";
    }

    // A protocol-typed parameter accepts any implementor. A struct argument is
    // boxed into a temporary protocol slot; a protocol argument is copied.
    kaam bhai describe(s: Shape) {
        bol bhai s.name(), s.area();
    }

    // Returning a struct where a protocol is expected boxes it into the
    // caller-provided return slot.
    kaam bhai make_circle(r: f64): Shape {
        wapas bhai Circle(r: r);
    }

    bhai ye hai c = Circle(r: 2.0);
    bhai ye hai s: Shape = c;
    c.r = 10.0;                 // s keeps its own copy of the payload
    bol bhai "boxed copy:";
    describe(s);
    bol bhai "source struct:";
    describe(c);

    bhai ye hai r = Rect(w: 3.0, h: 4.0);
    bhai ye hai t: Shape = r;
    bol bhai "rect:";
    describe(t);

    s = r;                      // protocol assignment copies the payload
    bol bhai "after protocol assignment:";
    describe(s);

    bhai ye hai made = make_circle(1.0);
    bol bhai "returned from function:";
    describe(made);

    bhai ye hai copy = s;       // copying a protocol value is independent
    bol bhai "independent copy:";
    describe(copy);

    // Protocol methods may take typed parameters and return scalars.
    bol bhai "scaled rect:";
    bol bhai s.scaled(2.0);
bye bhai
```

Output:

```text
boxed copy:
circle 12.56
source struct:
circle 314
rect:
rect 12
after protocol assignment:
rect 12
returned from function:
circle 3.14
independent copy:
rect 12
scaled rect:
24
```

`s` keeps the value it was boxed with: changing `c.r` afterwards does not touch
it. A protocol value stores its own copy of the payload, so assignment and
passing never alias the original struct. The protocol's payload is fixed at its
first use, which is why every implementor must be declared before that point.

## 16. Embedded modules (`16_modules.bhai`)

Importing the embedded `io` and `paath` modules, using typed result structs, and
handling missing files or out-of-range slices without raw file descriptors:

```bhai
hi bhai
    mangao bhai "io";
    mangao bhai "paath";

    bhai ye hai path = "/tmp/bhailang_mod_example.txt";
    bhai ye hai text = paath.jodo("Namaste ", "Bhailang!");

    bhai ye hai wr = io.likho(path, text);
    bol bhai "write:", wr.ok, wr.likhe, wr.err;

    bhai ye hai rd: io.PadhoNatija = io.padho(path);
    bol bhai "read:", rd.ok, rd.data, rd.err;

    bhai ye hai missing = io.padho("/tmp/bhailang_no_such_file_xyz.txt");
    bol bhai "missing:", missing.ok, missing.err;

    bhai ye hai printed = io.chhapo("chhapo: ok\n");
    bol bhai "stdout:", printed.ok, printed.likhe;

    bol bhai "len:", paath.lambai(rd.data);
    bol bhai "eq:", paath.barabar(rd.data, "Namaste Bhailang!"), paath.barabar(rd.data, "other");

    bhai ye hai sub = paath.kaato(rd.data, 8, 8);
    bol bhai "slice:", sub.ok, sub.data, sub.err;

    bhai ye hai bad = paath.kaato(rd.data, 50, 4);
    bol bhai "bad_slice:", bad.ok, bad.err;

    bhai ye hai manual = io.PadhoNatija(ok: sahi, data: "manual", err: 0);
    bol bhai "manual:", manual.ok, manual.data;

    syscall(87, path);
bye bhai
```

Output:

```text
write: sahi 17 0
read: sahi Namaste Bhailang! 0
missing: galat -1
chhapo: ok
stdout: sahi 11
len: 17
eq: sahi galat
slice: sahi Bhailang 0
bad_slice: galat 1
manual: sahi manual
```

## 17. Geometry pipeline (`17_geometry_pipeline.bhai`)

Combines nested structs (`Vec2`), two protocols (`Shape` and `Movable`)
implemented by two structs (`Circle` and `Rect`), protocol-typed parameters
and returns, `jagah bhai` string promotion, value-copy independence, and `io` /
`paath` persistence (see [examples/17_geometry_pipeline.bhai](https://github.com/AnuragAmbuj/bhailang/blob/mainline/examples/17_geometry_pipeline.bhai)):

```text
ring_shape 78.5 31.4
box_shape 12 14
combined: 90.5
moved_proto: 15 17
orig_struct: 10 20
moved_struct: 11 21
io: sahi sahi ring_shape:box_shape ring_shape
```

## 18. Ledger parser (`18_ledger_parser.bhai`)

Combines nested structs (`Item` inside `Batch`), `Summarizable` protocol
dispatch, `jagah bhai` promotion in a loop, byte-buffer assembly, `io.likho` /
`io.padho`, and record counting with `paath.kaato` (see [examples/18_ledger_parser.bhai](https://github.com/AnuragAmbuj/bhailang/blob/mainline/examples/18_ledger_parser.bhai)):

```text
row_ok:active 2.5
row_ok:active 5
row_ok:inactive 0
row_ok:active 10
batch/top_ok:active 15
grand_total: 17.5
ledger_io: sahi sahi lines: 4 bytes: 58
```

## 19. Data structures (`19_data_structures.bhai`)

Exercises the four embedded data structure modules (`soochi`, `katara`, `naksha`,
`samuh`): dynamic arrays (`IntSoochi`, `ShabdSoochi`), ring-buffer
deques/stacks/queues (`IntDeque`, `ShabdDeque`, `IntDher`, `ShabdDher`,
`IntKatar`, `ShabdKatar`), open-addressing hash maps with rehashing and
tombstones (`ShabdIntNaksha`, `ShabdNaksha`, `IntIntNaksha`), and hash sets
(`IntSamuh`, `ShabdSamuh`) (see
[examples/19_data_structures.bhai](https://github.com/AnuragAmbuj/bhailang/blob/mainline/examples/19_data_structures.bhai)):

```text
il_empty: sahi 0
il_empty_pop: galat 1
il_len_cap: 10 16
il_pao_3: sahi 30
il_after_rakho: 999
il_hatao_3: sahi 999 9 40
il_oob: galat 1
il_nikalo: sahi 90 8
il_saaf: sahi 0
sl: 3 do ek teen 1
dq_len: 11 front: 5 back: 100
dq_pops: 5 100 9
sdq: a c b galat
dher: 200 200 100 galat
sdher: y x 1
katar: 1 1 2 3 galat
skatar: first second sahi
sin_get: 22 sahi galat
sin_del: sahi galat galat 2
sin_rehash: 28 64 222 72
sin_saaf: 0 galat
sn: Bhailang sahi galat
iin: 29 64 144 galat 841
iset_add: sahi sahi galat
iset_state: 27 64 sahi sahi galat
iset_saaf: sahi 0
sset_add: sahi sahi galat
sset_ops: sahi sahi galat 1
```

## 20. TCP & UDP networking (`20_networking.bhai`)

Exercises `jaal`, `tcp`, and `udp` over loopback (`127.0.0.1`): TCP
`listen`/`connect`/`accept` with peer IP/port, `set_nodelay`, `set_timeout`,
`poll_read`, `bhejo`, `lo`/`lo_exact`, `shutdown`/EOF, and `band`; and UDP
`bind`/`client`, `set_broadcast`, `set_timeout`, `set_nonblocking`, `bhejo_ko`,
`lo_se` with peer IP/port, and `band` (see
[examples/20_networking.bhai](https://github.com/AnuragAmbuj/bhailang/blob/mainline/examples/20_networking.bhai)):

```text
tcp accept: 127.0.0.1 sahi
tcp opts: sahi sahi
tcp poll: sahi 0 sahi 1
tcp recv1: sahi HelloTCP! 9 galat
tcp recv2: sahi sahi PongTCP 7
tcp eof: sahi sahi sahi 0
udp timeout: sahi sahi galat sahi
udp nonblock: sahi sahi
udp recv1: sahi sahi 1 sahi PingUDP 7 127.0.0.1 sahi
udp recv2: sahi sahi PongUDP 7 127.0.0.1 19882
```

## 21. Globals & multi-process concurrency (`21_concurrency_globals.bhai`)

Exercises top-level `.bss` globals (scalar, struct, protocol) read and mutated
inside functions with local shadowing, `prakriya` pipe/fork/wait_pid, and
`jaal.epoll_create` / `epoll_add` / `epoll_wait_one` on a pipe (see
[examples/21_concurrency_globals.bhai](https://github.com/AnuragAmbuj/bhailang/blob/mainline/examples/21_concurrency_globals.bhai)):

```text
globals: 17 107 5 999 17
epoll: sahi sahi sahi sahi
pipe: sahi Namaste from child 18
wait: sahi sahi 42
```

## 22. DNS & TLS (`22_dns_tls.bhai`)

Exercises IPv4 validation, `/etc/hosts` and `/etc/resolv.conf` lookup, an offline
loopback UDP mock DNS server testing RFC 1035 `A`-record parsing and `0xC0`
name compression, and `tls.connect` argument validation (see
[examples/22_dns_tls.bhai](https://github.com/AnuragAmbuj/bhailang/blob/mainline/examples/22_dns_tls.bhai)):

```text
is_ipv4 127.0.0.1: sahi
is_ipv4 256.1.1.1: galat
is_ipv4 example.com: galat
resolve ip: sahi 127.0.0.1
resolve localhost: sahi 127.0.0.1
nameserver valid: sahi
mock dns: sahi 93.184.216.34 0
tls bad host: galat 22
```

## 23. JSON & Krypto (`23_json_krypto.bhai`)

Exercises `json` RFC 8259 validation, top-level key extraction (`get_str`,
`get_int`, `get_bool`), JSON object building (`json_banao`), `krypto` hex and
RFC 4648 Base64 encode/decode, IEEE 802.3 CRC-32, and FIPS 180-4 SHA-256
(see [examples/23_json_krypto.bhai](https://github.com/AnuragAmbuj/bhailang/blob/mainline/examples/23_json_krypto.bhai)):

```text
json validate valid: sahi
json validate invalid: galat
json validate array: sahi
json get_str: sahi Bhailang
json get_int: sahi 12
json get_bool: sahi sahi
json get_missing: galat
json built: {"lang":"bhai\"lang","pr":12,"fast":true}
json built valid: sahi
hex encode abc: 616263
hex decode ok: sahi abc
hex decode bad: galat
b64 foobar: Zm9vYmFy -> sahi foobar
b64 foo: Zm9v
b64 f: Zg== -> sahi f
crc32 123456789: 3421780262
sha256 empty: e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855
sha256 abc: ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad
sha256 multi: 248d6a61d20638b8e5c026930c3e6039a33ce45964ff2167f6ecedd419db06c1
```

## 24. OS Threads, Mutexes, Atomics & Channels

Spawns 4 OS threads via `dhaga_spawn`, updates `AtomicI64` and a `Tala` futex mutex-protected counter, exercises thread-local `jagah bhai` arenas inside worker threads, and passes messages across threads with `IntSandesh` and `ShabdSandesh`
(see [examples/24_threads.bhai](https://github.com/AnuragAmbuj/bhailang/blob/mainline/examples/24_threads.bhai)):

```text
atomic: 2000
mutex: 2000
joins: 1001 1002 1003 1004
tid_ok: sahi
cas: sahi galat 2026
try_lock: sahi galat
int_sandesh: 210 galat
shabd_sandesh: alpha beta gamma galat
```

## What to try next

- Change the FizzBuzz limit and add a `Buzz` branch.
- Write a function that returns a buffer built inside `jagah bhai`.
- Read a file with `file_read_all` and count its lines.
- Use `syscall` to call `getpid`, `write`, or `unlink`.
- Try the same program with Hinglish aliases.

If a program fails, see [Testing and troubleshooting](testing-and-troubleshooting.html).
