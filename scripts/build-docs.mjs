// Build the static Bhailang documentation site.
//
// Usage:
//   npm install --prefix scripts
//   node scripts/build-docs.mjs
//
// Source: docs/src/*.md
// Output: docs/*.html, docs/assets/*, docs/manpage.html, docs/404.html
//
// The generated HTML is committed so GitHub Pages can serve it directly.

import fs from "node:fs";
import path from "node:path";
import { execSync } from "node:child_process";
import { fileURLToPath } from "node:url";
import { marked } from "marked";
import { gfmHeadingId } from "marked-gfm-heading-id";

const __dirname = path.dirname(fileURLToPath(import.meta.url));
const root = path.resolve(__dirname, "..");
const srcDir = path.join(root, "docs", "src");
const outDir = path.join(root, "docs");

const SITE = {
  title: "Bhailang",
  tagline: "Serious Bhailang, compiled to native binaries",
  url: "https://anuragambuj.github.io/bhailang/",
  repo: "https://github.com/AnuragAmbuj/bhailang",
  branch: "mainline",
};

marked.use(gfmHeadingId());
marked.setOptions({ gfm: true, breaks: false });

const pages = [
  {
    slug: "index",
    nav: "Home",
    title: "Bhailang — a tiny language that compiles to real binaries",
    description:
      "Bhailang is a small Hinglish-flavoured language with a pure x86-64 assembly compiler that produces static Linux executables.",
    file: "index.md",
    group: "Learn",
  },
  {
    slug: "concepts",
    nav: "Big ideas",
    title: "Big ideas, explained simply",
    description:
      "A beginner-friendly explanation of compilers, tags, the stack and heap, memory management, and why Bhailang uses arenas.",
    file: "concepts.md",
    group: "Learn",
  },
  {
    slug: "installation",
    nav: "Installation",
    title: "Installation",
    description:
      "Build and install bhaic, the pure x86-64 assembly compiler for Bhailang.",
    file: "installation.md",
    group: "Learn",
  },
  {
    slug: "getting-started",
    nav: "Getting started",
    title: "Getting started",
    description:
      "Compile your first Bhailang program and learn variables, control flow, functions, buffers, files, and scoped arenas.",
    file: "getting-started.md",
    group: "Learn",
  },
  {
    slug: "language-reference",
    nav: "Language reference",
    title: "Language reference",
    description:
      "Complete syntax and semantics of Serious Bhailang: types, operators, statements, functions, scope, and limits.",
    file: "language-reference.md",
    group: "Reference",
  },
  {
    slug: "grammar",
    nav: "Grammar",
    title: "Grammar",
    description:
      "The complete EBNF grammar accepted by bhaic, generated from the canonical grammar file.",
    file: "grammar.md",
    group: "Reference",
  },
  {
    slug: "builtins",
    nav: "Built-ins",
    title: "Built-ins",
    description:
      "Every Bhailang built-in and Hinglish alias, including buffers, files, networking, arenas, and raw syscalls.",
    file: "builtins.md",
    group: "Reference",
  },
  {
    slug: "memory-and-arenas",
    nav: "Memory and arenas",
    title: "Memory and arenas",
    description:
      "Why Bhailang uses arenas, how the bump allocator works, and how jagah bhai keeps temporary memory safe.",
    file: "memory-and-arenas.md",
    group: "Reference",
  },
  {
    slug: "structs",
    nav: "Value structs",
    title: "Value structs",
    description:
      "Inline dhancha bhai structs, compact field layout, value-copy semantics, and methods with khud.",
    file: "structs.md",
    group: "Reference",
  },
  {
    slug: "protocols",
    nav: "Protocols",
    title: "Protocols",
    description:
      "Nominal niyam bhai contracts, explicit struct implementation, and O(1) inline dispatch.",
    file: "protocols.md",
    group: "Reference",
  },
  {
    slug: "modules",
    nav: "Modules",
    title: "Modules & standard library",
    description:
      "Explicit mangao bhai imports, embedded io and paath modules, and result structs.",
    file: "modules.md",
    group: "Reference",
  },
  {
    slug: "best-practices",
    nav: "Best practices",
    title: "Best practices",
    description:
      "Memory-use recommendations for structs, protocols, strings, and jagah bhai arenas.",
    file: "best-practices.md",
    group: "Reference",
  },
  {
    slug: "examples",
    nav: "Examples",
    title: "Examples cookbook",
    description:
      "Thirteen complete Bhailang programs with source, output, and explanations.",
    file: "examples.md",
    group: "Explore",
  },
  {
    slug: "compiler-internals",
    nav: "Compiler internals",
    title: "Compiler internals",
    description:
      "How bhaic tokenizes, parses, emits x86-64 assembly, and links static executables.",
    file: "compiler-internals.md",
    group: "Explore",
  },
  {
    slug: "testing-and-troubleshooting",
    nav: "Testing & troubleshooting",
    title: "Testing and troubleshooting",
    description:
      "Run the test suite, read compiler and runtime errors, and debug generated Bhailang programs.",
    file: "testing-and-troubleshooting.md",
    group: "Explore",
  },
  {
    slug: "manpage",
    nav: "Man page",
    title: "bhaic(1) manual page",
    description:
      "The bhaic(1) manual page: synopsis, options, language overview, built-ins, examples, and files.",
    file: null,
    group: "Reference",
  },
];

