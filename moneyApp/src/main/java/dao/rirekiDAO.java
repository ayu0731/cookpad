package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import model.rireki;

public class rirekiDAO {
	
	private final String JDBC_URL = "jdbc:h2:tcp://localhost/~/moneyApp";
	private final String DB_USER = "sa";
	private final String DB_PASS = "password";

	public List<rireki> findAll() {
		List<rireki> rirekiList = new ArrayList<>();

		try {
			Class.forName("org.h2.Driver");
		} catch (ClassNotFoundException e) {
			throw new IllegalStateException("JDBCドライバを読み込めませんでした", e);
		}

		try (Connection conn = DriverManager.getConnection(JDBC_URL, DB_USER, DB_PASS)) {
			String sql = "SELECT * FROM HISTORY ORDER BY REGISTERED_DATE ASC";
			PreparedStatement pStmt = conn.prepareStatement(sql);
			ResultSet rs = pStmt.executeQuery();

			while (rs.next()) {
				int HISTORY_NO = rs.getInt("HISTORY_NO");
				String USER_ID = rs.getString("USER_ID");
				String REGISTERED_DATE = rs.getString("REGISTERED_DATE");
				int CATEGORY_NO = rs.getInt("CATEGORY_NO");
				int PRICE = rs.getInt("PRICE");
				String NOTE = rs.getString("NOTE");

				rireki rireki = new rireki(HISTORY_NO, USER_ID, REGISTERED_DATE, CATEGORY_NO, PRICE, NOTE);
				rirekiList.add(rireki);
			}
		} catch (SQLException e) {
			e.printStackTrace();
			return null;
		}
		return rirekiList;
	}
}
