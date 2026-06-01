<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<% 
    String name = (String) session.getAttribute("name");
	String user_id = (String) session.getAttribute("user_id");
%>
<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>cookpad</title>

<meta name="viewport" content="width=device-width, initial-scale=1.0">
  <style>
  
  
  
body {
  margin: 0;
  padding-top: 70px; 
  font-family: 'Segoe UI', sans-serif;
  background: #fff8f0;
  color: #333;
  font-size: 1.2rem;
}

/* ヘッダー */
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
  box-sizing: border-box;
  z-index: 100;
}

.site-title {
  font-size: 1.5em;
  font-weight: bold;
  letter-spacing: 1px;
}

.koumoku {
  text-align: center;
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
  font-size: 1em;
  font-weight: 500;
  transition: color 0.3s;
}

nav a:hover {
  color: #fffde7;
}

.container {
  text-align: center;
  flex-direction: row;
}

/* メインタイトル */
h1 {
  text-align: center;
  font-size: 2rem;
  margin: 40px 0 20px;
  color: #f67280;
}

/* セクション見出し */
p {
  font-size: 1.2rem;
  font-weight: bold;
  margin: 30px 20px 10px;
}

/* ボタン */
button,
input[type="submit"],
input[type="button"] {
  background: linear-gradient(135deg, #f67280, #f8b195);
  color: white;
  border: none;
  border-radius: 25px;
  padding: 10px 20px;
  font-size: 1rem;
  font-weight: bold;
  cursor: pointer;
  transition: all 0.3s ease;
  margin: 5px;
}

button:hover,
input[type="submit"]:hover,
input[type="button"]:hover {
  background: linear-gradient(135deg, #f06292, #fbc2eb);
  transform: translateY(-2px);
  box-shadow: 0 6px 10px rgba(0, 0, 0, 0.15);
}

input[type="text"] {
  padding: 10px;
  font-size: 1rem;
  border: 1px solid #ddd;
  border-radius: 10px;
  width: 250px;
}

/* カテゴリ画像ボタン */
.image-button {
  position: relative;
  display: inline-block;
  border: none;
  padding: 0;
  margin: 10px;
  cursor: pointer;
  width: 250px;
  height: 180px;
  overflow: hidden;
  border-radius: 15px;
  box-shadow: 0 4px 8px rgba(0,0,0,0.1);
  transition: transform 0.3s;
}
.image {
  display: flex;
  align-items: center;
}

.image-button:hover {
  transform: scale(1.03);
}

.image-button img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  opacity: 0.6;
}

.image-button .overlay-text {
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  color: white;
  font-size: 20px;
  font-weight: bold;
  text-shadow: 1px 1px 5px rgba(0, 0, 0, 0.7);
  pointer-events: none;
}

.recipe-card {
  width: 300px; 
  height: auto;
  display: flex;
  flex-direction: row;
  align-items: center;
  gap: 10px;
  background-color: #fff;
  padding: 10px;
  border-radius: 10px;
  box-shadow: 0 2px 5px rgba(0,0,0,0.1);
}



.recipe-card .image-button {
  width: 120px;
  height: 120px;
  flex-shrink: 0;
  border-radius: 10px;
  overflow: hidden;
  margin: 0;
}


.recipe-card .image-button img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  opacity: 1;
}

.recipe-info {
  flex-grow: 1;
  font-size: 1rem;
  font-weight: bold;
  color: #333;
  display: flex;
  flex-direction: column;
  justify-content: center;
  height: 100%; /* 必要なら高さを合わせる */
}

.recipe-container {
  display: flex;
  flex-wrap: wrap; /* 横に並びきらない時に折り返し */
  gap: 20px; /* カード同士の間隔 */
  justify-content: center; /* 中央寄せ（任意） */
  padding: 20px;
}




/* 投稿ボタン */
.toukou {
  position: fixed;
  bottom: 20px;
  right: 20px;
  background-color: #f67280;
  color: white;
  font-size: 28px;
  width: 60px;
  height: 60px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  text-decoration: none;
  box-shadow: 0 4px 10px rgba(0,0,0,0.2);
  transition: all 0.3s;
  z-index: 100;
}

.toukou:hover {
  background-color: #f06292;
  transform: scale(1.1);
}

