(function () {
  const root = document.documentElement;

  function isLight() {
    return root.classList.contains("light");
  }

  function applyTheme(theme) {
    if (theme === "light") root.classList.add("light");
    else root.classList.remove("light");
    localStorage.setItem("theme", theme);
    syncThemeUI();
  }

  function initTheme() {
    const saved = localStorage.getItem("theme");
    if (saved === "light" || saved === "dark") {
      applyTheme(saved);
      return;
    }

    // default: follow system
    const prefersLight =
      window.matchMedia &&
      window.matchMedia("(prefers-color-scheme: light)").matches;

    applyTheme(prefersLight ? "light" : "dark");
  }

  function toggleTheme() {
    applyTheme(isLight() ? "dark" : "light");
  }

  function syncThemeUI() {
    // Update label inside drawer
    const label = document.getElementById("themeLabel");
    if (label) label.textContent = isLight() ? "Light" : "Dark";

    // Update desktop button icon
    const iconDesktop = document.querySelector("#themeToggle .icon");
    if (iconDesktop) iconDesktop.textContent = isLight() ? "☀" : "☾";
  }

  // ===== Drawer =====
  const drawer = () => document.getElementById("mobileDrawer");
  const openBtn = () => document.getElementById("mobileMenuBtn");
  const closeBtn = () => document.getElementById("mobileCloseBtn");

  function openDrawer() {
    const d = drawer();
    const b = openBtn();
    if (!d) return;

    d.classList.add("open");
    d.setAttribute("aria-hidden", "false");
    if (b) b.setAttribute("aria-expanded", "true");
    document.body.style.overflow = "hidden";
  }

  function closeDrawer() {
    const d = drawer();
    const b = openBtn();
    if (!d) return;

    d.classList.remove("open");
    d.setAttribute("aria-hidden", "true");
    if (b) b.setAttribute("aria-expanded", "false");
    document.body.style.overflow = "";
  }

  // ===== Cart badge placeholder =====
  function syncCartCount() {
    const count = Number(localStorage.getItem("cartCount") || "0");

    const cartCount = document.getElementById("cartCount");
    if (cartCount) cartCount.textContent = count;

    const cartCountMobile = document.getElementById("cartCountMobile");
    if (cartCountMobile) cartCountMobile.textContent = count;
  }

  // ===== Init after DOM is ready =====
  document.addEventListener("DOMContentLoaded", () => {
    initTheme();

    // Desktop theme button
    const btnDesktop = document.getElementById("themeToggle");
    if (btnDesktop) btnDesktop.addEventListener("click", toggleTheme);

    // Mobile theme button (inside drawer)
    const btnMobile = document.getElementById("themeToggleMobile");
    if (btnMobile) btnMobile.addEventListener("click", toggleTheme);

    syncThemeUI();
    syncCartCount();

    // Drawer buttons
    const btnOpen = openBtn();
    if (btnOpen) btnOpen.addEventListener("click", openDrawer);

    const btnClose = closeBtn();
    if (btnClose) btnClose.addEventListener("click", closeDrawer);

    const d = drawer();
    if (d) {
      // Click outside panel closes (full-screen overlay)
      d.addEventListener("click", (e) => {
        if (e.target === d) closeDrawer();
      });

      // Any link click closes
      d.querySelectorAll("a").forEach((a) => {
        a.addEventListener("click", closeDrawer);
      });
    }

    // ESC closes
    document.addEventListener("keydown", (e) => {
      if (e.key === "Escape") closeDrawer();
    });
  });
})();
