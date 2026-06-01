<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>マイページ</title>
<style>
/* 全体 */
body {
  margin: 0;
  padding-top: 70px;
  font-family: 'Segoe UI', sans-serif;
  background: #fff8f0;
  color: #333;
  font-size: 1.2rem;
  text-align: center;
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
}

header .site-title {
  font-size: 1.5rem;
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

.userinfo {
  background-color: #fff;
  border-radius: 15px;
  padding: 20px;
  max-width: 500px;
  margin: 20px auto;
  text-align: left;
}

.userinfo p {
  margin: 10px 0;
  font-weight: bold;
}

.userinfo img {
  display: block;
  margin: 10px auto;
  width: 150px;
  height: 150px;
  border-radius: 50%;
  object-fit: cover;
}

button,
input[type="submit"] {
  background: linear-gradient(135deg, #f67280, #f8b195);
  color: white;
  border: none;
  border-radius: 25px;
  padding: 10px 20px;
  font-size: 1rem;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
  margin: 5px 0;
  display: inline-block;
}

button:hover,
input[type="submit"]:hover {
  background: linear-gradient(135deg, #f06292, #fbc2eb);
  transform: translateY(-2px);
}

input[type="text"],
input[type="file"] {
  padding: 10px;
  font-size: 1rem;
  border: 1px solid #ddd;
  border-radius: 10px;
  width: calc(100% - 22px);
  margin-bottom: 10px;
  display: block;
}

form {
  background-color: #fff;
  padding: 20px;
  margin: 20px auto;
  max-width: 500px;
  text-align: center;
}


@media (max-width: 600px) {
  .userinfo,
  form {
    width: 90%;
    padding: 15px;
  }

  input[type="text"],
  input[type="file"] {
    width: 100%;
  }
}

.follow-card {
  display: flex;
  align-items: center;
  background: #fff;
  border-radius: 15px;
  padding: 10px;
  margin: 10px auto;
  max-width: 500px;
}

.follow-card img {
  border-radius: 50%;
  margin-right: 10px;
}

.recipe-card {
  text-align: center;
  margin-left: 20px;
  
}

.recipe-card img {
  border-radius: 10px;
}

.like-container {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: 15px;
  max-width: 900px;
  margin: 0 auto;
}

.user-card, .card {
  background: white;
  border-radius: 12px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
  padding: 10px;
  text-align: center;
  transition: transform 0.2s;
  cursor: pointer;
	
}

.user-card img, .card img {
  width: 100%;
  height: 150px;
  object-fit: cover;
  border-radius: 10px;
}

.user-card h3 {
  margin: 10px 0 0 0;
  font-size: 1rem;
  color: #f67280;
}

.card:hover, .user-card:hover {
  transform: translateY(-5px);
}

</style>
</head>
<body>
<div class="container">
    <h1>マイページ</h1>

<div class="userinfo">
    <p>ユーザID: <%= session.getAttribute("user_id") %></p>
    <p>名前: <%= session.getAttribute("name") %></p>
    <p class="section-title">プロフィール写真</p>

<%
String userId = (String) session.getAttribute("user_id");
String photoFile = null;
int follow = 0;

try {
    Class.forName("org.h2.Driver");
    try (Connection conn = DriverManager.getConnection("jdbc:h2:tcp://localhost/~/soturon", "sa", "")) {
        String sql = "SELECT photo, follow FROM USER_ACCOUNT WHERE user_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    photoFile = rs.getString("photo");
                    follow = rs.getInt("follow");
                }
            }
        }
    }
} catch (Exception e) {
    e.printStackTrace();
}

if (photoFile != null && !photoFile.isEmpty()) {
%>
    <img src="images/<%= photoFile %>" alt="<%= session.getAttribute("user_name") %>">
<%
} else {
%>
    <p>写真は登録されていません。</p>
<%
}
%>
    <p>フォロワー数: <%= follow %> 人</p>
</div>

<hr>

