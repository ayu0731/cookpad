<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% 
    String name = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ログイン</title>
</head>
<body>
<h1>ログイン</h1>
<form action = "login" method = "Post">
<input type = "text" name = "user_id" placeholder = "ユーザーID"><br>
<input type = "text"  name = "pass" placeholder = "パスワード"><br>
<input type = "submit" value = "ログイン"><br>
</form>
<form action = "title.jsp" method = "Post">
<input type = "submit" value = "戻る">
</form>

<c:if test="${not empty errorMsg}">
  <p>${errorMsg}</p>
</c:if>

</body>
</html>