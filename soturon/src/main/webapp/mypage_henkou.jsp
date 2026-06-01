<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>アカウント変更</title>
<style>
body {
  margin: 0;
  padding-top: 70px;
  font-family: 'Segoe UI', sans-serif;
  background: #fff8f0;
  color: #333;
  font-size: 1.2rem;
}


header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 15px 20px;
  background-color: #f67280;
  color: white;
  position: fixed;
  width: 100%;
  top: 0;
  z-index: 100;
  box-sizing: border-box;
}

.site-title {
  font-size: 1.5em;
  font-weight: bold;
}


nav ul {
  list-style: none;
  margin: 0;
  padding: 0;
  display: flex;
  gap: 15px;
}

nav a {
  color: white;
  text-decoration: none;
  font-weight: 500;
  transition: color 0.3s;
}

nav a:hover {
  color: #fffde7;
}


.container {
  max-width: 600px;
  margin: 50px auto 20px auto;
  background: #fff;
  padding: 30px;
  border-radius: 15px;
  box-shadow: 0 4px 10px rgba(0,0,0,0.1);
}


h1 {
  text-align: center;
  color: #f67280;
  margin-bottom: 30px;
}


form {
  display: flex;
  flex-direction: column;
  gap: 15px;
}

input[type="text"], input[type="password"], input[type="email"] {
  padding: 10px;
  font-size: 1rem;
  border: 1px solid #ddd;
  border-radius: 10px;
  width: 100%;
  box-sizing: border-box;
}

input[type="submit"], button {
  background: linear-gradient(135deg, #f67280, #f8b195);
  color: white;
  border: none;
  border-radius: 25px;
  padding: 12px;
  font-size: 1rem;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
}

input[type="submit"]:hover, button:hover {
  background: linear-gradient(135deg, #f06292, #fbc2eb);
  transform: translateY(-2px);
  box-shadow: 0 6px 10px rgba(0,0,0,0.15);
}


input[type="radio"] {
  margin-left: 10px;
}


.back-btn {
  text-align: center;
  margin-top: 20px;
}

@media (max-width: 600px) {
  .container {
    margin: 100px 10px 20px 10px;
    padding: 20px;
  }
}



</style>
<header>
  <div class="site-title">Chuka Life</div>
  <nav>
    <ul>
      <li><a href="main.jsp">ホーム</a></li>
      <li><a href="mypage.jsp">マイページ</a></li>
      <li><a href="title.jsp">ログアウト</a></li>
    </ul>
  </nav>
</header>
</head>
<body>


<div class="container">
<h1>アカウント変更</h1>

<form action="account.java" method="post">
  <label>ユーザーID:</label>
  <input type="text" name="user_id" value="${user_id}" required>
  
  <label>パスワード:</label>
  <input type="text" name="pass" value="${user_pass}" required>
  
  <label>名前:</label>
  <input type="text" name="name" value="${user_name}" required>
  

  <input type="submit" value="変更">
</form>

<div class="back-btn">
  <form action="mypage.jsp">
    <input type="submit" value="戻る">
  </form>
</div>
</div>

</body>
</html>
