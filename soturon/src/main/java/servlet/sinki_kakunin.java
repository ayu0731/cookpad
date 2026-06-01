package servlet;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/sinki_kakunin")
public class sinki_kakunin extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        String user_id = request.getParameter("user_id");
        String name = request.getParameter("name");
        String pass = request.getParameter("pass");
        
        
        String errorMsg = "";
        if(user_id == null || user_id.isEmpty()) {
            errorMsg += "ユーザーIDが入力されていません<br>";
        }
        if(name == null || name.isEmpty()) {
            errorMsg += "名前が入力されていません<br>";
        }
        if(pass == null || pass.isEmpty()) {
            errorMsg += "パスワードが入力されていません<br>";
        }
        
        
        
        HttpSession session = request.getSession();
        session.setAttribute("username", name);
        session.setAttribute("reg_user_id", user_id);
        session.setAttribute("reg_pass", pass);
        
        if(!errorMsg.isEmpty()) {
            request.setAttribute("errorMsg", errorMsg);
            RequestDispatcher dispatcher = request.getRequestDispatcher("sinki.jsp"); 
            dispatcher.forward(request, response);
            return;
        }

        
        RequestDispatcher dispatcher = request.getRequestDispatcher("sinki_kakunin.jsp");
        dispatcher.forward(request, response);
    }
}
