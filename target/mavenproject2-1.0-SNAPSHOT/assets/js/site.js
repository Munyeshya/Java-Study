(function () {
  const root = document.documentElement;

  // ===== Theme init =====
  const saved = localStorage.getItem("theme");
  if (saved === "light") root.classList.add("light");
  if (saved === "dark") root.classList.remove("light");

  if (!saved) {
    // default: follow system
    const prefersLight =
      window.matchMedia &&
      window.matchMedia("(prefers-color-scheme: light)").matches;
    if (prefersLight) root.classList.add("light");
  }

  function setThemeLabel() {
    const label = document.getElementById("themeLabel");
    if (!label) return;
    label.textContent = root.classList.contains("light") ? "Light" : "Dark";
  }

  function toggleTheme() {
    const isLight = root.classList.toggle("light");
    localStorage.setItem("theme", isLight ? "light" : "dark");
    setThemeLabel();
  }

  // Desktop toggle button
  const toggleBtn = document.getElementById("themeToggle");
  if (toggleBtn) toggleBtn.addEventListener("click", toggleTheme);

  // Mobile toggle button (inside drawer)
  const toggleBtnMobile = document.getElementById("themeToggleMobile");
  if (toggleBtnMobile) toggleBtnMobile.addEventListener("click", toggleTheme);

  setThemeLabel();

  // ===== Mobile drawer =====
  const drawer = document.getElementById("mobileDrawer");
  const openBtn = document.getElementById("mobileMenuBtn");
  const closeBtn = document.getElementById("mobileCloseBtn");

  function openDrawer() {
    if (!drawer) return;
    drawer.classList.add("open");
    drawer.setAttribute("aria-hidden", "false");
    if (openBtn) openBtn.setAttribute("aria-expanded", "true");
    document.body.style.overflow = "hidden";
  }

  function closeDrawer() {
    if (!drawer) return;
    drawer.classList.remove("open");
    drawer.setAttribute("aria-hidden", "true");
    if (openBtn) openBtn.setAttribute("aria-expanded", "false");
    document.body.style.overflow = "";
  }

  if (openBtn) openBtn.addEventListener("click", openDrawer);
  if (closeBtn) closeBtn.addEventListener("click", closeDrawer);

  // Close when clicking outside the panel
  if (drawer) {
    drawer.addEventListener("click", (e) => {
      if (e.target === drawer) closeDrawer();
    });

    // Close when clicking any link inside the panel
    const panel = drawer.querySelector(".mobile-panel");
    if (panel) {
      panel.querySelectorAll("a").forEach((a) => {
        a.addEventListener("click", closeDrawer);
      });
    }
  }

  // Close on ESC
  document.addEventListener("keydown", (e) => {
    if (e.key === "Escape" && drawer && drawer.classList.contains("open")) {
      closeDrawer();
    }
  });

  // ===== Cart badge (placeholder until session/db) =====
  const count = Number(localStorage.getItem("cartCount") || "0");

  const cartCount = document.getElementById("cartCount");
  if (cartCount) cartCount.textContent = count;

  const cartCountMobile = document.getElementById("cartCountMobile");
  if (cartCountMobile) cartCountMobile.textContent = count;
})();
(function () {
  const root = document.documentElement;

  // ===== Theme init =====
  const saved = localStorage.getItem("theme");
  if (saved === "light") root.classList.add("light");
  if (saved === "dark") root.classList.remove("light");

  if (!saved) {
    // default: follow system
    const prefersLight =
      window.matchMedia &&
      window.matchMedia("(prefers-color-scheme: light)").matches;
    if (prefersLight) root.classList.add("light");
  }

  function setThemeLabel() {
    const label = document.getElementById("themeLabel");
    if (!label) return;
    label.textContent = root.classList.contains("light") ? "Light" : "Dark";
  }

  function toggleTheme() {
    const isLight = root.classList.toggle("light");
    localStorage.setItem("theme", isLight ? "light" : "dark");
    setThemeLabel();
  }

  // Desktop toggle button
  const toggleBtn = document.getElementById("themeToggle");
  if (toggleBtn) toggleBtn.addEventListener("click", toggleTheme);

  // Mobile toggle button (inside drawer)
  const toggleBtnMobile = document.getElementById("themeToggleMobile");
  if (toggleBtnMobile) toggleBtnMobile.addEventListener("click", toggleTheme);

  setThemeLabel();

  // ===== Mobile drawer =====
  const drawer = document.getElementById("mobileDrawer");
  const openBtn = document.getElementById("mobileMenuBtn");
  const closeBtn = document.getElementById("mobileCloseBtn");

  function openDrawer() {
    if (!drawer) return;
    drawer.classList.add("open");
    drawer.setAttribute("aria-hidden", "false");
    if (openBtn) openBtn.setAttribute("aria-expanded", "true");
    document.body.style.overflow = "hidden";
  }

  function closeDrawer() {
    if (!drawer) return;
    drawer.classList.remove("open");
    drawer.setAttribute("aria-hidden", "true");
    if (openBtn) openBtn.setAttribute("aria-expanded", "false");
    document.body.style.overflow = "";
  }

  if (openBtn) openBtn.addEventListener("click", openDrawer);
  if (closeBtn) closeBtn.addEventListener("click", closeDrawer);

  // Close when clicking outside the panel
  if (drawer) {
    drawer.addEventListener("click", (e) => {
      if (e.target === drawer) closeDrawer();
    });

    // Close when clicking any link inside the panel
    const panel = drawer.querySelector(".mobile-panel");
    if (panel) {
      panel.querySelectorAll("a").forEach((a) => {
        a.addEventListener("click", closeDrawer);
      });
    }
  }

  // Close on ESC
  document.addEventListener("keydown", (e) => {
    if (e.key === "Escape" && drawer && drawer.classList.contains("open")) {
      closeDrawer();
    }
  });

  // ===== Cart badge (placeholder until session/db) =====
  const count = Number(localStorage.getItem("cartCount") || "0");

  const cartCount = document.getElementById("cartCount");
  if (cartCount) cartCount.textContent = count;

  const cartCountMobile = document.getElementById("cartCountMobile");
  if (cartCountMobile) cartCountMobile.textContent = count;
})();
