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

@WebServlet("/unfollow_recipe")
public class unfollow_recipe extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String recipeId = request.getParameter("recipeId");
        String userId = request.getParameter("userId"); 

        if (recipeId == null || userId == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "パラメータ不足");
            return;
        }

        try {
            Class.forName("org.h2.Driver");
            try (Connection conn = DriverManager.getConnection("jdbc:h2:tcp://localhost/~/soturon", "sa", "")) {
                conn.setAutoCommit(false);


                String deleteSql = "DELETE FROM follow WHERE recipe_id = ? AND user_id = ?";
                try (PreparedStatement stmt = conn.prepareStatement(deleteSql)) {
                    stmt.setInt(1, Integer.parseInt(recipeId));
                    stmt.setString(2, userId);
                    stmt.executeUpdate();
                }


                String updateSql = "UPDATE recipes SET good = good - 1 WHERE id = ?";
                try (PreparedStatement stmt = conn.prepareStatement(updateSql)) {
                    stmt.setInt(1, Integer.parseInt(recipeId));
                    stmt.executeUpdate();
                }

                conn.commit();
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        
        response.sendRedirect("recipe.jsp?id=" + recipeId);
    }
}
