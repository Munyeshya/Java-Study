<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>GymGear | Home</title>
  <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/site.css">
</head>
<body>

  <jsp:include page="/WEB-INF/components/header.jspf" />

  <main class="container hero">
    <section class="hero-card">
      <div class="hero-grid">
        <div>
          <h1>Premium Gym Equipment for Powerful Training</h1>
          <p>
            Discover modern, durable equipment designed for performance — from adjustable dumbbells to racks,
            benches, and cardio essentials.
          </p>

          <div class="pills">
            <span class="pill">Fast delivery</span>
            <span class="pill">Premium quality</span>
            <span class="pill">Warranty included</span>
            <span class="pill">Modern designs</span>
          </div>

          <div style="margin-top:16px; display:flex; gap:10px; flex-wrap:wrap;">
            <a class="btn" href="<%= request.getContextPath() %>/shop/index.jsp">Shop Now</a>
            <a class="btn btn-ghost" href="<%= request.getContextPath() %>/contact.jsp">Contact Us</a>
          </div>
        </div>

        <div class="feature-card">
          <strong>Featured Categories</strong>
          <span>Strength • Cardio • Accessories • Recovery</span>

          <div style="height:12px;"></div>

          <strong>Hot Deal</strong>
          <span>Adjustable Dumbbells — limited stock</span>

          <div style="height:14px;"></div>

          <a class="btn w-full" href="<%= request.getContextPath() %>/shop/index.jsp">View Deals</a>
        </div>
      </div>
    </section>
  </main>

  <jsp:include page="/WEB-INF/components/footer.jspf" />

  <script src="<%= request.getContextPath() %>/assets/js/site.js"></script>
</body>
</html>
