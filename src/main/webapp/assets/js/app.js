(function () {
  const burgerBtn = document.getElementById("burgerBtn");
  const mobileMenu = document.getElementById("mobileMenu");
  const closeMobile = document.getElementById("closeMobile");
  const cartBadge = document.getElementById("cartBadge");

  function openMenu() {
    mobileMenu.classList.add("show");
    mobileMenu.setAttribute("aria-hidden", "false");
    burgerBtn?.setAttribute("aria-expanded", "true");
  }

  function closeMenu() {
    mobileMenu.classList.remove("show");
    mobileMenu.setAttribute("aria-hidden", "true");
    burgerBtn?.setAttribute("aria-expanded", "false");
  }

  burgerBtn?.addEventListener("click", openMenu);
  closeMobile?.addEventListener("click", closeMenu);
  mobileMenu?.addEventListener("click", (e) => {
    if (e.target === mobileMenu) closeMenu();
  });

  // Simple cart counter (demo only) using localStorage
  const CART_KEY = "forgefit_cart_count";
  const getCount = () => parseInt(localStorage.getItem(CART_KEY) || "0", 10);
  const setCount = (n) => localStorage.setItem(CART_KEY, String(n));

  function refreshBadge() {
    const n = getCount();
    if (cartBadge) cartBadge.textContent = String(n);
  }

  document.querySelectorAll("[data-add-to-cart]").forEach((btn) => {
    btn.addEventListener("click", () => {
      const current = getCount();
      setCount(current + 1);
      refreshBadge();
    });
  });

  refreshBadge();
})();
