package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/zairyo")
public class zairyo extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private static final String DB_URL = "jdbc:h2:tcp://localhost/~/soturon";
    private static final String DB_USER = "sa";
    private static final String DB_PASS = "";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String recipeZairyo = request.getParameter("recipe_zairyo");

        List<Map<String, String>> recipeList = new ArrayList<>();

        try {
            Class.forName("org.h2.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {


                String sql = """
                    SELECT DISTINCT r.id, r.name, r.photo, u.name AS user_name
                    FROM recipes r
                    JOIN ingredients i ON r.id = i.recipe_id
                    JOIN user_account u ON r.user_id = u.user_id
                    WHERE i.ingredient LIKE ?
                    """;

                try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                    stmt.setString(1, "%" + recipeZairyo + "%");

                    try (ResultSet rs = stmt.executeQuery()) {
                        while (rs.next()) {
                            Map<String, String> map = new HashMap<>();
                            map.put("id", rs.getString("id"));
                            map.put("name", rs.getString("name"));
                            map.put("photo", rs.getString("photo")); 
                            map.put("user", rs.getString("user_name"));
                            recipeList.add(map);
                        }
                    }
                }
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }

        request.setAttribute("recipeList", recipeList);
        request.setAttribute("keyword", recipeZairyo);

        RequestDispatcher rd = request.getRequestDispatcher("zairyo.jsp");
        rd.forward(request, response);
    }
}
