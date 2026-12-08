# Getting started

This tutorial takes you from an empty file to a running native program. It
assumes `bhaic` is built or installed; see [Installation](installation.html)
if it is not.

## 1. Hello, Bhai

Create `hello.bhai`:

```bhai
hi bhai
    bol bhai "Hello, Bhailang!";
bye bhai
```

Every program starts with `hi bhai` and ends with `bye bhai`. Statements end
with a semicolon. `bol bhai` prints its comma-separated arguments, separated by
spaces, followed by a newline.

Compile and run:

```console
$ bhaic hello.bhai -o hello
$ ./hello
Hello, Bhailang!
```

`bhaic` emits a static x86-64 ELF executable. Check it with `file`:

```console
$ file hello
hello: ELF 64-bit LSB executable, x86-64, statically linked, not stripped
```

## 2. Compile to assembly

Use `-S` to stop after code generation:

```console
$ bhaic hello.bhai -S -o hello.s
$ head -n 12 hello.s
.intel_syntax noprefix

.section .rodata
...
```

This is useful for learning, auditing generated code, or building the output
yourself:

```bash
as hello.s -o hello.o
ld hello.o -o hello
```

For a single program, the default output is `a.out`, or `out.s` with `-S`:

```bash
bhaic hello.bhai        # writes a.out
./a.out
```

## 3. Comments

```bhai
hi bhai
    // A single-line comment.

    /*
       A block comment.
       It can span lines.
    */
    bol bhai "comments are ignored";
bye bhai
```

## 4. Variables

Declare variables with `bhai ye hai`:

```bhai
hi bhai
    bhai ye hai name = "Bhai";
    bhai ye hai count = 3;
    bhai ye hai unset;

    bol bhai name, count, unset;   // unset prints "nalla"
bye bhai
```

Output:

```text
Bhai 3 nalla
```

Variables are block scoped. An inner block may shadow an outer name:

```bhai
hi bhai
    bhai ye hai x = 15;
    {
        bhai ye hai x = 99;
        bol bhai "inner", x;   // inner 99
    }
    bol bhai "outer", x;       // outer 15
bye bhai
```

### Sized integers

Add a type after a colon. Values wrap in two's complement:

```bhai
hi bhai
    bhai ye hai a: i8 = 127;
    a += 1;
    bol bhai a;                // -128

    bhai ye hai b: ank32 = 2147483647;
    b += 1;
    bol bhai b;                // -2147483648

    bol bhai i8(255);          // -1
    bol bhai i16(65535);       // -1
bye bhai
```

`i8`/`i16`/`i32`/`i64` and `ank8`/`ank16`/`ank32`/`ank64`/`ank` are the same
types. An untyped integer is a signed 64-bit value.

Floating-point numbers use `f64`. Write a decimal literal such as `1.5` or
`1e3`, or convert with `f64(42)`:

```bhai
hi bhai
    bhai ye hai ratio: f64 = 1.5;
    bol bhai ratio * 2;        // 3
    bol bhai 1.0 / 3.0;        // 0.333333
    bol bhai i32(3.9);         // 3
bye bhai
```

## 5. Expressions and operators

```bhai
hi bhai
    bhai ye hai a = 10;
    bhai ye hai b = 3;

    bol bhai a + b;            // 13
    bol bhai a - b;            // 7
    bol bhai a * b;            // 30
    bol bhai a / b;            // 3
    bol bhai a % b;            // 1

    bol bhai a & b;            // 2
    bol bhai a | b;            // 11
    bol bhai a ^ b;            // 9
    bol bhai ~a;               // -11
    bol bhai 1 << 8;           // 256
    bol bhai 256 >> 4;         // 16

    bol bhai a > b, a == 10, a != b;  // sahi sahi sahi
bye bhai
```

`+` also concatenates when either side is a string, converting the other side
to text:

```bhai
hi bhai
    bol bhai "Result is: " + 123 + " (" + sahi + ")";
bye bhai
```

Output:

