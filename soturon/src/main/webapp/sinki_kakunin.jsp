<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page session="true" %>
<%
  String name = (String) session.getAttribute("username");
  String user_id = (String) session.getAttribute("reg_user_id");
  String pass = (String) session.getAttribute("reg_pass");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ユーザ登録確認</title>
<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: #fff8f0;
    color: #333;
    margin: 0;
    padding: 20px;
}

h1 {
    text-align: center;
    color: #f67280;
}

p {
    font-size: 1.1rem;
    margin: 5px 0;
    max-width: 400px;
    margin-left: auto;
    margin-right: auto;
}

.form-buttons {
    display: flex;
    gap: 20px;
    justify-content: center;
    margin-top: 30px;
}

.form-buttons input[type="submit"] {
    padding: 10px 20px;
    font-size: 1rem;
    border-radius: 25px;
    border: none;
    background: linear-gradient(135deg, #f67280, #f8b195);
    color: white;
    cursor: pointer;
    transition: all 0.3s ease;
}

.form-buttons input[type="submit"]:hover {
    background: linear-gradient(135deg, #f06292, #fbc2eb);
    transform: translateY(-2px);
    box-shadow: 0 6px 10px rgba(0,0,0,0.15);
}
</style>
</head>
<body>

<h1>ユーザ登録確認</h1>

<p>ID: <%= user_id %></p>
<p>名前: <%= name %></p>
<p>パスワード: <%= pass %></p>

<div class="form-buttons">
  <form action="register" method="post">
      <input type="hidden" name="user_id" value="<%= user_id %>">
      <input type="hidden" name="pass" value="<%= pass %>">
      <input type="hidden" name="name" value="<%= name %>">
      <input type="submit" value="登録する">
  </form>

  <form action="sinki_login.jsp" method="post">
      <input type="submit" value="戻る">
  </form>
</div>

</body>
</html>
