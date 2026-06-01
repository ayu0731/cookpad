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

@WebServlet("/login")
public class login extends HttpServlet {
  private static final long serialVersionUID = 1L;

  protected void doPost(HttpServletRequest request, HttpServletResponse response)
      throws ServletException, IOException {

    request.setCharacterEncoding("UTF-8");

    String user_id = request.getParameter("user_id");
    String pass = request.getParameter("pass");

    try {
      Class.forName("org.h2.Driver");
      Connection conn = DriverManager.getConnection(
          "jdbc:h2:tcp://localhost/~/soturon", "sa", "");

      // email と pass が一致するレコードを探すSQL
      String sql = "SELECT name FROM USER_ACCOUNT WHERE user_id = ? AND pass = ?";
      PreparedStatement stmt = conn.prepareStatement(sql);
      stmt.setString(1, user_id);
      stmt.setString(2, pass);

      ResultSet rs = stmt.executeQuery();

      if (rs.next()) {
        String name = rs.getString("name");
        HttpSession session = request.getSession();
        session.setAttribute("name", name);
        session.setAttribute("user_id", user_id);

        
        response.sendRedirect("main.jsp");
      } else {
        
        request.setAttribute("errorMsg", "idかパスワードが間違っています");
        request.getRequestDispatcher("title.jsp").forward(request, response);
      }

      rs.close();
      stmt.close();
      conn.close();

    } catch (Exception e) {
      throw new ServletException(e);
    }
  }
}