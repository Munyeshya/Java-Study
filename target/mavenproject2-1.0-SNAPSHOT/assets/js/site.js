(function () {
  const root = document.documentElement;

  // Theme init
  const saved = localStorage.getItem("theme");
  if (saved === "light") root.classList.add("light");
  if (saved === "dark") root.classList.remove("light");
  if (!saved) {
    // default: follow system
    const prefersLight = window.matchMedia && window.matchMedia("(prefers-color-scheme: light)").matches;
    if (prefersLight) root.classList.add("light");
  }

  // Theme toggle
  const toggleBtn = document.getElementById("themeToggle");
  if (toggleBtn) {
    toggleBtn.addEventListener("click", () => {
      const isLight = root.classList.toggle("light");
      localStorage.setItem("theme", isLight ? "light" : "dark");
    });
  }

  // Mobile menu
  const drawer = document.getElementById("mobileDrawer");
  const openBtn = document.getElementById("mobileMenuBtn");
  const closeBtn = document.getElementById("mobileCloseBtn");

  function openDrawer() {
    if (!drawer) return;
    drawer.classList.add("open");
    drawer.setAttribute("aria-hidden", "false");
    if (openBtn) openBtn.setAttribute("aria-expanded", "true");
  }
  function closeDrawer() {
    if (!drawer) return;
    drawer.classList.remove("open");
    drawer.setAttribute("aria-hidden", "true");
    if (openBtn) openBtn.setAttribute("aria-expanded", "false");
  }

  if (openBtn) openBtn.addEventListener("click", openDrawer);
  if (closeBtn) closeBtn.addEventListener("click", closeDrawer);
  if (drawer) drawer.addEventListener("click", (e) => {
    if (e.target === drawer) closeDrawer();
  });

  // Cart badge placeholder (later you’ll replace with session/db)
  const cartCount = document.getElementById("cartCount");
  if (cartCount) {
    const count = Number(localStorage.getItem("cartCount") || "0");
    cartCount.textContent = count;
  }
})();
