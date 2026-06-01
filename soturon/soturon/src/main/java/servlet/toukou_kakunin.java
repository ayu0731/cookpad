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

        // パラメータ取得
        String recipeName = request.getParameter("recipeName");
        String[] ingredients = request.getParameterValues("ingredient[]");
        String[] amounts = request.getParameterValues("amount[]");
        String genre = request.getParameter("genre");
        String[] tags = request.getParameterValues("tag");
        String step = request.getParameter("step");

        // 画像はここではファイル名は扱わず、確認画面でのプレビューも省略
        // 確認画面で「画像は投稿時にアップロードされます」と表示する想定

        // リクエストに属性をセット
        request.setAttribute("recipeName", recipeName);
        request.setAttribute("ingredients", ingredients);
        request.setAttribute("amounts", amounts);
        request.setAttribute("genre", genre);
        request.setAttribute("tags", tags);
        request.setAttribute("step", step);
        
        
        System.out.println("ingredients: " + Arrays.toString(ingredients));
        System.out.println("amounts: " + Arrays.toString(amounts));
        // セッションにuser_idは保持されている想定
        HttpSession session = request.getSession();
        String user_id = (String) session.getAttribute("user_id");
        request.setAttribute("user_id", user_id);

        // 確認画面JSPへフォワード
        RequestDispatcher dispatcher = request.getRequestDispatcher("toukou_kakunin.jsp");
        dispatcher.forward(request, response);
    }
}
