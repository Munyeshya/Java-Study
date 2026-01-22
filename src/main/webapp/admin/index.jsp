<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>ForgeFit — Premium Gym Equipment</title>

  <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/style.css">
</head>
<body>

  <!-- Background ambient layers -->
  <div class="bg-ambient">
    <div class="blob b1"></div>
    <div class="blob b2"></div>
    <div class="noise"></div>
  </div>

  <!-- Header -->
  <header class="header" id="siteHeader">
    <div class="container header-inner">
      <a class="brand" href="<%= request.getContextPath() %>/shop/index.jsp">
        <span class="brand-mark">FF</span>
        <span class="brand-name">ForgeFit</span>
      </a>

      <nav class="nav" aria-label="Primary navigation">
        <a class="nav-link active" href="<%= request.getContextPath() %>/shop/index.jsp">Home</a>
        <a class="nav-link" href="#shop">Shop</a>
        <a class="nav-link" href="#contact">Contact</a>
      </nav>

      <div class="header-actions">
        <a class="btn btn-ghost" href="<%= request.getContextPath() %>/Login.jsp">Login</a>

        <a class="cart" href="<%= request.getContextPath() %>/shop/cart.jsp" aria-label="Cart">
          <span class="cart-ic" aria-hidden="true">
            <!-- simple cart icon -->
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none">
              <path d="M7 18c-1.1 0-1.99.9-1.99 2S5.9 22 7 22s2-.9 2-2-.9-2-2-2Zm10 0c-1.1 0-1.99.9-1.99 2S15.9 22 17 22s2-.9 2-2-.9-2-2-2ZM6.2 6h14.5l-1.35 7.2a2 2 0 0 1-1.97 1.63H8.1a2 2 0 0 1-1.96-1.6L4.3 2H2" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round"/>
            </svg>
          </span>
          <span class="badge" id="cartBadge">0</span>
        </a>

        <button class="burger" id="burgerBtn" aria-label="Open menu" aria-expanded="false">
          <span></span><span></span><span></span>
        </button>
      </div>
    </div>

    <!-- Mobile menu -->
    <div class="mobile" id="mobileMenu" aria-hidden="true">
      <div class="mobile-card">
        <div class="mobile-top">
          <span class="mobile-title">Menu</span>
          <button class="xbtn" id="closeMobile" aria-label="Close menu">×</button>
        </div>
        <a class="mobile-link" href="<%= request.getContextPath() %>/shop/index.jsp">Home</a>
        <a class="mobile-link" href="#shop">Shop</a>
        <a class="mobile-link" href="#contact">Contact</a>
        <div class="mobile-actions">
          <a class="btn btn-ghost wfull" href="<%= request.getContextPath() %>/Login.jsp">Login</a>
          <a class="btn btn-primary wfull" href="<%= request.getContextPath() %>/shop/cart.jsp">View Cart</a>
        </div>
      </div>
    </div>
  </header>

  <!-- Hero -->
  <main class="main">
    <section class="hero">
      <div class="container hero-grid">
        <div class="hero-left">
          <div class="pill">Premium • Durable • Performance</div>
          <h1 class="hero-title">Build your home gym like a pro.</h1>
          <p class="hero-sub">
            ForgeFit delivers high-performance gym equipment with modern design, clean finishes,
            and serious durability — built for results.
          </p>
          <div class="hero-cta">
            <a class="btn btn-primary" href="#shop">Shop Equipment</a>
            <a class="btn btn-ghost" href="#featured">Featured Picks</a>
          </div>

          <div class="stats">
            <div class="stat">
              <div class="stat-top">4.9/5</div>
              <div class="stat-bot">Customer rating</div>
            </div>
            <div class="stat">
              <div class="stat-top">48h</div>
              <div class="stat-bot">Fast delivery</div>
            </div>
            <div class="stat">
              <div class="stat-top">2yr</div>
              <div class="stat-bot">Warranty</div>
            </div>
          </div>
        </div>

        <div class="hero-right">
          <div class="hero-card">
            <div class="hero-card-top">
              <span class="dot"></span><span class="dot"></span><span class="dot"></span>
            </div>
            <div class="hero-media">
              <div class="ring"></div>
              <div class="product-silhouette">
                <div class="plate p1"></div>
                <div class="plate p2"></div>
                <div class="bar"></div>
              </div>
            </div>
            <div class="hero-card-bottom">
              <div>
                <div class="mini-title">Power Rack Pro</div>
                <div class="mini-sub">Stability + safety</div>
              </div>
              <button class="mini-btn" data-add-to-cart="Power Rack Pro">Add</button>
            </div>
          </div>
        </div>
      </div>
    </section>

    <!-- Categories -->
    <section class="section" id="shop">
      <div class="container">
        <div class="section-head">
          <h2>Shop by Category</h2>
          <p>Everything you need to train harder — at home or in the studio.</p>
        </div>

        <div class="grid-3">
          <a class="cat" href="#featured">
            <div class="cat-ic">🏋️</div>
            <div class="cat-title">Strength</div>
            <div class="cat-sub">Racks, benches, bars</div>
          </a>
          <a class="cat" href="#featured">
            <div class="cat-ic">🚴</div>
            <div class="cat-title">Cardio</div>
            <div class="cat-sub">Bikes, rowers, treadmills</div>
          </a>
          <a class="cat" href="#featured">
            <div class="cat-ic">🧘</div>
            <div class="cat-title">Recovery</div>
            <div class="cat-sub">Mats, foam rollers</div>
          </a>
        </div>
      </div>
    </section>

    <!-- Featured -->
    <section class="section" id="featured">
      <div class="container">
        <div class="section-head">
          <h2>Featured Equipment</h2>
          <p>Hand-picked favorites with premium build quality.</p>
        </div>

        <div class="grid-4">
          <article class="card">
            <div class="card-img">
              <div class="tag">Best seller</div>
              <div class="mock-img"></div>
            </div>
            <div class="card-body">
              <div class="card-title">Adjustable Dumbbells</div>
              <div class="card-sub">5–40kg • Quick-switch</div>
              <div class="card-row">
                <div class="price">$249</div>
                <button class="btn btn-mini" data-add-to-cart="Adjustable Dumbbells">Add</button>
              </div>
            </div>
          </article>

          <article class="card">
            <div class="card-img">
              <div class="tag ghost">New</div>
              <div class="mock-img"></div>
            </div>
            <div class="card-body">
              <div class="card-title">Power Rack Pro</div>
              <div class="card-sub">Stable • Safe • Heavy-duty</div>
              <div class="card-row">
                <div class="price">$699</div>
                <button class="btn btn-mini" data-add-to-cart="Power Rack Pro">Add</button>
              </div>
            </div>
          </article>

          <article class="card">
            <div class="card-img">
              <div class="tag ghost">Top rated</div>
              <div class="mock-img"></div>
            </div>
            <div class="card-body">
              <div class="card-title">Smart Spin Bike</div>
              <div class="card-sub">Smooth drive • Quiet</div>
              <div class="card-row">
                <div class="price">$499</div>
                <button class="btn btn-mini" data-add-to-cart="Smart Spin Bike">Add</button>
              </div>
            </div>
          </article>

          <article class="card">
            <div class="card-img">
              <div class="tag ghost">Limited</div>
              <div class="mock-img"></div>
            </div>
            <div class="card-body">
              <div class="card-title">Recovery Kit</div>
              <div class="card-sub">Roller • Bands • Mat</div>
              <div class="card-row">
                <div class="price">$89</div>
                <button class="btn btn-mini" data-add-to-cart="Recovery Kit">Add</button>
              </div>
            </div>
          </article>
        </div>
      </div>
    </section>

    <!-- Contact -->
    <section class="section" id="contact">
      <div class="container">
        <div class="section-head">
          <h2>Contact</h2>
          <p>Ask about products, delivery, or bulk orders.</p>
        </div>

        <div class="contact">
          <form class="form" onsubmit="return false;">
            <label>Name</label>
            <input type="text" placeholder="Your name">

            <label>Email</label>
            <input type="email" placeholder="you@example.com">

            <label>Message</label>
            <textarea rows="4" placeholder="Tell us what you need..."></textarea>

            <button class="btn btn-primary" type="button">Send</button>
          </form>

          <div class="contact-card">
            <div class="contact-title">ForgeFit Store</div>
            <div class="contact-sub">Premium gym equipment for serious training.</div>
            <div class="contact-list">
              <div><span>Support:</span> support@forgefit.com</div>
              <div><span>Phone:</span> +250 7xx xxx xxx</div>
              <div><span>Hours:</span> Mon–Sat, 8:00–18:00</div>
            </div>
            <div class="contact-note">Tip: connect this later to your real email/DB.</div>
          </div>
        </div>
      </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
      <div class="container footer-inner">
        <div class="foot-left">
          <div class="brand brand-foot">
            <span class="brand-mark">FF</span>
            <span class="brand-name">ForgeFit</span>
          </div>
          <p class="muted">Premium equipment. Clean design. Built to last.</p>
        </div>
        <div class="foot-right">
          <a href="#shop">Shop</a>
          <a href="#contact">Contact</a>
          <a href="<%= request.getContextPath() %>/Login.jsp">Login</a>
        </div>
      </div>
    </footer>
  </main>

  <script src="<%= request.getContextPath() %>/assets/js/app.js"></script>
</body>
</html>
