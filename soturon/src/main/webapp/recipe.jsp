<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<%
   
    String myUserId = (String) session.getAttribute("user_id");
%>

<%

    String recipeIdParam = request.getParameter("id");
    if (recipeIdParam == null) {
        out.println("<p style='color:red;'>レシピIDが指定されていません。</p>");
        return;
    }

    int recipeId = Integer.parseInt(recipeIdParam);

    Connection conn = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;

    String title = "";
    String photo = "";
    String genre = "";
    String step = "";
    String userName = "";
    String userId = "";
    java.util.List<String> tags = new java.util.ArrayList<>();
    java.util.List<String> ingredients = new java.util.ArrayList<>();

    try {
        Class.forName("org.h2.Driver");
        conn = DriverManager.getConnection("jdbc:h2:tcp://localhost/~/soturon", "sa", "");

        
        String sqlRecipe = "SELECT r.name, r.photo, r.genre, r.step, u.name AS user_name, u.user_id " +
                           "FROM recipes r " +
                           "JOIN user_account u ON r.user_id = u.user_id " +
                           "WHERE r.id = ?";
        stmt = conn.prepareStatement(sqlRecipe);
        stmt.setInt(1, recipeId);
        rs = stmt.executeQuery();
        if (rs.next()) {
            title = rs.getString("name");
            photo = rs.getString("photo");
            genre = rs.getString("genre");
            step = rs.getString("step");
            userName = rs.getString("user_name");
            userId = rs.getString("user_id");
        } else {
            out.println("<p style='color:red;'>指定されたレシピは存在しません。</p>");
            return;
        }
        rs.close();
        stmt.close();

        
        String sqlTags = "SELECT tag FROM recipe_tags WHERE recipe_id = ?";
        stmt = conn.prepareStatement(sqlTags);
        stmt.setInt(1, recipeId);
        rs = stmt.executeQuery();
        while (rs.next()) {
            tags.add(rs.getString("tag"));
        }
        rs.close();
        stmt.close();

        
        String sqlIngredients = "SELECT amount, ingredient FROM ingredients WHERE recipe_id = ?";
        stmt = conn.prepareStatement(sqlIngredients);
        stmt.setInt(1, recipeId);
        rs = stmt.executeQuery();
        while (rs.next()) {
            ingredients.add(rs.getString("amount") + " " + rs.getString("ingredient"));
        }

    } catch (Exception e) {
        out.println("<p style='color:red;'>エラー: " + e.getMessage() + "</p>");
        return;
    } finally {
        if (rs != null) try { rs.close(); } catch (Exception e) {}
        if (stmt != null) try { stmt.close(); } catch (Exception e) {}
        if (conn != null) try { conn.close(); } catch (Exception e) {}
    }
%>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<style>

body {
    font-family: 'Segoe UI', sans-serif;
    background: #fff8f0;
    color: #333;
    padding: 20px;
    margin: 0;
}

.good{
	text-align: center;
	margin-bottom: 30px;}


.recipe-container {
    max-width: 900px;
    margin: 40px auto;
    background: #fff;
    padding: 30px 40px;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.1);
}


.recipe-title {
    font-size: 2.5rem;
    color: #f67280;
    font-weight: bold;
    margin-bottom: 15px;
    text-align: center;
}


.recipe-user,
.recipe-genre {
    font-size: 1rem;
    color: #555;
    margin-bottom: 5px;
    text-align: center;
}

/* 画像 */
.recipe-container img {
    max-width: 100%;
    border-radius: 15px;
    margin: 20px 0 30px 0;
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    display: block;
    margin-left: auto;
    margin-right: auto;
}


.recipe-tags {
    text-align: center;
    margin-bottom: 25px;
}
.recipe-tags span {
    display: inline-block;
    background: #fcd5ce;
    color: #333;
    padding: 6px 14px;
    border-radius: 20px;
    margin: 0 5px 5px 5px;
    font-size: 0.9rem;
    cursor: default;
    transition: 0.3s;
}
.recipe-tags span:hover {
    background: #f67280;
    color: #fff;
}


.recipe-sections {
    display: flex;
    gap: 40px;
    justify-content: space-between;
    flex-wrap: wrap;
}


.recipe-section {
    flex: 1 1 400px;
    background: #fff4f0;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.05);
    margin-bottom: 20px;
}


.recipe-section h3 {
    color: #ff6f61;
    border-bottom: 2px solid #ff6f61;
    padding-bottom: 5px;
    margin-bottom: 15px;
}


.recipe-section ul {
    list-style-type: disc;
    padding-left: 20px;
}
.recipe-section li {
    margin-bottom: 8px;
}


.recipe-section p {
    line-height: 0.5;
    white-space: pre-wrap;
}


@media (max-width: 768px) {
    .recipe-container {
        padding: 20px;
    }
    .recipe-sections {
        flex-direction: column;
        gap: 20px;
    }
    .recipe-section {
        flex: 1 1 100%;
    }
}
</style>


</head>
<body>
<div class="recipe-container">
    <div class="recipe-title"><%= title %></div>
    <a href = "user.jsp?id=<%= userId%>">
    <div class="recipe-user">投稿者: <%= userName %></div>
    </a>
    
    

    
    <img src="images/<%= photo %>" alt="<%= title %>">
    
    <div class = "good">
	<form action="follow_recipe" method="post">
    <input type="hidden" name="recipeId" value="<%= recipeId %>">
    <input type="hidden" name="userId" value="<%= myUserId %>">
    <input type="submit" value="いいね">
</form>


 <form action="unfollow_recipe" method="post">
    <input type="hidden" name="recipeId" value="<%= recipeId %>">
    <input type="hidden" name="userId" value="<%= myUserId %>">
    <input type="submit" value="いいね解除">
</form>

</div>
    <div class="recipe-tags">
        <% for(String tag : tags) { %>
            <span><%= tag %></span>
        <% } %>
    </div>

    <div class="recipe-section">
        <h3>材料</h3>
        <ul>
        <% for(String ing : ingredients) { %>
            <li><%= ing %></li>
        <% } %>
        </ul>
    </div>

    <div class="recipe-section">
        <h3>作り方</h3>
        <p><%= step.replaceAll("\n","<br>") %></p>
    </div>
</div>

<form action = "main.jsp" method = "post">
<input type = "submit" value = "戻る">
</form>

</body>
</html>
