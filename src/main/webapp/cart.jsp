<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>GymGear | Cart</title>
  <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/site.css">
</head>
<body>

  <jsp:include page="/WEB-INF/components/header.jspf" />

  <main class="container" style="padding: 26px 0;">
    <h1 style="margin:0 0 10px;">Cart</h1>
    <p style="color: var(--muted); margin:0;">Cart items will appear here (next step: session-based cart).</p>
  </main>

  <jsp:include page="/WEB-INF/components/footer.jspf" />

  <script src="<%= request.getContextPath() %>/assets/js/site.js"></script>
</body>
</html>
