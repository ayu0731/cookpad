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

<style>
body {
  font-family: 'Segoe UI', 'ヒラギノ角ゴ ProN W3', sans-serif;
  background-color: #fff8f0;
  color: #333;
  margin: 0;
  padding: 30px;
}

h1 {
  text-align: center;
  color: #f67280;
  margin-bottom: 25px;
}


.confirm-container {
  max-width: 700px;
  margin: 0 auto;
  background: #fff;
  padding: 30px 40px;
  border-radius: 15px;
  box-shadow: 0 6px 18px rgba(0,0,0,0.1);
}


.confirm-container p {
  font-size: 1rem;
  margin-bottom: 12px;
  line-height: 1.6;
}


ul {
  background: #fff4f0;
  padding: 15px 20px;
  border-radius: 10px;
  list-style: none;
  margin-bottom: 20px;
}
ul li {
  padding: 6px 0;
  border-bottom: 1px dashed #fbc4ab;
}
ul li:last-child {
  border-bottom: none;
}


input[type="file"] {
  display: block;
  margin-top: 10px;
  margin-bottom: 25px;
}


input[type="submit"] {
  background-color: #f67280;
  color: #fff;
  border: none;
  padding: 12px 25px;
  border-radius: 10px;
  cursor: pointer;
  font-size: 1rem;
  transition: background-color 0.2s;
  width: 100%;
  margin-top: 10px;
}
input[type="submit"]:hover {
  background-color: #f45b69;
}


form[action="toukou.jsp"] input[type="submit"] {
  background-color: #aaa;
  margin-top: 10px;
}
form[action="toukou.jsp"] input[type="submit"]:hover {
  background-color: #888;
}

.section-title {
  font-weight: bold;
  color: #f45b69;
  margin-top: 20px;
  margin-bottom: 5px;
}
</style>
</head>

<body>
<h1>以下の内容で投稿しますか？</h1>

<div class="confirm-container">

  <p><span class="section-title">レシピ名:</span> <%= recipeName %></p>

  <p><span class="section-title">画像:</span> 投稿時にアップロードされます。</p>

  <p class="section-title">材料:</p>
  <ul>
  <%
  if (ingredients != null && amounts != null) {
      for(int i = 0; i < ingredients.length; i++) {
  %>
      <li><%= ingredients[i] %> ： <%= amounts[i] %></li>
  <%
      }
  } else {
  %>
      <li>材料情報がありません。</li>
  <%
  }
  %>
  </ul>

  <p><span class="section-title">ジャンル:</span> <%= genre %></p>

  <p class="section-title">タグ:</p>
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

  <p class="section-title">手順:</p>
  <p style="white-space: pre-wrap;"><%= step %></p>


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

    <p class="section-title">画像を再選択してください:</p>
    <input type="file" name="photo" accept="image/*" required>

    <input type="submit" value="投稿する">
  </form>

  <form action="toukou.jsp" method="get">
      <input type="submit" value="戻る">
  </form>

</div>
</body>
</html>
