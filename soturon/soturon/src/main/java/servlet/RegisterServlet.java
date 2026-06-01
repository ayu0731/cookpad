package servlet;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession();

        String user_id = (String) session.getAttribute("reg_user_id");
        String pass = (String) session.getAttribute("reg_pass");
        String name = (String) session.getAttribute("username");
        String phone = (String) session.getAttribute("reg_phone");
        String gender = (String) session.getAttribute("reg_gender");
        
        try {
            User user = new User(user_id, pass, name, phone, gender);
            UserDAO dao = new UserDAO();
            dao.insert(user);
             
            session.setAttribute("name", name);

            RequestDispatcher dispatcher = request.getRequestDispatcher("success.jsp");
            dispatcher.forward(request, response);

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}