<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<h1>アカウント変更</h1>

<form action = "account.java" method = "post">
	ユーザーID:<input type = "text" name = "email" value =  "${user_id}"><br>
	パスワード:<input type = "text" name = "pass" value =  "${user_pass}"><br>
	名前:<input type = "text" name = "name" value =  "${user_name}"><br>
	電話番号:<input type = "text" name = "phone" value =  "${user_phone}"><br>
	性別:
	男<input type = "radio" name = "gender" value = "0">
	女<input type = "radio" name = "gender" value = "1"><br>
	<input type = "submit" value = "変更">
</form>


<form action = "mypage.jsp">
	<input type = "submit" value = "戻る">
</form>


</body>
</html>