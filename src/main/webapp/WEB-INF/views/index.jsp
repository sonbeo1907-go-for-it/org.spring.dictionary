<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Từ điển Anh – Việt</title>
  <style>
    body { font-family: Arial; margin: 40px; }
    input, button { padding: 8px; }
  </style>
</head>
<body>
<h2>Tra từ điển Anh – Việt</h2>
<form action="lookup" method="post">
  <label>Nhập từ tiếng Anh:</label><br/>
  <input type="text" name="word" required placeholder="vd: hello"/>
  <button type="submit">Tra cứu</button>
</form>
</body>
</html>