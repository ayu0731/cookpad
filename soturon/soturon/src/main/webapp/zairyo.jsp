<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <% 
    String name = (String) session.getAttribute("username");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%@ page import="java.util.List" %>
<%
List<String> recipes = (List<String>) session.getAttribute("recipeList");
if (recipes != null && !recipes.isEmpty()) {
%>
    <ul>
    <% for (String r : recipes) { %>
        <li><%= r %></li>
        
    <% } %>
    </ul>
<%
} else {
%>
    <p>レシピが見つかりませんでした。</p>
    
<%
}
%>


</body>
</html>