/* スマホ対応 */
@media (max-width: 600px) {
  header {
    flex-direction: column;
    align-items: flex-start;
  }

  nav ul {
    flex-direction: column;
    gap: 10px;
    margin-top: 10px;
  }

  .image-button {
    width: 100%;
    height: 180px;
  }

  input[type="text"] {
    width: 90%;
  }
}
  
    body {
      margin: 0;
      font-family: sans-serif;
    }

    /* ヘッダー全体 */
    header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 15px 20px;
      background-color: #333;
      color: white;
      position: fixed;
      width: 100%;
      top: 0;
      box-sizing: border-box;
      z-index: 100;
    }

    /* ロゴやサイトタイトル */
    .site-title {
      font-size: 1.5em;
      font-weight: bold;
    }

    /* ナビゲーションメニュー */
    nav ul {
      list-style: none;
      margin: 0;
      padding: 0;
      display: flex;
      gap: 10px;
    }

    nav a {
      color: white;
      text-decoration: none;
      font-size: 1em;
      transition: color 0.3s;
    }

    nav a:hover {
      color: #ffcc00;
      
    }

    /* スマホ向け調整（シンプルな例） */
    @media (max-width: 600px) {
      header {
        flex-direction: column;
        align-items: flex-start;
      }

      nav ul {
        flex-direction: column;
        gap: 10px;
        margin-top: 10px;
      }
    }
    .image-button {
      position: relative;
      display: inline-block;
      border: none;
      padding: 0;
      cursor: pointer;
      width: 300px;
      height: 200px;
      overflow: hidden;
    }

    .image-button img {
      width: 100%;
      height: 100%;
      object-fit: cover;
      opacity: 0.5; /* 写真をうすく表示 */
    }

    .image-button .overlay-text {
      position: absolute;
      top: 50%;
      left: 50%;
      transform: translate(-50%, -50%);
      color: white;
      font-size: 24px;
      font-weight: bold;
      text-shadow: 1px 1px 4px rgba(0,0,0,0.7); /* 読みやすく影を追加 */
      pointer-events: none; /* 文字はクリックできないようにする */
    }
    
    .toukou {
  	  border-radius: 5px;
      padding: 10px;
      text-decoration: none;
      color: white;
      background-color: lightblue;
      z-index: 100;
      border-radius:50%;
      font-size:30px;
      height:30px;
      width:30px;
      text-align:center;
      display: flex;
      align-items: center;
      justify-content: center;
      
    }
    
    .footer {
    	position:fixed;
    	bottom:0;
    	margin-bottom: 10%;
    	margin-left:90%;
    }
    
    
    
</style>



</head>
<body>


<header>
    <div class="site-title">My Site</div>
        <% if (name == null) { %>
    	<nav>
    		<ul>
        	<li><a href="main.jsp">ホーム</a></li>
        	<li><a href="#"></a></li>
       		<li><a href="title.jsp">ログイン</a></li>
       		</ul>
       	</nav>
        <% } else { %>
            <p>こんにちは、<%= name %>さん！</p>
            <nav>
      			<ul>
        		<li><a href="main.jsp">ホーム</a></li>
        		<li><a href="mypage">マイページ</a></li>
        		<li><a href="title.jsp">ログアウト</a></li>
      			</ul>
    		</nav>
        <% } %>
</header>


</form>
<h1>タイトル</h1>


<div class = "container">
  <button onclick="showContent(0)">食材</button>
  <button onclick="showContent(1)">カテゴリ</button>
  <button onclick="showContent(2)">その他</button>

  <script>
    const htmlContents = [
      `
        
		<p>食材</p>
		<form action="zairyo" method="post">
		  <input type="text" placeholder="食材名" name="recipe_zairyo" required>
 		 <input type="submit" value="検索">
		</form>        
      `,
      `
      
        <p>カテゴリ</p>

        <button class="image-button" onclick="alert('あなたの住所を特定しました！')">
        <img src="mabo.jpg" alt="背景画像">
        <div class="overlay-text">麻婆豆腐</div>
        </button>
        
        <button class="image-button" onclick="alert('あなたの住所を特定しました！')">
        <img src="hoi.jpg" alt="背景画像">
        <div class="overlay-text">回鍋肉</div>
        </button>
        
        <button class="image-button" onclick="alert('あなたの住所を特定しました！')">
        <img src="tya.jpg" alt="背景画像">
        <div class="overlay-text">炒飯</div>
        </button>

        <button class="image-button" onclick="alert('あなたの住所を特定しました！')">
        <img src="tin.jpg" alt="背景画像">
        <div class="overlay-text">青椒肉絲</div>
        </button>
        
      `,
      `
        
        <p>その他</p>
        <input type = "button" value = "かんたん">
        <input type = "button" value = "健康">
        <input type = "button" value = "コスパ最強">
        
      ` 
    ];

    function showContent(index) {
      document.getElementById("content").innerHTML = htmlContents[index];
    }
  </script>

