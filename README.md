# Bhailang Compiler (`bhaic`)

A self-contained compiler for **Serious Bhailang**, written in pure Intel-syntax
x86-64 assembly with zero C or libc dependencies. It turns `.bhai` source into
standalone, statically linked Linux x86-64 executables.

```bhai
hi bhai
    bol bhai "Hello, Bhailang!";
bye bhai
```

```console
$ make
$ ./bhaic examples/01_hello.bhai -o hello
$ ./hello
Hello, Bhailang!
```

## Highlights

- **Pure assembly:** the compiler is a single static ELF built with `as` and `ld`.
- **Native output:** generated programs are static x86-64 ELF binaries that use
  Linux syscalls directly — no interpreter, VM, libc, or runtime install.
- **Hinglish syntax:** `hi bhai` / `bye bhai`, `agar bhai`, `jab tak bhai`,
  `kaam bhai`, `wapas bhai`, `jagah bhai`, and more.
- **Rich value model:** `nalla`, booleans (`sahi` / `galat`), 64-bit integers,
  sized integers (`i8`–`i64`, `ank8`–`ank64`), IEEE-754 `f64` floats, strings,
  byte buffers, arenas, and inline **value structs**.
- **Value structs:** fixed-size inline aggregates declared with `dhancha bhai`,
  built with named-field literals, and given methods through `khud`. They are
  copied on assignment, argument passing, and return, and are never allocated
  on the heap themselves.
- **Protocols:** explicit nominal contracts declared with `niyam bhai` and
  implemented by structs with a `niyam bhai` clause. Protocol values are inline
  `[table][payload]` boxes with O(1) dispatch, copied by value and never
  heap-allocated.
- **Real systems access:** file I/O, CLI arguments, raw syscalls, and TCP,
  UDP, or UNIX-domain sockets, plus 9 embedded standard library modules.
- **Compile-time memory checks:** use-after-free and scoped-arena escape
  mistakes are rejected before code generation.
- **Runtime safety:** division-by-zero, invalid operand, and bounds errors are
  reported with a message instead of corrupting memory.

## Documentation

- **Documentation site:** <https://anuragambuj.github.io/bhailang/>
- **Man page:** [`man/bhaic.1`](man/bhaic.1) — install with `make install`
  then run `man bhaic`.
- **Language reference:** [docs/src/language-reference.md](docs/src/language-reference.md)
- **Grammar:** [grammar/bhailang.ebnf](grammar/bhailang.ebnf)
- **Built-ins:** [docs/src/builtins.md](docs/src/builtins.md)
- **Modules:** [docs/src/modules.md](docs/src/modules.md)
- **Memory and arenas:** [docs/src/memory-and-arenas.md](docs/src/memory-and-arenas.md)
- **Compiler internals:** [docs/src/compiler-internals.md](docs/src/compiler-internals.md)
- **Examples walkthrough:** [docs/src/examples.md](docs/src/examples.md)

The `docs/` directory contains both the Markdown sources and the generated
static site. Regenerate it with `make docs` (requires Node.js).

## Download a release

Tagged releases include a statically linked Linux x86-64 binary, a tarball, a
Debian package, and an RPM package. The binary has no shared-library
dependencies; GNU binutils (`as` and `ld`) is still needed to compile programs.

Debian / Ubuntu:

```bash
curl -LO https://github.com/AnuragAmbuj/bhailang/releases/latest/download/bhaic_amd64.deb
curl -LO https://github.com/AnuragAmbuj/bhailang/releases/latest/download/sha256sums.txt
sha256sum -c sha256sums.txt --ignore-missing
sudo apt install ./bhaic_amd64.deb
```

Fedora / RHEL / openSUSE:

```bash
curl -LO https://github.com/AnuragAmbuj/bhailang/releases/latest/download/bhaic-x86_64.rpm
curl -LO https://github.com/AnuragAmbuj/bhailang/releases/latest/download/sha256sums.txt
sha256sum -c sha256sums.txt --ignore-missing
sudo dnf install ./bhaic-x86_64.rpm      # Fedora / RHEL
sudo zypper install ./bhaic-x86_64.rpm   # openSUSE
```

