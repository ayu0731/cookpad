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

@WebServlet("/user_follow")
public class user_follow extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String likedUserId = request.getParameter("follow_user_id");
        String myUserId = (String) request.getSession().getAttribute("user_id");

        if(likedUserId == null || myUserId == null) {
            response.sendRedirect("title.jsp");
            return;
        }

        try {
            Class.forName("org.h2.Driver");
            try(Connection conn = DriverManager.getConnection("jdbc:h2:tcp://localhost/~/soturon", "sa", "")) {
                conn.setAutoCommit(false); 

                
                String checkSql = "SELECT COUNT(*) FROM follow WHERE user_id=? AND follow_user_id=?";
                boolean isNewFollow = false;
                try(PreparedStatement ps = conn.prepareStatement(checkSql)) {
                    ps.setString(1, myUserId);
                    ps.setString(2, likedUserId);
                    ResultSet rs = ps.executeQuery();
                    rs.next();
                    if(rs.getInt(1) == 0) {
                        isNewFollow = true;
                        
                        String sql = "INSERT INTO follow(user_id, follow_user_id) VALUES (?,?)";
                        try(PreparedStatement ps2 = conn.prepareStatement(sql)) {
                            ps2.setString(1, myUserId);
                            ps2.setString(2, likedUserId);
                            ps2.executeUpdate();
                        }
                    }
                }

                
                if(isNewFollow) {
                    String updateFollowSql = "UPDATE USER_ACCOUNT SET follow = follow + 1 WHERE user_id = ?";
                    try(PreparedStatement ps3 = conn.prepareStatement(updateFollowSql)) {
                        ps3.setString(1, likedUserId);
                        int updated = ps3.executeUpdate();
                        System.out.println("更新件数: " + updated);

                    }
                }

                conn.commit();
            }
        } catch(Exception e) {
            e.printStackTrace();
        }

        
        response.sendRedirect("user.jsp?id=" + likedUserId);
    }
}