<!-- 写真変更フォーム -->
<form action="PhotoUploadServlet" method="post" enctype="multipart/form-data">
    <p class="section-title">写真を変更</p>
    <input type="file" name="photo" accept="image/*" required>
    <input type="submit" value="写真を変更">
</form>

<hr>

<!-- ユーザ情報変更フォーム -->
<form action="mypage_henkou.jsp" method="post">
    <p class="section-title">ユーザ情報を変更</p>
    <input type="hidden" name="user_id" value="<%= session.getAttribute("user_id") %>">
    <input type="hidden" name="user_pass" value="<%= session.getAttribute("user_pass") %>">
    <input type="hidden" name="user_name" value="<%= session.getAttribute("user_name") %>">
    <input type="submit" value="情報を変更">
</form>

<hr>

<h2 class="section-title">👤 いいねしたユーザー</h2>
<div class="like-container">
<%
try {
    Class.forName("org.h2.Driver");
    try (Connection conn = DriverManager.getConnection("jdbc:h2:tcp://localhost/~/soturon", "sa", "")) {

        // いいねしたユーザーを取得
        String sqlUsers = "SELECT DISTINCT u.user_id, u.name, u.photo " +
                          "FROM follow f " +
                          "JOIN user_account u ON f.follow_user_id = u.user_id " +
                          "WHERE f.user_id = ?";
        try (PreparedStatement stmtUsers = conn.prepareStatement(sqlUsers)) {
            stmtUsers.setString(1, userId);
            try (ResultSet rsUsers = stmtUsers.executeQuery()) {
                while (rsUsers.next()) {
                    String followUserId = rsUsers.getString("user_id");
                    String followUserName = rsUsers.getString("name");
                    String followUserPhoto = rsUsers.getString("photo");
%>
    <div class="user-card" onclick="location.href='user.jsp?id=<%= followUserId %>'">
        <img src="images/<%= followUserPhoto %>" alt="<%= followUserName %>">
        <h3><%= followUserName %></h3>
    </div>
<%
                }
            }
        }
    }
} catch (Exception e) {
    e.printStackTrace();
}
%>
</div> <!-- like-container end -->

<hr>

<h2 class="section-title">❤️ いいねしたレシピ</h2>
<div class="like-container">
<%
try {
    Class.forName("org.h2.Driver");
    try (Connection conn = DriverManager.getConnection("jdbc:h2:tcp://localhost/~/soturon", "sa", "")) {

        String sql = "SELECT r.id, r.name, r.photo, u.user_id AS recipe_user_id, u.name AS recipe_user_name " +
                     "FROM follow f " +
                     "JOIN recipes r ON f.recipe_id = r.id " +
                     "JOIN user_account u ON r.user_id = u.user_id " +
                     "WHERE f.user_id = ?";

        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, userId); // 自分のID
            try (ResultSet rs = stmt.executeQuery()) {
%>
<div class="results">
<%
                boolean hasRecipes = false;
                while (rs.next()) {
                    hasRecipes = true;
                    int recipeId = rs.getInt("id");
                    String recipeName = rs.getString("name");
                    String recipePhoto = rs.getString("photo");
                    String recipeUserId = rs.getString("user_id");
                    String recipeUserName = rs.getString("recipe_user_name");
%>
    <div class="card" onclick="location.href='recipe.jsp?id=<%= recipeId %>'">
        <img src="images/<%= recipePhoto %>" alt="<%= recipeName %>">
        <div class="recipe-info">
            <p><%= recipeName %></p>
            <small>投稿者：<a href="user.jsp?id=<%= recipeUserId %>"><%= recipeUserName %></a></small>
        </div>
    </div>
<%
                }
                if (!hasRecipes) {
%>
<p style="text-align:center;">まだいいねしたレシピはありません。</p>
<%
                }
%>
</div>
<%
            }
        }
    }
} catch (Exception e) {
    e.printStackTrace();
}
%>

</div> <!-- like-container end -->


<hr>

<!-- 戻るボタン -->
<form action="main.jsp" method="get">
    <input type="submit" value="戻る">
</form>

</div>
</body>
</html>
