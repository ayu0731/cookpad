<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
String recipeName = (String) request.getAttribute("recipeName");
String[] ingredients = (String[]) request.getAttribute("ingredients");
String[] amounts = (String[]) request.getAttribute("amounts");
String genre = (String) request.getAttribute("genre");
String[] tags = (String[]) request.getAttribute("tags");
String step = (String) request.getAttribute("step");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>投稿確認</title>
</head>
<body>
<h1>以下の内容で投稿しますか？</h1>

<p>レシピ名: <%= recipeName %></p>

<p>画像は投稿時にアップロードされます。</p>

<p>材料:</p>
<ul>
<%
if (ingredients != null && amounts != null) {
    for(int i = 0; i < ingredients.length; i++) {
%>
    <li><%= ingredients[i] %> : <%= amounts[i] %></li>
<%
    }
} else {
%>
    <li>材料情報がありません。</li>
<%
}
%>
</ul>

<p>ジャンル: <%= genre %></p>

<p>タグ:</p>
<ul>
<%
if (tags != null) {
    for(String tag : tags) {
%>
    <li><%= tag %></li>
<%
    }
} else {
%>
    <li>なし</li>
<%
}
%>
</ul>

<p>手順: <%= step %></p>

<!-- 投稿フォーム -->
<form action="toukou_insert" method="post" enctype="multipart/form-data">
  <input type="hidden" name="recipeName" value="<%= recipeName %>">
  <input type="hidden" name="genre" value="<%= genre %>">
  <input type="hidden" name="step" value="<%= step %>">

<%
if (ingredients != null && amounts != null) {
    for (int i = 0; i < ingredients.length; i++) {
%>
    <input type="hidden" name="ingredient" value="<%= ingredients[i] %>">
    <input type="hidden" name="amount" value="<%= amounts[i] %>">
<%
    }
}
if (tags != null) {
    for (String tag : tags) {
%>
    <input type="hidden" name="tag" value="<%= tag %>">
<%
    }
}
%>

  <p>画像を再選択してください（必須）:</p>
  <input type="file" name="photo" accept="image/*" required>

  <input type="submit" value="投稿する">
</form>

<form action="toukou.jsp" method="get">
    <input type="submit" value="戻る">
</form>

</body>
</html>
