package servlet;

import java.io.File;
import java.io.IOException;
import java.nio.file.Paths;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;

@WebServlet("/toukou_insert")
@MultipartConfig
public class toukou_insert extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession();
        String user_id = (String) session.getAttribute("user_id");

        String name = request.getParameter("recipeName");
        String genre = request.getParameter("genre");
        String step = request.getParameter("step");
        String[] ingredients = request.getParameterValues("ingredient");
        String[] amounts = request.getParameterValues("amount");
        String[] tags = request.getParameterValues("tag");
        int good = 0;

        Part filePart = request.getPart("photo");
        
        String uploadDir = "C:\\Users\\ayumu\\OneDrive\\デスクトップ\\pleiades\\workspace\\soturon\\src\\main\\webapp\\images";
        
        
        File uploadFolder = new File(uploadDir);
        if (!uploadFolder.exists()) {
            uploadFolder.mkdirs();
        }
        
        String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
        String filePath = uploadDir + File.separator + fileName;

        System.out.println("保存先: " + filePath);

        filePart.write(filePath);

        try {
            Class.forName("org.h2.Driver");
            Connection conn = DriverManager.getConnection("jdbc:h2:tcp://localhost/~/soturon", "sa", "");

            // レシピ登録
            String sqlRecipe = "INSERT INTO recipes (name, photo, genre, step, user_id, good) VALUES (?, ?, ?, ?, ?, ?)";
            PreparedStatement pstmtRecipe = conn.prepareStatement(sqlRecipe, PreparedStatement.RETURN_GENERATED_KEYS);
            pstmtRecipe.setString(1, name);
            pstmtRecipe.setString(2, fileName);
            pstmtRecipe.setString(3, genre);
            pstmtRecipe.setString(4, step);
            pstmtRecipe.setString(5, user_id);
            pstmtRecipe.setInt(6, good);
            pstmtRecipe.executeUpdate();
            
            System.out.println("ingredients.length=" + (ingredients == null ? "null" : ingredients.length));
            System.out.println("tags.length=" + (tags == null ? "null" : tags.length));


            
            java.sql.ResultSet rs = pstmtRecipe.getGeneratedKeys();
            int recipeId = 0;
            if(rs.next()) {
                recipeId = rs.getInt(1);
            }
            rs.close();

            
            if(ingredients != null && amounts != null && ingredients.length == amounts.length) {
                String sqlIngredient = "INSERT INTO ingredients (recipe_id, ingredient, amount) VALUES (?, ?, ?)";
                PreparedStatement pstmtIngredient = conn.prepareStatement(sqlIngredient);
                
                for(int i=0; i < ingredients.length; i++) {
                	System.out.println("ingredient: " + ingredients[i] + ", amount: " + amounts[i]);
                	pstmtIngredient.setInt(1, recipeId);
                    pstmtIngredient.setString(2, ingredients[i]);
                    pstmtIngredient.setString(3, amounts[i]);
                    pstmtIngredient.addBatch();
                }
                
         
                pstmtIngredient.executeBatch();
                pstmtIngredient.close();
            }
            System.out.println("Inserted recipe ID: " + recipeId);


            
            if(tags != null) {
                String sqlTag = "INSERT INTO recipe_tags (recipe_id, tag) VALUES (?, ?)";
                PreparedStatement pstmtTag = conn.prepareStatement(sqlTag);
                for(String tag : tags) {
                    pstmtTag.setInt(1, recipeId);
                    pstmtTag.setString(2, tag);
                    pstmtTag.addBatch();
                }
                pstmtTag.executeBatch();
                pstmtTag.close();
            }

            pstmtRecipe.close();
            conn.close();

            response.sendRedirect("main.jsp");

        } catch (Exception e) {
        	 e.printStackTrace();
        	request.setAttribute("errorMsg", e.toString());
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
}
