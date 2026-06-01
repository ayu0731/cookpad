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

@WebServlet("/unfollow_user")
public class unfollow_user extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String targetUserId = request.getParameter("unfollow_user_id");
        String myUserId = (String) request.getSession().getAttribute("user_id");

        if(targetUserId == null || myUserId == null) {
            response.sendRedirect("title.jsp");
            return;
        }

        try {
            Class.forName("org.h2.Driver");
            try(Connection conn = DriverManager.getConnection("jdbc:h2:tcp://localhost/~/soturon", "sa", "")) {
                conn.setAutoCommit(false);

                
                String checkSql = "SELECT COUNT(*) FROM follow WHERE user_id=? AND follow_user_id=?";
                boolean isFollowed = false;
                try(PreparedStatement ps = conn.prepareStatement(checkSql)) {
                    ps.setString(1, myUserId);
                    ps.setString(2, targetUserId);
                    ResultSet rs = ps.executeQuery();
                    if(rs.next() && rs.getInt(1) > 0) isFollowed = true;
                }

                if(isFollowed) {
                    try(PreparedStatement ps = conn.prepareStatement(
                        "DELETE FROM follow WHERE user_id=? AND follow_user_id=?")) {
                        ps.setString(1, myUserId);
                        ps.setString(2, targetUserId);
                        ps.executeUpdate();
                    }
                    try(PreparedStatement ps = conn.prepareStatement(
                        "UPDATE USER_ACCOUNT SET follow = follow - 1 WHERE user_id=?")) {
                        ps.setString(1, targetUserId);
                        ps.executeUpdate();
                    }
                }

                conn.commit();
            }
        } catch(Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("user.jsp?id=" + targetUserId);
    }
}
