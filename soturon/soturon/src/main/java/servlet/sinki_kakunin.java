package servlet;

import java.io.IOException;
import java.io.PrintWriter;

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
    
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		request.setCharacterEncoding("UTF-8");
	    String user_id = request.getParameter("user_id");
	    String name = request.getParameter("name");
	    String pass = request.getParameter("pass");
	    String phone = request.getParameter("phone");
	    String gender = request.getParameter("gender");
	    
	    String errorMsg = "";
	    if(user_id == null || user_id.length() == 0) {
	    	errorMsg += "ユーザーIDが入力されていません<br>";
	    }
	    if(name == null || name.length() == 0) {
	    	errorMsg += "名前が入力されていません<br>";
	    }
	    if(pass == null || pass.length() == 0) {
	    	errorMsg += "パスワードが入力されていません<br>";
	    }
	    if(phone == null || phone.length() == 0) {
	    	errorMsg += "電話番号が入力されていません<br>";
	    }
	    if(gender == null || gender.length() == 0) {
	    	errorMsg += "性別が入力されていません<br>";
	    } else {
	    	if(gender.equals("0")) {gender = "男性";}
	    	else if(gender.equals("1")) {gender = "女性";}
	    }
	    
	    String msg = name + "さんを登録しました";
	    if(errorMsg.length() != 0) {
	    	msg = errorMsg;
	    }
	    
	    response.setContentType("text/html; charset=UTF-8");
	    PrintWriter out = response.getWriter();
	    if(errorMsg.length() != 0) {
	    	out.println("<p>" + msg + "</p>");
	    }
	    
	    
	    HttpSession session = request.getSession();
        session.setAttribute("username", name);
        session.setAttribute("reg_email", user_id);
        session.setAttribute("reg_phone", phone);
        session.setAttribute("reg_pass", pass);
        session.setAttribute("reg_gender", gender);
        
        RequestDispatcher dispatcher = request.getRequestDispatcher("sinki_kakunin.jsp");
        dispatcher.forward(request, response);
        
        
    }
}