<div id="content">
    <p>食材</p>
		<form action="zairyo" method="post">
		  <input type="text" placeholder="食材名" name="recipe_zairyo" required>
 		 <input type="submit" value="検索">
		</form> 
</div>
</div>
<p class = "koumoku">高評価の料理</p>

<div class = "recipe-container">
<%
Connection conn = null;
PreparedStatement stmt = null;
ResultSet rs = null;

    try {
    	 Class.forName("org.h2.Driver");
         conn = DriverManager.getConnection("jdbc:h2:tcp://localhost/~/soturon", "sa", "");

        
        String sql = "SELECT r.name, r.photo, u.name AS user_name " +
                     "FROM RECIPES r " +
                     "JOIN USER_ACCOUNT u ON r.user_id = u.user_id " +
                     "ORDER BY r.good DESC " +
                     "LIMIT 3 ";

        stmt = conn.prepareStatement(sql);
        rs = stmt.executeQuery();

        while (rs.next()) {
            String title = rs.getString("name");
            String image = rs.getString("photo");
            String userName = rs.getString("user_name");
%>
        <div class = "recipe-card">
        	<div class="image-button">
            	<img src="<%= image %>" alt="<%= title %>">
        	</div>
        	
        	<div class = "recipe-info">
           		<%= title %><br>
            	<%= userName %>
        	</div>
        </div>
        
           
<%
        }
    } catch (Exception e) {
        out.println("<p style='color:red;'>中華料理の取得中にエラー: " + e.getMessage() + "</p>");
    } finally {
        if (rs != null) try { rs.close(); } catch (Exception e) {}
        if (stmt != null) try { stmt.close(); } catch (Exception e) {}
        if (conn != null) try { conn.close(); } catch (Exception e) {}
    }
%>
</div>

<p class = "koumoku">高評価のユーザー</p>

<div class = "recipe-container">
<%

    try {
    	 Class.forName("org.h2.Driver");
         conn = DriverManager.getConnection("jdbc:h2:tcp://localhost/~/soturon", "sa", "");

        
        String sql = "SELECT name, photo " +
                     "FROM USER_ACCOUNT " +
        			 "ORDER BY follow DESC " +
                     "LIMIT 3 ";

        stmt = conn.prepareStatement(sql);
        rs = stmt.executeQuery();

        while (rs.next()) {
            String image = rs.getString("photo");
            String username = rs.getString("name");
%>
        <div class = "recipe-card">
        	<div class="image-button">
            	<img src="<%= image %>">
        	</div>
        	
        	<div class = "recipe-info">
            	<%= username %>
        	</div>
        </div>
        
           
<%
        }
    } catch (Exception e) {
        out.println("<p style='color:red;'>中華料理の取得中にエラー: " + e.getMessage() + "</p>");
    } finally {
        if (rs != null) try { rs.close(); } catch (Exception e) {}
        if (stmt != null) try { stmt.close(); } catch (Exception e) {}
        if (conn != null) try { conn.close(); } catch (Exception e) {}
    }
%>
</div>

<p class = "koumoku">今日の中華</p>

<div class = "recipe-container">
<%

    try {
    	 Class.forName("org.h2.Driver");
         conn = DriverManager.getConnection("jdbc:h2:tcp://localhost/~/soturon", "sa", "");

        
        String sql = "SELECT r.name, r.photo, u.name AS user_name " +
                     "FROM RECIPES r " +
                     "JOIN USER_ACCOUNT u ON r.user_id = u.user_id " +
                     "ORDER BY RAND()"+
                     "LIMIT 3";

        stmt = conn.prepareStatement(sql);
        rs = stmt.executeQuery();

        while (rs.next()) {
            String title = rs.getString("name");
            String image = rs.getString("photo");
            String userName = rs.getString("user_name");
%>
        <div class = "recipe-card">
        	<div class="image-button">
            	<img src="images/<%= image %>" alt="<%= title %>">
        	</div>
        	
        	<div class = "recipe-info">
           		<%= title %><br>
            	<%= userName %>
        	</div>
        </div>
        
           
<%
        }
    } catch (Exception e) {
        out.println("<p style='color:red;'>中華料理の取得中にエラー: " + e.getMessage() + "</p>");
    } finally {
        if (rs != null) try { rs.close(); } catch (Exception e) {}
        if (stmt != null) try { stmt.close(); } catch (Exception e) {}
        if (conn != null) try { conn.close(); } catch (Exception e) {}
    }
%>
</div>
</div>

<div class = "footer">
<% if(name != null){ %>
<a href = "toukou.jsp" class = "toukou">+</a>
<% } %>
</div>

</body>

</html>