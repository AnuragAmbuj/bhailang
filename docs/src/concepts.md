# Big ideas, explained simply

This page explains the ideas you need before reading the reference. You do not
need a compiler background. If you can write a few lines of any programming
language, you can follow along.

## What a compiler does

A compiler is a translator. It takes text written by a human and turns it into
something the computer can run.

Think of a recipe:

1. You write the recipe in English.
2. Someone translates it into the kitchen's exact language.
3. The kitchen follows the translated steps.

`bhaic` does this for Bhailang:

```text
your .bhai file  →  bhaic  →  a native Linux program
```

The result is a real executable file, not a script that needs an interpreter.

## The journey from source to program

`bhaic` works in stages:

```text
source text
   │
   ▼
1. Lexer      splits text into words and symbols ("tokens")
   │
   ▼
2. Parser     checks the grammar and builds meaning
   │
   ▼
3. Codegen    writes x86-64 assembly
   │
   ▼
4. Assembler  turns assembly into machine code
   │
   ▼
5. Linker     builds the final executable
```

A useful analogy is reading a sentence:

- The **lexer** identifies words and punctuation.
- The **parser** works out the sentence structure: subject, verb, object.
- The **code generator** writes instructions that mean the same thing.
- The **assembler** and **linker** package the instructions into a file the
  operating system can start.

`bhaic` performs steps 1–3 itself. It calls the system tools `as` (assembler)
and `ld` (linker) for steps 4–5. With `-S`, it stops after step 3 so you can
read the assembly.

## Why native programs?

A native program is built for the machine it runs on. It starts quickly and
does not need a separate runtime installed.

| Approach | How it runs | Trade-off |
|---|---|---|
| Interpreter | Reads source every time | Easy to run, slower, needs the interpreter |
| Virtual machine | Runs bytecode | Portable, needs the VM |
| Native compiler | Produces machine code | Fast start, platform-specific |

Bhailang chooses native compilation. The generated program is statically
linked, which means it carries everything it needs and depends only on the
Linux kernel.

## Values and tags

At runtime, every Bhailang value is a small pair:

```text
+--------+---------+
|  tag   | payload |
+--------+---------+
```

The **tag** says what kind of value it is: a number, a string, a boolean, and so
on. The **payload** holds the actual data or a pointer to it.

Why do this? Because a variable can hold different kinds of values at
different times:

```bhai
bhai ye hai x = 42;       // tag: integer
x = "hello";              // tag: string
```

The tag lets the runtime know how to add, compare, or print the value. This is
called a **dynamically tagged** value model. It is simple and flexible. The
cost is a little memory per value and a small check at runtime.

Bhailang also has **sized integers** (`i8`, `i16`, `i32`, `i64`). These are
useful when you care about the exact width of a number. Arithmetic itself uses
64-bit integers; a sized variable or an explicit cast stores the value at the
requested width.

**Floating-point** values use `f64`, the IEEE-754 binary64 format. A literal
with a decimal point or exponent is an `f64`, and mixed integer/float
arithmetic promotes to `f64`. The bits travel in the same tag/payload pair as
other values, so a float does not need its own allocation.

## The stack and the heap

When a program runs, it uses two broad areas of memory:

- The **stack** is like your desk. It is fast, small, and organised. Function
  calls and local variables live here.
- The **heap** is like a storeroom. It is larger and more flexible. Strings and
  buffers live here because their size is not known in advance.

```text
stack                         heap
+------------------+          +----------------------+
| local variables  |          | strings              |
| function frames  |          | buffers              |
| return addresses |          | arena chunks         |
+------------------+          +----------------------+
```

In Bhailang, each local variable occupies a 16-byte slot on the stack: one tag
and one payload. Strings, buffers, and arenas are allocated on the heap.

## Why memory management is hard

When you create a string or buffer, someone must eventually reclaim its
memory. Otherwise the program keeps using more and more. There are four common
strategies.

### 1. Manual allocation and freeing

The programmer calls something like `malloc` and later `free`.

- **Good:** precise, no background work.
- **Bad:** easy to forget a free (leak) or free twice (crash). Remembering
  which function owns each object is difficult.

### 2. Garbage collection (GC)

The runtime automatically finds objects that are no longer used and frees them.