const groups = ["Learn", "Reference", "Explore"];

function escapeHtml(value) {
  return value
    .replaceAll("&", "&amp;")
    .replaceAll("<", "&lt;")
    .replaceAll(">", "&gt;")
    .replaceAll('"', "&quot;");
}

function stripTags(value) {
  return value
    .replace(/<[^>]*>/g, "")
    .replace(/&amp;/g, "&")
    .replace(/&lt;/g, "<")
    .replace(/&gt;/g, ">")
    .replace(/&quot;/g, '"')
    .replace(/&#39;/g, "'")
    .trim();
}

// Replace `<!-- include:path/to/file -->` with a fenced code block containing
// that file's contents. Used so the grammar page is generated from the
// canonical grammar file instead of a hand-maintained copy.
function expandIncludes(markdown) {
  return markdown.replace(
    /<!--\s*include:([^\s]+)\s*-->/g,
    (_match, relPath) => {
      const filePath = path.join(root, relPath);
      const text = fs.readFileSync(filePath, "utf8").replace(/\s+$/, "");
      const lang = path.extname(relPath).slice(1) || "text";
      return "```" + lang + "\n" + text + "\n```";
    }
  );
}

function rewriteLinks(html) {
  return html
    .replace(/href="([^"]+?)\.md(#[^"]*)?"/g, 'href="$1.html$2"')
    .replace(
      /<a href="(https?:\/\/[^"]+)"/g,
      '<a href="$1" target="_blank" rel="noopener noreferrer"'
    )
    .replace(/<table>/g, '<div class="table-wrap"><table>')
    .replace(/<\/table>/g, "</table></div>");
}

function extractToc(html) {
  const headings = [];
  const re = /<h([23])\b[^>]*id="([^"]+)"[^>]*>([\s\S]*?)<\/h\1>/g;
  let match;
  while ((match = re.exec(html)) !== null) {
    headings.push({
      level: Number(match[1]),
      id: match[2],
      text: stripTags(match[3]),
    });
  }
  return headings;
}

function renderToc(headings) {
  if (headings.length < 3) return "";
  const items = headings
    .map(
      (h) =>
        `<li class="toc-level-${h.level}"><a href="#${h.id}">${escapeHtml(
          h.text
        )}</a></li>`
    )
    .join("\n");
  return `<nav class="page-toc" aria-label="On this page">
  <p class="toc-title">On this page</p>
  <ul>${items}</ul>
</nav>`;
}

