<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    String name = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <link rel="icon" href="title.png">
    <title>Cookpad</title>
    <link rel="stylesheet" type="text/css" href="title.css?v=4">
</head>
<body>

<div class="container">
    <div class="left">
        <img src="title.png" alt="Logo">
    </div>

    <div class="right">
        <div class="login-box">
            <p>ACCOUNT LOGIN</p>

            <form action="login" method="post">
                <label for="user_id">User ID</label>
                <input type="text" id="user_id" name="user_id" placeholder="Enter your ID">

                <label for="pass">Password</label>
                <input type="password" id="pass" name="pass" placeholder="Enter your password">

                <input type="submit" value="Login">
            </form>

            <form action="sinki_login.jsp" method="post">
                <input type="submit" value="Sign In">
            </form>

            <c:if test="${not empty errorMsg}">
                <p class="error">${errorMsg}</p>
            </c:if>
        </div>
    </div>
</div>

</body>
</html>
