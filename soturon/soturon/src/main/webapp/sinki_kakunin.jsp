<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page session = "true" %>
<%
  String name = (String) session.getAttribute("username");
  String user_id = (String) session.getAttribute("reg_user_id");
  String phone = (String) session.getAttribute("reg_phone");
  String pass = (String) session.getAttribute("reg_pass");
  String gender = (String) session.getAttribute("reg_gender");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>かくにん</title>
</head>
<body>
<h1>ユーザ登録確認</h1>
ID:<%= user_id %><br>
名前:<%= name %><br>
パスワード:${pass}<br>
電話:<%= phone %><br>
性別:${gender}<br>

<form action = "register" method = "post">
<input type="hidden" name="user_id" value="<%= user_id %>">
  <input type="hidden" name="pass" value="${pass}">
  <input type="hidden" name="name" value="<%= name %>">
  <input type="hidden" name="phone" value="<%= phone %>">
  <input type="hidden" name="gender" value="${gender}">
<input type = "submit" value = "登録する">
</form>

<form action = "sinki_login.jsp" method = "Post">
<input type = "submit" value = "戻る">
</form>

</body>
</html>