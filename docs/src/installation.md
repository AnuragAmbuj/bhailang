# Installation

`bhaic` is a static x86-64 Linux executable. Building it needs only GNU
binutils; running it needs nothing beyond the operating system. Programs it
produces are also static and have no runtime dependencies.

## Requirements

| Requirement | Details |
|---|---|
| Operating system | Linux |
| Architecture | x86-64 (`amd64`) |
| Assembler | `/usr/bin/as` (GNU binutils) |
| Linker | `/usr/bin/ld` (GNU binutils) |
| Build tool | `make` (optional but recommended) |
| Documentation build | Node.js 18+ (only for `make docs`) |

The compiler invokes `/usr/bin/as` and `/usr/bin/ld` by absolute path. If your
distribution installs binutils elsewhere, create symlinks at those paths or
adjust `src/main.s` and rebuild.

On Debian/Ubuntu:

```bash
sudo apt-get update
sudo apt-get install build-essential binutils
```

On Fedora:

```bash
sudo dnf install gcc make binutils
```

On Arch:

```bash
sudo pacman -S base-devel binutils
```

## Download a prebuilt binary

Tagged releases include a **statically linked x86-64 Linux binary**. The binary
itself has no shared-library dependencies. GNU binutils (`as` and `ld`) is still
required to compile `.bhai` programs.

### Debian and Ubuntu

The `.deb` package installs `bhaic` and the man page, and declares a dependency
on `binutils`:

```bash
curl -LO https://github.com/AnuragAmbuj/bhailang/releases/latest/download/bhaic_amd64.deb
curl -LO https://github.com/AnuragAmbuj/bhailang/releases/latest/download/sha256sums.txt
sha256sum -c sha256sums.txt --ignore-missing

sudo apt install ./bhaic_amd64.deb
man bhaic
```

### Fedora, RHEL, and openSUSE

The `.rpm` package installs the same files and requires `binutils`:

```bash
curl -LO https://github.com/AnuragAmbuj/bhailang/releases/latest/download/bhaic-x86_64.rpm
curl -LO https://github.com/AnuragAmbuj/bhailang/releases/latest/download/sha256sums.txt
sha256sum -c sha256sums.txt --ignore-missing

sudo dnf install ./bhaic-x86_64.rpm      # Fedora / RHEL
sudo zypper install ./bhaic-x86_64.rpm   # openSUSE
```

### Tarball

```bash
curl -LO https://github.com/AnuragAmbuj/bhailang/releases/latest/download/bhaic-x86_64-linux.tar.gz
curl -LO https://github.com/AnuragAmbuj/bhailang/releases/latest/download/sha256sums.txt
sha256sum -c sha256sums.txt --ignore-missing

tar -xzf bhaic-x86_64-linux.tar.gz
sudo install -m 755 bhaic-x86_64-linux/bhaic /usr/local/bin/bhaic
sudo install -m 644 bhaic-x86_64-linux/bhaic.1 /usr/local/share/man/man1/bhaic.1
```

The tarball contains the compiler, man page, README, examples, and the generated
documentation.

### Just the executable

```bash
curl -LO https://github.com/AnuragAmbuj/bhailang/releases/latest/download/bhaic-x86_64-linux
chmod +x bhaic-x86_64-linux
./bhaic-x86_64-linux --help
```

## Build from source

```bash
git clone git@github.com:AnuragAmbuj/bhailang.git
cd bhailang
make
```

The build is two commands wrapped by the Makefile:

```bash
as src/main.s -o bhaic.o
ld bhaic.o -o bhaic
rm -f bhaic.o
```

After a successful build you should see:

```console
$ ./bhaic
Usage: bhaic <input.bhai> [-o <output>] [-S]
```

`make` also accepts tool overrides:

```bash
make AS=/usr/bin/as LD=/usr/bin/ld
```

## Install

```bash
sudo make install
```

This installs:

- `/usr/local/bin/bhaic`
- `/usr/local/share/man/man1/bhaic.1`

Use `PREFIX` to install somewhere else, and `DESTDIR` for staged packaging:

```bash
make install PREFIX="$HOME/.local"
make install DESTDIR=/tmp/pkgroot PREFIX=/usr
```

Verify the installation:

```bash
bhaic --help        # prints usage
man bhaic           # opens the manual page
```

`bhaic` does not implement a conventional `--help` flag; any invocation
without an input path prints the usage line. The man page is the authoritative
reference.

## Uninstall

```bash
sudo make uninstall
```

If you installed with a custom `PREFIX`, pass it again:

```bash
make uninstall PREFIX="$HOME/.local"
```

## Verify with the test suite

```bash
make test
```

The suite builds `bhaic` if needed, compiles every example, runs the resulting
binaries, and compares exact output. See
[Testing & troubleshooting](testing-and-troubleshooting.html) for details.

A healthy run ends with:

```text
Summary: 14 passed, 0 failed
```

## Build the documentation site

The site is plain static HTML checked into `docs/`. To regenerate it from the
Markdown sources:

```bash
npm install --prefix scripts
make docs
```

Output is written to `docs/`. Open `docs/index.html` directly or serve it:

```bash
python3 -m http.server 8080 --directory docs
```

## Platform notes

- **Linux x86-64 only.** The code generator emits x86-64 instructions and the
  runtime uses Linux syscall numbers. macOS, Windows, and ARM are not supported
  by this compiler.
- **Static binaries.** Generated programs do not link libc. They are portable
  across Linux x86-64 distributions with a compatible kernel.
- **Concurrent builds.** `bhaic` uses fixed temporary names in the current
  directory. Do not compile two programs in the same directory at once.
  `make -j` for a single target is fine because it builds one compiler.

## Next steps

- [Getting started](getting-started.html) — compile and run your first program.
- [Language reference](language-reference.html) — the complete syntax.
- [Man page](manpage.html) — the same reference in terminal form.