Tarball or raw binary:

```bash
curl -LO https://github.com/AnuragAmbuj/bhailang/releases/latest/download/bhaic-x86_64-linux.tar.gz
curl -LO https://github.com/AnuragAmbuj/bhailang/releases/latest/download/sha256sums.txt
sha256sum -c sha256sums.txt --ignore-missing
tar -xzf bhaic-x86_64-linux.tar.gz
sudo install -m 755 bhaic-x86_64-linux/bhaic /usr/local/bin/bhaic
sudo install -m 644 bhaic-x86_64-linux/bhaic.1 /usr/local/share/man/man1/bhaic.1
```

```bash
curl -LO https://github.com/AnuragAmbuj/bhailang/releases/latest/download/bhaic-x86_64-linux
chmod +x bhaic-x86_64-linux
```

## Build

Requirements:

- Linux on x86-64
- GNU binutils (`as` and `ld`) at `/usr/bin/as` and `/usr/bin/ld`
- `make` (optional)

```bash
make
```

Manual build:

```bash
as src/main.s -o bhaic.o
ld bhaic.o -o bhaic
rm -f bhaic.o
```

## Install

```bash
sudo make install
```

This installs `bhaic` to `/usr/local/bin` and the man page to
`/usr/local/share/man/man1`. Override `PREFIX` or `DESTDIR` as needed:

```bash
make install PREFIX="$HOME/.local"
make install DESTDIR=/tmp/package-root
```

Uninstall with `make uninstall`.

## Usage

```bash
# Compile to a native executable
./bhaic examples/01_hello.bhai -o hello
./hello

# Emit x86-64 assembly instead
./bhaic examples/04_loops.bhai -S -o loops.s

# Default outputs: a.out (executable) or out.s (with -S)
./bhaic examples/01_hello.bhai
```

See `man bhaic` or the documentation site for the full language reference.

## Language at a glance

```bhai
hi bhai
    // Variables and sized integers
    bhai ye hai count: i32 = 0;
    bhai ye hai name = "Bhai";

    // Functions and recursion
    kaam bhai fact(n) {
        agar bhai (n <= 1) {
            wapas bhai 1;
        }
        wapas bhai n * fact(n - 1);
    }

    // Control flow
    jab tak bhai (count < 3) {
        bol bhai name, "fact:", fact(count + 5);
        count += 1;
    }

    // Byte buffers
    bhai ye hai b = buf_new(8);
    buf_push(b, 79);
    buf_push(b, 75);
    bol bhai buf_to_str(b);

    // Floating point
    bhai ye hai ratio: f64 = 1.5;
    bol bhai ratio * 2, 1.0 / 3.0;
bye bhai
```

## Tests

```bash
make test
# or
./test.sh
```

The suite compiles and runs every example, checks exact stdout, verifies the
`-S` assembly path, and exercises compile-time memory-safety, float, struct,
protocol, and module failures plus float runtime errors.

## Repository layout

```
.
├── src/              # Compiler sources (x86-64 assembly, one .s entry point)
├── lib/              # Embedded stdlib modules (io, paath, soochi, katara, naksha, samuh, jaal, tcp, udp)
├── examples/         # Sample Bhailang programs
├── man/bhaic.1       # Manual page
├── docs/             # Documentation site (generated) + Markdown sources
├── scripts/          # Documentation build script
├── test.sh           # End-to-end test suite
└── Makefile
```

## Platform and limits

`bhaic` targets **Linux x86-64** only. A source file may be at most 1 MiB, the
token stream is capped at 65,536 tokens, and generated assembly at 4 MiB.
Programs may declare up to 1,024 locals, 256 functions (16 parameters each),
9 embedded modules, 64 nested scopes, 64 nested `jagah bhai` regions, and 64 nested loops.

Because the compiler uses fixed temporary file names (`.__bhaic_tmp.s` and
`.__bhaic_tmp.o`), do not compile multiple programs in the same directory
concurrently.

## License

No license file is currently included in this repository.
