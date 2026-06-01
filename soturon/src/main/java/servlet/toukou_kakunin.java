package servlet;

import java.io.IOException;
import java.util.Arrays;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/toukou_kakunin")
@MultipartConfig
public class toukou_kakunin extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        
        String recipeName = request.getParameter("recipeName");
        String[] ingredients = request.getParameterValues("ingredient[]");
        String[] amounts = request.getParameterValues("amount[]");
        String genre = request.getParameter("genre");
        String[] tags = request.getParameterValues("tag");
        String step = request.getParameter("step");

        
        request.setAttribute("recipeName", recipeName);
        request.setAttribute("ingredients", ingredients);
        request.setAttribute("amounts", amounts);
        request.setAttribute("genre", genre);
        request.setAttribute("tags", tags);
        request.setAttribute("step", step);
        
        
        System.out.println("ingredients: " + Arrays.toString(ingredients));
        System.out.println("amounts: " + Arrays.toString(amounts));

        HttpSession session = request.getSession();
        String user_id = (String) session.getAttribute("user_id");
        request.setAttribute("user_id", user_id);

        
        RequestDispatcher dispatcher = request.getRequestDispatcher("toukou_kakunin.jsp");
        dispatcher.forward(request, response);
    }
}
