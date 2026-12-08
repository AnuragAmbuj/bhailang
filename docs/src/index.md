<section class="hero">
  <div class="hero-copy">
    <p class="eyebrow">Serious Bhailang · x86-64 Linux</p>
    <h1>A tiny language that compiles to real binaries.</h1>
    <p class="lede">
      <strong>bhaic</strong> turns Hinglish-flavoured <code>.bhai</code> source into
      standalone native executables. The compiler itself is written in pure
      x86-64 assembly and depends on nothing but the Linux kernel and GNU
      binutils.
    </p>
    <div class="hero-actions">
      <a class="btn btn-primary" href="getting-started.html">Get started</a>
      <a class="btn" href="language-reference.html">Language reference</a>
      <a class="btn" href="https://github.com/AnuragAmbuj/bhailang/releases">Download binary</a>
      <a class="btn btn-ghost" href="https://github.com/AnuragAmbuj/bhailang">GitHub →</a>
    </div>
  </div>
  <div class="hero-code">
    <div class="code-title">hello.bhai</div>
<pre><code class="language-bhai">hi bhai
    bol bhai "Hello, Bhailang!";
bye bhai</code></pre>
    <div class="code-title">terminal</div>
<pre><code class="language-console">$ bhaic hello.bhai -o hello
$ ./hello
Hello, Bhailang!</code></pre>
  </div>
</section>

## Why bhaic

<div class="cards">
  <div class="card">
    <h3>Pure assembly compiler</h3>
    <p>A single static ELF built with <code>as</code> and <code>ld</code>. No C,
    no libc, no runtime to install.</p>
  </div>
  <div class="card">
    <h3>Native output</h3>
    <p>Generated programs are statically linked x86-64 ELF binaries that talk
    to the kernel through raw syscalls.</p>
  </div>
  <div class="card">
    <h3>Hinglish syntax</h3>
    <p><code>hi bhai</code>, <code>agar bhai</code>, <code>jab tak bhai</code>,
    <code>kaam bhai</code>, <code>wapas bhai</code>, <code>jagah bhai</code>,
    <code>dhancha bhai</code>, <code>niyam bhai</code>, <code>khud</code>.</p>
  </div>
  <div class="card">
    <h3>Value structs &amp; protocols</h3>
    <p>Inline <code>dhancha bhai</code> structs with methods and
    <code>khud</code>, plus nominal <code>niyam bhai</code> protocols with O(1)
    dispatch.</p>
  </div>
  <div class="card">
    <h3>Real systems access</h3>
    <p>Files, CLI arguments, byte buffers, arenas, raw syscalls, TCP/UDP/UNIX-domain
    sockets, and 9 embedded standard library modules.</p>
  </div>
  <div class="card">
    <h3>Compile-time safety</h3>
    <p>Use-after-free, scoped-arena escapes, and struct or protocol contract
    violations are rejected before any code is emitted.</p>
  </div>
  <div class="card">
    <h3>Runtime checks</h3>
    <p>Division by zero, invalid operand types, and out-of-bounds indexing stop
    with a clear message.</p>
  </div>
</div>

## At a glance

| | |
|---|---|
| **Target** | Linux x86-64 |
| **Output** | static ELF executable, or Intel-syntax assembly with `-S` |
| **Compiler** | pure x86-64 assembly, no libc |
| **Dependencies** | GNU `as` and `ld` at `/usr/bin` |
| **Value model** | dynamically tagged: `nalla`, bool, int, sized int, string, buffer, arena, inline value struct, protocol value |
| **Memory** | mmap-backed bump arenas; scoped `jagah bhai` regions |
| **Concurrency** | none in the language; raw `fork`/`syscall` are available |

## Documentation map

<div class="doc-grid">
  <a class="doc-link" href="concepts.html">
    <span class="doc-kicker">Start here</span>
    <strong>Big ideas, simply explained</strong>
    <span>Compilers, tags, the stack and heap, and why memory needs managing.</span>
  </a>
  <a class="doc-link" href="installation.html">
    <span class="doc-kicker">Setup</span>
    <strong>Installation</strong>
    <span>Build, install, and verify bhaic.</span>
  </a>
  <a class="doc-link" href="getting-started.html">
    <span class="doc-kicker">Tutorial</span>
    <strong>Getting started</strong>
    <span>Compile your first program and learn the edit-run loop.</span>
  </a>
  <a class="doc-link" href="language-reference.html">
    <span class="doc-kicker">Reference</span>
    <strong>Language reference</strong>
    <span>Syntax, types, operators, control flow, functions, and scope.</span>
  </a>
  <a class="doc-link" href="builtins.html">
    <span class="doc-kicker">Reference</span>
    <strong>Built-ins</strong>
    <span>Every built-in with its Hinglish alias and semantics.</span>
  </a>
  <a class="doc-link" href="memory-and-arenas.html">
    <span class="doc-kicker">Deep dive</span>
    <strong>Memory and arenas</strong>
    <span>Bump allocation, scoped regions, promotion, and safety checks.</span>
  </a>
  <a class="doc-link" href="compiler-internals.html">
    <span class="doc-kicker">Deep dive</span>
    <strong>Compiler internals</strong>
    <span>Lexer, parser, codegen, runtime blob, and the build pipeline.</span>
  </a>
  <a class="doc-link" href="examples.html">
    <span class="doc-kicker">Cookbook</span>
    <strong>Examples</strong>
    <span>All 21 sample programs with output and commentary.</span>
  </a>
  <a class="doc-link" href="testing-and-troubleshooting.html">
    <span class="doc-kicker">Help</span>
    <strong>Testing &amp; troubleshooting</strong>
    <span>Run the suite, read errors, and debug generated programs.</span>
  </a>
  <a class="doc-link" href="manpage.html">
    <span class="doc-kicker">Command</span>
    <strong>bhaic(1) manual</strong>
    <span>The complete command-line manual page, rendered for the web.</span>
  </a>
</div>

## Status

Bhailang is an experimental systems language and compiler. The current
implementation is single-pass, targets Linux x86-64, and deliberately keeps the
surface small. See [Compiler internals](compiler-internals.html#limits) for the
hard limits and [Testing & troubleshooting](testing-and-troubleshooting.html)
for known constraints.

<p class="muted">Source: <a href="https://github.com/AnuragAmbuj/bhailang">github.com/AnuragAmbuj/bhailang</a> · Manual: <a href="manpage.html">bhaic(1)</a></p>
