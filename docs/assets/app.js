// Small progressive-enhancement script for the Bhailang docs.
// No dependencies. Everything degrades gracefully without JS.

(function () {
  "use strict";

  var root = document.documentElement;
  var STORAGE_KEY = "bhailang-theme";

  // ----- Theme -------------------------------------------------------------
  // The inline <head> script applies the saved theme before paint. This block
  // only wires up the toggle and falls back to the OS preference.

  function currentTheme() {
    var stored = null;
    try {
      stored = localStorage.getItem(STORAGE_KEY);
    } catch (error) {
      stored = null;
    }
    if (stored === "light" || stored === "dark") return stored;
    return window.matchMedia &&
      window.matchMedia("(prefers-color-scheme: dark)").matches
      ? "dark"
      : "light";
  }

  function applyTheme(theme, persist) {
    if (theme === "dark") {
      root.dataset.theme = "dark";
    } else {
      delete root.dataset.theme;
    }
    if (persist) {
      try {
        localStorage.setItem(STORAGE_KEY, theme);
      } catch (error) {
        /* storage may be disabled */
      }
    }
    var toggle = document.getElementById("theme-toggle");
    if (toggle) {
      toggle.setAttribute(
        "aria-label",
        theme === "dark" ? "Switch to light theme" : "Switch to dark theme"
      );
      toggle.setAttribute("title", theme === "dark" ? "Light theme" : "Dark theme");
    }
  }

  applyTheme(currentTheme(), false);

  var themeToggle = document.getElementById("theme-toggle");
  if (themeToggle) {
    themeToggle.addEventListener("click", function () {
      var next = root.dataset.theme === "dark" ? "light" : "dark";
      applyTheme(next, true);
    });
  }

  // Follow the OS setting only while the user has not chosen explicitly.
  if (window.matchMedia) {
    var media = window.matchMedia("(prefers-color-scheme: dark)");
    var onChange = function (event) {
      var stored = null;
      try {
        stored = localStorage.getItem(STORAGE_KEY);
      } catch (error) {
        stored = null;
      }
      if (stored !== "light" && stored !== "dark") {
        applyTheme(event.matches ? "dark" : "light", false);
      }
    };
    if (media.addEventListener) media.addEventListener("change", onChange);
    else if (media.addListener) media.addListener(onChange);
  }

  // ----- Mobile navigation -------------------------------------------------

  var menuToggle = document.getElementById("menu-toggle");
  var sidebar = document.getElementById("sidebar");
  var scrim = document.getElementById("nav-scrim");

  function setMenu(open) {
    if (!sidebar || !menuToggle) return;
    sidebar.classList.toggle("is-open", open);
    menuToggle.setAttribute("aria-expanded", open ? "true" : "false");
    menuToggle.setAttribute(
      "aria-label",
      open ? "Close navigation" : "Open navigation"
    );
    if (scrim) scrim.hidden = !open;
    document.body.style.overflow = open ? "hidden" : "";
  }

  if (menuToggle && sidebar) {
    menuToggle.addEventListener("click", function () {
      setMenu(!sidebar.classList.contains("is-open"));
    });
    if (scrim) {
      scrim.addEventListener("click", function () {
        setMenu(false);
      });
    }
    sidebar.addEventListener("click", function (event) {
      if (event.target.closest("a")) setMenu(false);
    });
    document.addEventListener("keydown", function (event) {
      if (event.key === "Escape") setMenu(false);
    });
  }

  // ----- Sidebar filter ----------------------------------------------------

  var filter = document.getElementById("nav-filter");
  if (filter) {
    var groups = Array.prototype.slice.call(
      document.querySelectorAll("[data-nav-group]")
    );

    filter.addEventListener("input", function () {
      var query = filter.value.trim().toLowerCase();
      groups.forEach(function (group) {
        var links = Array.prototype.slice.call(
          group.querySelectorAll("[data-nav-link]")
        );
        var visible = 0;
        links.forEach(function (link) {
          var text = (link.textContent || "").toLowerCase();
          var match = query === "" || text.indexOf(query) !== -1;
          link.hidden = !match;
          if (match) visible += 1;
        });
        group.classList.toggle("is-hidden", visible === 0);
      });
    });

    // Keyboard shortcut: "/" focuses the filter.
    document.addEventListener("keydown", function (event) {
      if (event.key !== "/" || event.metaKey || event.ctrlKey || event.altKey) {
        return;
      }
      var tag = (event.target.tagName || "").toLowerCase();
      if (tag === "input" || tag === "textarea" || event.target.isContentEditable) {
        return;
      }
      event.preventDefault();
      filter.focus();
      filter.select();
    });
  }

  // ----- Highlight the current section in the page TOC ---------------------

  var tocLinks = Array.prototype.slice.call(
    document.querySelectorAll(".page-toc a[href^='#']")
  );
  if (tocLinks.length && "IntersectionObserver" in window) {
    var byId = new Map();
    tocLinks.forEach(function (link) {
      var id = decodeURIComponent(link.getAttribute("href").slice(1));
      var heading = document.getElementById(id);
      if (heading) byId.set(heading, link);
    });

    var active = null;
    var observer = new IntersectionObserver(
      function (entries) {
        entries.forEach(function (entry) {
          if (!entry.isIntersecting) return;
          var link = byId.get(entry.target);
          if (!link) return;
          if (active) active.classList.remove("is-active");
          link.classList.add("is-active");
          active = link;
        });
      },
      { rootMargin: "-72px 0px -70% 0px", threshold: 0 }
    );

    byId.forEach(function (_link, heading) {
      observer.observe(heading);
    });
  }

  // ----- Copy button on code blocks ---------------------------------------

  Array.prototype.forEach.call(document.querySelectorAll("pre"), function (pre) {
    if (pre.classList.contains("manpage")) return;
    if (!navigator.clipboard) return;

    var button = document.createElement("button");
    button.type = "button";
    button.className = "copy-button";
    button.textContent = "Copy";
    button.setAttribute("aria-label", "Copy code to clipboard");

    button.addEventListener("click", function () {
      var text = pre.innerText;
      navigator.clipboard.writeText(text).then(
        function () {
          button.textContent = "Copied";
          button.classList.add("is-copied");
          window.setTimeout(function () {
            button.textContent = "Copy";
            button.classList.remove("is-copied");
          }, 1600);
        },
        function () {
          button.textContent = "Press ⌘C";
          window.setTimeout(function () {
            button.textContent = "Copy";
          }, 1600);
        }
      );
    });

    pre.appendChild(button);
  });
})();
