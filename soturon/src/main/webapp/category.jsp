<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>ジャンル別レシピ</title>
<style>
body {
  font-family: 'Segoe UI', sans-serif;
  background: #fffaf5;
  color: #333;
  padding: 20px;
}
h1 {
  text-align: center;
  color: #f67280;
}
.results {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
  gap: 20px;
  max-width: 900px;
  margin: 0 auto;
}
.card {
  background: white;
  border-radius: 12px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
  padding: 15px;
  text-align: center;
  transition: transform 0.2s;
}
.card:hover {
  transform: translateY(-5px);
}
.card img {
  width: 100%;
  height: 150px;
  object-fit: cover;
  border-radius: 10px;
}
.card a {
  text-decoration: none;
  color: #f67280;
  font-weight: bold;
}
.card a:hover {
  text-decoration: underline;
}
</style>
</head>
<body>

<%
List<Map<String, String>> recipeList = (List<Map<String, String>>) request.getAttribute("recipeList");
String genre = (String) request.getAttribute("genre");
%>

<h1><%= genre %> のレシピ一覧</h1>

<div class="results">
<%
if (recipeList != null && !recipeList.isEmpty()) {
  for (Map<String, String> r : recipeList) {
%>
  <div class="card">
    <% if (r.get("photo") != null && !r.get("photo").isEmpty()) { %>
      <img src="images/<%= r.get("photo") %>" alt="<%= r.get("name") %>">
    <% } else { %>
      <img src="images/noimage.png" alt="画像なし">
    <% } %>
    <a href="recipe.jsp?id=<%= r.get("id") %>"><%= r.get("name") %></a><br>
    <small>投稿者：<%= r.get("user") %></small>
  </div>
<%
  }
} else {
%>
  <p style="text-align:center;">該当するレシピが見つかりません。</p>
<%
}
%>
</div>

</body>
</html>
