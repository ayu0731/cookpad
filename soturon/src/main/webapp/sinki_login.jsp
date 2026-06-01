<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%
    String name = (String) session.getAttribute("username");
    String user_id = (String) session.getAttribute("reg_user_id");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>新規登録</title>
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

form {
    max-width: 400px;
    margin: 0 auto;
    display: flex;
    flex-direction: column;
    gap: 15px;
}

input[type="text"],
input[type="password"],
input[type="tel"] {
    padding: 10px;
    font-size: 1rem;
    border: 1px solid #ddd;
    border-radius: 10px;
    width: 100%;
    box-sizing: border-box;
}

input[type="submit"] {
    background: linear-gradient(135deg, #f67280, #f8b195);
    color: white;
    border: none;
    border-radius: 25px;
    padding: 10px;
    font-size: 1rem;
    font-weight: bold;
    cursor: pointer;
    transition: all 0.3s ease;
}

input[type="submit"]:hover {
    background: linear-gradient(135deg, #f06292, #fbc2eb);
    transform: translateY(-2px);
    box-shadow: 0 6px 10px rgba(0, 0, 0, 0.15);
}


.button{
margin-top: 50px;}
</style>
</head>
<body>

<h1>新規登録</h1>

<form action="sinki_kakunin" method="post">
    <input type="text" name="user_id" placeholder="ログインID" value="<%= user_id != null ? user_id : "" %>" required>
    <input type="password" name="pass" placeholder="パスワード:半角英数字" required>
    <input type="text" name="name" placeholder="情報太郎" value="<%= name != null ? name : "" %>" required>
    <input type="submit" value="次へ">
</form>
<div class = "button">
<form action="title.jsp" method="post">
    <input type="submit" value="戻る">
</form>
</div>

</body>
</html>
