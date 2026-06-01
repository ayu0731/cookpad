package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/account.java")
public class account extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        
        request.setCharacterEncoding("UTF-8");

        
        String email = request.getParameter("email");
        String pass = request.getParameter("pass");
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String gender = request.getParameter("gender");
        if(gender.equals("0")) {gender = "男";}
    	else if(gender.equals("1")) {gender = "女";}

        
        
        try {
            Class.forName("org.h2.Driver");
            Connection conn = DriverManager.getConnection(
                "jdbc:h2:tcp://localhost/~/soturon", "sa", "");
            
            String sql = "UPDATE USER_ACCOUNT SET pass = ?, name = ?, phone = ?, gender = ? WHERE user_id = ?";
            PreparedStatement pstmt = conn.prepareStatement(sql);
            pstmt.setString(1, pass);
            pstmt.setString(2, name);
            pstmt.setString(3, phone);
            pstmt.setString(4, gender);
            pstmt.setString(5, email);
            
            int rows = pstmt.executeUpdate();
        }catch (Exception e) {
            throw new ServletException(e);
        }
        
        
        
        request.setAttribute("user_id", email);
        request.setAttribute("user_pass", pass);
        request.setAttribute("user_name", name);
        request.setAttribute("user_phone", phone);
        request.setAttribute("user_gender", gender);

        
        request.getRequestDispatcher("/mypage.jsp").forward(request, response);
    }
}
