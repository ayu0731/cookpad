package servlet;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import model.rireki;
import model.rirekiLogic;

@WebServlet("/rirekiServlet")
public class rirekiServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		// ビジネスロジックを使って、履歴リストを取得
		rirekiLogic logic = new rirekiLogic();
		List<rireki> rirekiList = logic.execute();

		// JSP に渡すため、リクエストスコープに保存
		request.setAttribute("rireki", rirekiList);

		// rireki.jsp にフォワード
		RequestDispatcher dispatcher = request.getRequestDispatcher("/WEB-INF/jsp/rireki.jsp");
		dispatcher.forward(request, response);
	}
}