function renderNav(activeSlug) {
  return groups
    .map((group) => {
      const links = pages
        .filter((page) => page.group === group)
        .map((page) => {
          const current =
            page.slug === activeSlug ? ' aria-current="page"' : "";
          return `<a href="${page.slug}.html" data-nav-link${current}><span>${escapeHtml(
            page.nav
          )}</span></a>`;
        })
        .join("\n");
      return `<div class="nav-group" data-nav-group>
  <p class="nav-label">${group}</p>
  ${links}
</div>`;
    })
    .join("\n");
}

function pageHref(page) {
  return `${page.slug}.html`;
}

function renderPrevNext(slug) {
  const index = pages.findIndex((page) => page.slug === slug);
  if (index < 0) return "";
  const prev = pages[index - 1];
  const next = pages[index + 1];
  const parts = [];
  if (prev) {
    parts.push(
      `<a class="page-nav-link prev" href="${pageHref(prev)}"><span>Previous</span><strong>← ${escapeHtml(
        prev.nav
      )}</strong></a>`
    );
  } else {
    parts.push("<span></span>");
  }
  if (next) {
    parts.push(
      `<a class="page-nav-link next" href="${pageHref(next)}"><span>Next</span><strong>${escapeHtml(
        next.nav
      )} →</strong></a>`
    );
  }
  return `<nav class="page-nav" aria-label="Previous and next pages">${parts.join(
    "\n"
  )}</nav>`;
}

function editLink(page) {
  const file = page.file ?? "man/bhaic.1";
  const base = page.file ? "docs/src" : "";
  return `${SITE.repo}/edit/${SITE.branch}/${base ? base + "/" : ""}${file}`;
}

function renderPage({ page, content, toc = "" }) {
  const isHome = page.slug === "index";
  const title = isHome
    ? page.title
    : `${page.title} · ${SITE.title} docs`;
  const canonical = isHome
    ? SITE.url
    : `${SITE.url}${page.slug}.html`;
  return `<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>${escapeHtml(title)}</title>
  <meta name="description" content="${escapeHtml(page.description)}">
  <link rel="canonical" href="${canonical}">
  <meta property="og:type" content="website">
  <meta property="og:title" content="${escapeHtml(title)}">
  <meta property="og:description" content="${escapeHtml(page.description)}">
  <meta property="og:url" content="${canonical}">
  <meta name="twitter:card" content="summary">
  <link rel="stylesheet" href="assets/style.css">
  <link rel="icon" href="data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'%3E%3Crect width='64' height='64' rx='14' fill='%23c2410c'/%3E%3Ctext x='32' y='43' font-family='monospace' font-size='30' font-weight='700' text-anchor='middle' fill='white'%3E%E0%A4%AD%3C/text%3E%3C/svg%3E">
  <script>(function(){try{var t=localStorage.getItem("bhailang-theme");if(t)document.documentElement.dataset.theme=t}catch(e){}})();</script>
</head>
<body>
  <a class="skip-link" href="#main">Skip to content</a>
  <header class="topbar">
    <button class="icon-button menu-toggle" id="menu-toggle" aria-label="Open navigation" aria-expanded="false" aria-controls="sidebar">
      <span aria-hidden="true">☰</span>
    </button>
    <a class="brand" href="index.html">
      <span class="brand-mark" aria-hidden="true">भ</span>
      <span class="brand-text">Bhailang <span class="brand-sub">docs</span></span>
    </a>
    <div class="topbar-spacer"></div>
    <a class="topbar-link" href="${SITE.repo}" target="_blank" rel="noopener noreferrer">GitHub ↗</a>
    <button class="icon-button theme-toggle" id="theme-toggle" aria-label="Toggle color theme">
      <span class="theme-icon-light" aria-hidden="true">☀</span>
      <span class="theme-icon-dark" aria-hidden="true">☾</span>
    </button>
  </header>

  <div class="shell">
    <aside class="sidebar" id="sidebar">
      <div class="sidebar-inner">
        <label class="search">
          <span class="sr-only">Filter pages</span>
          <input id="nav-filter" type="search" placeholder="Filter pages…" autocomplete="off">
        </label>
        <nav class="site-nav" aria-label="Documentation">
          ${renderNav(page.slug)}
        </nav>
        <div class="sidebar-footer">
          <p class="sidebar-meta">Linux x86-64 · pure assembly</p>
          <p class="sidebar-meta"><a href="manpage.html">bhaic(1)</a> · <a href="${SITE.repo}/releases" target="_blank" rel="noopener noreferrer">Releases</a></p>
        </div>
      </div>
    </aside>
    <div class="nav-scrim" id="nav-scrim" hidden></div>

    <main class="content" id="main">
      <article class="prose${isHome ? " prose-home" : ""}">
        ${toc}
        ${content}
        <footer class="page-footer">
          <a class="edit-link" href="${editLink(page)}" target="_blank" rel="noopener noreferrer">Edit this page on GitHub ↗</a>
        </footer>
      </article>
      ${renderPrevNext(page.slug)}
      <footer class="site-footer">
        <p>Bhailang is an experimental language and compiler. Documentation is generated from <code>docs/src</code>.</p>
        <p><a href="${SITE.repo}" target="_blank" rel="noopener noreferrer">Source</a> · <a href="${SITE.repo}/issues" target="_blank" rel="noopener noreferrer">Issues</a> · <a href="manpage.html">Manual</a></p>
      </footer>
    </main>
  </div>

  <script src="assets/app.js"></script>
</body>
</html>
`;
}