```text
Result is: 123 (sahi)
```

`&&` and `||` short-circuit. In a condition, `nalla`, `galat`, `0`, and the
empty string are false; everything else is true.

## 6. Control flow

```bhai
hi bhai
    bhai ye hai x = 15;

    agar bhai (x < 10) {
        bol bhai "small";
    } nahi to bhai (x == 15) {
        bol bhai "exact fifteen";
    } warna bhai {
        bol bhai "other";
    }

    bhai ye hai i = 0;
    jab tak bhai (i < 5) {
        i += 1;
        agar bhai (i == 2) {
            agla dekh bhai;        // continue
        }
        agar bhai (i == 4) {
            bas kar bhai;          // break
        }
        bol bhai i;
    }
bye bhai
```

Output:

```text
exact fifteen
1
3
```

## 7. Functions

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

    kaam bhai greet(name) {
        bol bhai "Namaste", name;
        wapas bhai;
    }

    bol bhai add(10, 20);      // 30
    bol bhai fact(6);          // 720
    bhai ye hai r = greet("Bhai");
    bol bhai r;                // nalla
bye bhai
```

Functions may recurse, take at most 16 parameters, and must be declared at the
top level — nested `kaam bhai` declarations are rejected. They do not capture
the caller's local variables.

## 8. FizzBuzz

Save this as `fizzbuzz.bhai`:

```bhai
hi bhai
    bhai ye hai i = 1;
    jab tak bhai (i <= 15) {
        agar bhai (i % 15 == 0) {
            bol bhai "FizzBuzz";
        } nahi to bhai (i % 3 == 0) {
            bol bhai "Fizz";
        } nahi to bhai (i % 5 == 0) {
            bol bhai "Buzz";
        } warna bhai {
            bol bhai i;
        }
        i += 1;
    }
bye bhai
```

Output:

```text
1
2
Fizz
4
Buzz
Fizz
7
8
Fizz
Buzz
11
Fizz
13
14
FizzBuzz
```

## 9. Buffers and files

```bhai
hi bhai
    bhai ye hai b = buf_new(0);  // start empty
    buf_push(b, 66);           // B
    buf_push(b, 72);           // H
    buf_push(b, 65);           // A
    buf_push(b, 73);           // I

    bol bhai buf_to_str(b);    // BHAI
    bol bhai len(b);           // 4
    bol bhai b[0];             // 66

    bhai ye hai path = "/tmp/hello.bhai.txt";
    file_write_all(path, "hello from Bhailang");
    bol bhai file_read_all(path);
    syscall(87, path);         // unlink
bye bhai
```

Buffers are growable byte arrays. Indexing is bounds checked; assigning to an
index stores the low byte of the value.

## 10. Command-line arguments

```bhai
hi bhai
    bol bhai "argc:", argc();
    bhai ye hai i = 1;
    jab tak bhai (i < argc()) {
        bol bhai i, argv(i);
        i += 1;
    }
bye bhai
```

```console
$ bhaic args.bhai -o args
$ ./args alpha beta
argc: 3
1 alpha
2 beta
```

`argv(0)` is the program name. Out-of-range indexes return `nalla`.

## 11. Scoped arenas

`jagah bhai` gives you a temporary arena that is cleaned up automatically:

```bhai
hi bhai
    kaam bhai greeting(name) {
        jagah bhai {
            bhai ye hai tmp = "Namaste, " + name + "!";
            wapas bhai tmp;    // copied out before the arena is freed
        }
    }

    bol bhai greeting("Bhai");
bye bhai
```

Values returned from a `jagah bhai` block are promoted (deep-copied) into the
caller's arena. See [Memory and arenas](memory-and-arenas.html) for the full
model and the compile-time escape rules.

## Next steps

- [Language reference](language-reference.html) — every statement, operator, and
  precedence rule.
- [Built-ins](builtins.html) — the complete standard library.
- [Examples](examples.html) — all sample programs with expected output.
- [Man page](manpage.html) — the same material for the terminal.