- **Good:** the programmer does not think about freeing.
- **Bad:** the runtime is large and complex, uses extra memory, and may pause
  the program at unpredictable times.

### 3. Reference counting

Each object counts how many references point to it. When the count reaches
zero, it is freed.

- **Good:** deterministic cleanup.
- **Bad:** every assignment must update counts, and cycles are hard to handle.

### 4. Arenas (region-based memory)

Allocate many objects from one big region. Free them all at once by resetting
or freeing the region.

- **Good:** very fast allocation (just move a pointer), very fast bulk cleanup,
  no per-object bookkeeping.
- **Bad:** you cannot free one object while keeping the others. You must plan
  lifetimes in groups.

## Why Bhailang uses arenas

Bhailang is a small language with a small compiler. Arenas fit that design:

1. **Simple runtime.** A bump allocator is a pointer that moves forward. No
   free lists, no object headers beyond a length, no GC.
2. **Fast allocation.** Creating a string or buffer is usually a pointer bump.
3. **Deterministic cleanup.** `jagah bhai { ... }` frees everything created in
   the block when the block ends, even if the program returns early or breaks
   out of a loop.
4. **Good fit for short-lived data.** Compilers, parsers, and command-line tools
   often create many temporary strings and then discard them together.
5. **Easy to reason about ownership.** A value belongs to the region that was
   current when it was created.

The trade-off is that you cannot free a single string while keeping its
neighbours. You also need to be careful not to use a value after its arena has
been freed.

## How `jagah bhai` helps

`jagah bhai` is a block with its own temporary arena:

```bhai
hi bhai
    jagah bhai {
        bhai ye hai message = "temporary " + "text";
        bol bhai message;
    }
    // The temporary arena is freed here.
bye bhai
```

When the block ends, the temporary arena is freed. If you return a value from
the block, Bhailang copies it into the caller's arena first. That copy is called
**promotion**.

The compiler also rejects two common mistakes:

- using an arena after calling `arena_free` on it,
- assigning a value from an inner `jagah bhai` block directly to an outer
  variable (it would point into freed memory).

These checks are not a full proof of safety, but they catch the most common
accidents.

## Compile time and runtime

Some problems are found before the program runs; others are found while it runs.

| When | Example | Result |
|---|---|---|
| Compile time | missing `;`, undefined variable | `bhaic` prints an error; no binary is produced |
| Runtime | division by zero, bad index | the program stops with an error message |
| Never checked | raw `syscall` arguments | the kernel decides; you are responsible |

Compile-time errors are cheaper because you find them early. Runtime checks are
still useful for values that are only known while the program runs.

## Static and dynamic typing

Bhailang is a mix:

- Values are **dynamically tagged**, so a variable can hold different kinds of
  values over time.
- Sized integers are **statically declared**, so the compiler knows to cast
  when storing into them.

This gives beginners flexibility while still offering explicit control when
width matters.

## A small glossary

| Term | Plain meaning |
|---|---|
| **Compiler** | A program that translates source code into another form |
| **Lexer** | Splits source text into tokens |
| **Parser** | Checks grammar and works out structure |
| **Code generation** | Writes instructions for the target machine |
| **Assembly** | A human-readable form of machine instructions |
| **Assembler** | Turns assembly into an object file |
| **Linker** | Combines object files into an executable |
| **ELF** | The executable file format used by Linux |
| **Static linking** | The executable contains its dependencies |
| **Syscall** | A request from a program to the operating system kernel |
| **Tag** | A number saying what kind of value something is |
| **Payload** | The actual data in a value |
| **Stack** | Fast memory for function calls and locals |
| **Heap** | Memory for data whose size changes at runtime |
| **Arena** | A region of memory freed as a group |
| **Bump allocator** | An allocator that hands out memory by moving a pointer forward |
| **Promotion** | Copying a value out of a temporary region |
| **Bounds check** | Verifying that an index is inside a string or buffer |
| **Use after free** | Using memory that has already been released |

## Where to go next

- New to the language: [Getting started](getting-started.html)
- Want every rule: [Language reference](language-reference.html)
- Want the memory details: [Memory and arenas](memory-and-arenas.html)
- Want to see complete programs: [Examples](examples.html)
- Curious how the compiler works: [Compiler internals](compiler-internals.html)