function buildManpage() {
  try {
    const text = execSync("groff -mandoc -Tutf8 man/bhaic.1 | col -bx", {
      cwd: root,
      encoding: "utf8",
      maxBuffer: 4 * 1024 * 1024,
    });
    return `<p class="muted">Rendered from <code>man/bhaic.1</code>. Install it with <code>sudo make install</code>, then run <code>man bhaic</code>. You can also <a href="${SITE.repo}/blob/${SITE.branch}/man/bhaic.1">view the roff source</a>.</p>
<pre class="manpage">${escapeHtml(text)}</pre>`;
  } catch (error) {
    return `<p class="callout warning">The man page could not be rendered because <code>groff</code> is not available. Read the <a href="${SITE.repo}/blob/${SITE.branch}/man/bhaic.1">roff source on GitHub</a>.</p>`;
  }
}

function main() {
  fs.mkdirSync(outDir, { recursive: true });
  fs.writeFileSync(path.join(outDir, ".nojekyll"), "");

  const rendered = new Map();

  for (const page of pages) {
    if (page.slug === "manpage") {
      rendered.set(page.slug, { page, html: buildManpage() });
      continue;
    }
    const markdown = expandIncludes(
      fs.readFileSync(path.join(srcDir, page.file), "utf8")
    );
    const html = rewriteLinks(marked.parse(markdown));
    rendered.set(page.slug, { page, html });
  }

  for (const page of pages) {
    const { html } = rendered.get(page.slug);
    const toc = page.slug === "index" || page.slug === "manpage"
      ? ""
      : renderToc(extractToc(html));
    const output = renderPage({ page, content: html, toc });
    const fileName = page.slug === "index" ? "index.html" : `${page.slug}.html`;
    fs.writeFileSync(path.join(outDir, fileName), output);
    console.log(`wrote docs/${fileName}`);
  }

  const notFound = renderPage({
    page: {
      slug: "404",
      nav: "Not found",
      title: "Page not found",
      description: "The page you were looking for does not exist.",
      file: "index.md",
      group: "Learn",
    },
    content: `<h1>Page not found</h1>
<p>The page you were looking for does not exist. Try one of these:</p>
<ul>
  <li><a href="index.html">Documentation home</a></li>
  <li><a href="getting-started.html">Getting started</a></li>
  <li><a href="language-reference.html">Language reference</a></li>
  <li><a href="examples.html">Examples</a></li>
</ul>`,
  });
  fs.writeFileSync(path.join(outDir, "404.html"), notFound);
  console.log("wrote docs/404.html");
}

main();
