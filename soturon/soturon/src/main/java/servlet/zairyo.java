package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/zairyo")
public class zairyo extends HttpServlet {
    private static final long serialVersionUID = 1L;

    // データベース接続情報は環境に合わせて変更してください
    private static final String DB_URL = "jdbc:h2:tcp://localhost/~/soturon";
    private static final String DB_USER = "sa";
    private static final String DB_PASS = "";

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String recipeZairyo = request.getParameter("recipe_zairyo");

        try {
            Class.forName("org.h2.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {

                String sql = "SELECT recipe_name FROM recipes WHERE recipe_zairyo LIKE ?";
                try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                    stmt.setString(1, "%" + recipeZairyo + "%");

                    try (ResultSet rs = stmt.executeQuery()) {
                        List<String> recipeList = new ArrayList<>();

                        while (rs.next()) {
                            recipeList.add(rs.getString("recipe_name"));
                        }

                        HttpSession session = request.getSession();
                        session.setAttribute("recipeList", recipeList);

                        if (recipeList.isEmpty()) {
                            request.setAttribute("errorMsg", "該当するレシピがありませんでした。");
                            request.getRequestDispatcher("main.jsp").forward(request, response);
                        } else {
                            // 検索結果表示ページへ遷移
                            response.sendRedirect("zairyo.jsp");
                        }
                    }
                }
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}