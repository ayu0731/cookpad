package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/mypage")
public class mypage extends HttpServlet {
  private static final long serialVersionUID = 1L;

  // GETリクエストでマイページ表示
  protected void doGet(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException {
	  
	  request.setCharacterEncoding("UTF-8");
	  

	  HttpSession session = request.getSession(false);
	    if (session == null || session.getAttribute("name") == null) {
	      // ログインしていなければログインページへリダイレクト
	      response.sendRedirect("login.jsp");
	      return;
	    }

    String name = (String) session.getAttribute("name");

    try {
      Class.forName("org.h2.Driver");
      Connection conn = DriverManager.getConnection(
          "jdbc:h2:tcp://localhost/~/soturon", "sa", "");

      String sql = "SELECT user_id, name, pass, phone, gender FROM USER_ACCOUNT WHERE name = ?";
      PreparedStatement stmt = conn.prepareStatement(sql);
      stmt.setString(1, name);

      ResultSet rs = stmt.executeQuery();

      if (rs.next()) {
    	request.setAttribute("user_id", rs.getString("user_id"));
        request.setAttribute("user_name", rs.getString("name"));
        request.setAttribute("user_pass", rs.getString("pass"));
        request.setAttribute("user_phone", rs.getString("phone"));
        request.setAttribute("user_gender", rs.getString("gender"));

        
        request.getRequestDispatcher("mypage.jsp").forward(request, response);
      } else {
        
        response.sendRedirect("error.jsp");
      }

      rs.close();
      stmt.close();
      conn.close();

    } catch (Exception e) {
      throw new ServletException(e);
    }
  }

  // POSTは必要に応じて実装（今回はGETだけでOK）
}
