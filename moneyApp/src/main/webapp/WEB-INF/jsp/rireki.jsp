<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.rireki, java.util.List" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%
// リクエストスコープに保存されたレコード情報を取得
List<rireki> rirekiList = (List<rireki>) request.getAttribute("rireki");
%>



<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
</head>
<body>
<h1>家計簿 履歴リスト</h1>

<table border="1">
<tr>
<th>ユーザ</th> <th>日付</th> <th>カテゴリ</th> <th>金額</th> <th>メモ</th>
</tr>
<% for(rireki rireki : rirekiList){ %>
<tr>
<td><%= rireki.getHISTORY_NO() %></td> <td><%= rireki.getUSER_ID() %></td> <td><%= rireki.getREGISTERED_DATE() %></td> <td><%= 
rireki.getCATEGORY_NO() %></td> <td><%= rireki.getPRICE() %></td>
</tr>
<% } %>
</table>

<a href = "./top">トップページに戻る</a>
</body>
</html>