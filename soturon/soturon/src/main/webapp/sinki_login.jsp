<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% 
    String name = (String) session.getAttribute("username");
    String email = (String) session.getAttribute("reg_email");
    String phone = (String) session.getAttribute("reg_phone");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>新規登録</title>
</head>
<body>
<h1>新規登録</h1>
<form  action = "sinki_kakunin" method = "Post">
<input type = "email"  name = "email" placeholder = "ログインID(メールアドレス)" value="<%= email != null ? email : "" %>"><br>
<input type = "password"  name = "pass" placeholder = "パスワード:半角英数字"><br>
<input type = "text" name = "name" placeholder = "山田太郎" value="<%= name != null ? name : "" %>"><br>
<input type = "tel" name = "phone" placeholder ="電話番号" value="<%= phone != null ? phone : "" %>"><br>
男<input type = "radio" name = "gender" value = "0">
女<input type = "radio" name = "gender" value = "1"><br>
<input type = "submit" value = "次へ">
</form>
<form action = "title.jsp" method = "Post">
<input type = "submit" value = "戻る">
</form>
</body>
</html>