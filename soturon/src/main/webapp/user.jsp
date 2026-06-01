<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ユーザページ</title>
<style>
body {
    font-family: Arial, sans-serif;
    background: #fff8f0;
    color: #333;
    text-align: center;
    margin: 0;
    padding: 20px;
}
h2 { margin-top: 0; }
img { border-radius: 10px; object-fit: cover; }
.recipe-list { display: flex; flex-wrap: wrap; gap: 20px; justify-content: center; }

.recipe-card img { width: 150px; height: 150px; }




.recipe-list {
    display: grid;
    grid-template-columns: repeat(auto-fill, minmax(180px, 1fr));
    gap: 20px;
    justify-items: center;
    margin-top: 20px;
}


.recipe-card {
    background-color: #fff;
    border-radius: 15px;
    box-shadow: 0 4px 8px rgba(0,0,0,0.1);
    overflow: hidden;
    width: 180px;
    transition: transform 0.2s, box-shadow 0.2s;
}

.recipe-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 15px rgba(0,0,0,0.2);
}


.recipe-card img {
    width: 100%;
    height: 140px;
    object-fit: cover;
}


.recipe-card p {
    margin: 10px;
    font-weight: bold;
    font-size: 1rem;
    color: #333;
}


.recipe-card a {
    text-decoration: none; 
    color: inherit;       
    display: block;       



@media (max-width: 600px) {
    .recipe-card {
        width: 90%;
    }
    .recipe-card img {
        height: 120px;
    }
}
</style>

</head>
<body>

<%
    
    String userId = request.getParameter("id");
    if (userId == null || userId.isEmpty()) {
        out.println("<p>ユーザーIDが指定されていません</p>");
        return;
    }

    
    Class.forName("org.h2.Driver");
    String username = "";
    String userphoto = "";
    int followCount = 0;
    List<Map<String,String>> recipes = new ArrayList<>();

    try (Connection conn = DriverManager.getConnection("jdbc:h2:tcp://localhost/~/soturon", "sa", "")) {
       
        String sqlUser = "SELECT name, photo, follow FROM USER_ACCOUNT WHERE user_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sqlUser)) {
            stmt.setString(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    username = rs.getString("name");
                    userphoto = rs.getString("photo");
                    followCount = rs.getInt("follow");
                } else {
                    out.println("<p>指定されたユーザーは存在しません</p>");
                    return;
                }
            }
        }

        
        String sqlRecipes = "SELECT id, name, photo FROM RECIPES WHERE user_id = ?";
        try (PreparedStatement stmt = conn.prepareStatement(sqlRecipes)) {
            stmt.setString(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Map<String,String> recipe = new HashMap<>();
                    recipe.put("id", rs.getString("id"));
                    recipe.put("name", rs.getString("name"));
                    recipe.put("photo", rs.getString("photo"));
                    recipes.add(recipe);
                }
            }
        }
    } catch (Exception e) {
        out.println("<p>データベースエラー: " + e.getMessage() + "</p>");
        e.printStackTrace();
    }
%>

<h2><%= username %> さんのページ</h2>
<p>フォロー数: <%= followCount %></p>
<% if (userphoto != null && !userphoto.isEmpty()) { %>
    <img src="images/<%= userphoto %>" alt="<%= username %>" width="150" height="150">
<% } else { %>
    <p>プロフィール写真は登録されていません</p>
<% } %>

<form action="user_follow" method="post">
    <input type="hidden" name="follow_user_id" value="<%= userId %>">
    <input type="submit" value="フォローする">
</form>

 <form action="unfollow_user" method="post" style="display:inline;">
        <input type="hidden" name="unfollow_user_id" value="<%= userId %>">
        <button type="submit">フォロー解除</button>
    </form>


<h3>投稿したレシピ</h3>
<div class="recipe-list">
<%
for (Map<String,String> recipe : recipes) {
%>
    <div class="recipe-card">
        <a href="recipe.jsp?id=<%= recipe.get("id") %>">
            <img src="images/<%= recipe.get("photo") %>" alt="<%= recipe.get("title") %>">
            <p><%= recipe.get("name") %></p>
        </a>
    </div>
<%
}
%>
</div>
<a href = "main.jsp">ホームへ</a>

</body>
</html>
