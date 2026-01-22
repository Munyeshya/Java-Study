<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>GymGear | Contact</title>
  <link rel="stylesheet" href="<%= request.getContextPath() %>/assets/css/site.css">
</head>
<body>

  <jsp:include page="/WEB-INF/components/header.jspf" />

  <main class="container" style="padding: 26px 0;">
    <h1 style="margin:0 0 10px;">Contact</h1>
    <p style="color: var(--muted); margin:0 0 14px;">Send us a message and we’ll reply fast.</p>

    <form method="post" action="#" style="max-width: 520px;">
      <div style="display:grid; gap:10px;">
        <input name="name" placeholder="Name" required style="height:42px; border-radius:14px; border:1px solid var(--border); background: var(--panel); color: var(--text); padding: 0 12px;">
        <input name="email" placeholder="Email" type="email" required style="height:42px; border-radius:14px; border:1px solid var(--border); background: var(--panel); color: var(--text); padding: 0 12px;">
        <textarea name="message" placeholder="Message" required rows="5" style="border-radius:14px; border:1px solid var(--border); background: var(--panel); color: var(--text); padding: 12px;"></textarea>
        <button class="btn" type="submit">Send</button>
      </div>
    </form>
  </main>

  <jsp:include page="/WEB-INF/components/footer.jspf" />

  <script src="<%= request.getContextPath() %>/assets/js/site.js"></script>
</body>
</html>
