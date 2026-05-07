<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
  <title>Kết quả tra cứu</title>
</head>
<body>
<h2>Kết quả</h2>
<%-- Nếu tìm thấy, meaning sẽ có giá trị --%>
<c:if test="${not empty meaning}">
  <p>Từ <strong>${word}</strong> nghĩa là: <strong>${meaning}</strong></p>
</c:if>
<%-- Nếu không tìm thấy --%>
<c:if test="${not empty message}">
  <p>${message}</p>
</c:if>
<br/>
<a href="/">Tra từ khác</a>
</body>
</html>