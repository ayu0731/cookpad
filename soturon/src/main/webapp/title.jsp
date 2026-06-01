<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String name = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <link rel="icon" href="title.png">
    <title>Chuka Life</title>
    <link rel="stylesheet" type="text/css" href="title.css?v=4">
</head>
<body>

<div class="container">
    <div class="left">
        <img src="title.png" alt="Logo">
    </div>

    <div class="right">
        <div class="login-box">
            <p>アカウント ログイン</p>

            <form action="login" method="post">
                <label for="user_id">ユーザーID</label>
                <input type="text" id="user_id" name="user_id">

                <label for="pass">パスワード</label>
                <input type="password" id="pass" name="pass">

                <input type="submit" value="ログイン">
            </form>

            <form action="sinki_login.jsp" method="post">
                <input type="submit" value="新規登録">
            </form>

            <c:if test="${not empty errorMsg}">
                <p class="error">${errorMsg}</p>
            </c:if>
        </div>
    </div>
</div>

</body>
</html>
