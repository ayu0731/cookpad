<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>検索結果</title>
<style>
body {
  font-family: 'Segoe UI', sans-serif;
  background: #fffaf5;
  color: #333;
  padding: 20px;
}
h1 {
  color: #f67280;
  text-align: center;
}
.results {
  max-width: 800px;
  margin: 0 auto;
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(240px, 1fr));
  gap: 20px;
}
.card {
  background: white;
  border-radius: 12px;
  padding: 15px;
  box-shadow: 0 2px 8px rgba(0,0,0,0.1);
  text-align: center;
  transition: transform 0.2s;
}
.card:hover {
  transform: translateY(-5px);
}
.card img {
  width: 100%;
  height: 160px;
  object-fit: cover;
  border-radius: 10px;
  margin-bottom: 10px;
}
.card a {
  display: block;
  font-weight: bold;
  color: #f67280;
  text-decoration: none;
  font-size: 1.1rem;
}
.card a:hover {
  text-decoration: underline;
}
.card small {
  color: #777;
}
</style>
</head>
<body>

<h1>検索結果</h1>

<%
List<Map<String, String>> recipeList = (List<Map<String, String>>) request.getAttribute("recipeList");
String keyword = (String) request.getAttribute("keyword");

if (recipeList == null || recipeList.isEmpty()) {
%>
  <p>「<%= keyword %>」を含むレシピは見つかりませんでした。</p>
  <p><a href="main.jsp">← ホームに戻る</a></p>
<%
} else {
%>
  <p style="text-align:center;">「<%= keyword %>」を含むレシピ一覧：</p>

  <div class="results">
  <% for (Map<String, String> r : recipeList) { %>
    <div class="card">
      <%-- 写真表示（nullや空文字対応） --%>
      <% if (r.get("photo") != null && !r.get("photo").isEmpty()) { %>
        <img src="images/<%= r.get("photo") %>" alt="<%= r.get("name") %>の写真">
      <% } else { %>
        <img src="images/noimage.png" alt="画像なし">
      <% } %>

      <a href="recipe.jsp?id=<%= r.get("id") %>"><%= r.get("name") %></a>
      <small>投稿者：<%= r.get("user") %></small>
    </div>
  <% } %>
  </div>
<%
}
%>
<a href = "main.jsp">ホームへ</a>
</body>
</html>
