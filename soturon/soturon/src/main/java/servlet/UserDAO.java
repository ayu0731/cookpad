package servlet;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

public class UserDAO {

    public void insert(User user) throws Exception {
        Class.forName("org.h2.Driver");
        Connection conn = DriverManager.getConnection(
            "jdbc:h2:tcp://localhost/~/soturon", "sa", "");

        String sql = "INSERT INTO USER_ACCOUNT (user_id, pass, name, phone, gender) VALUES (?, ?, ?, ?, ?)";
        PreparedStatement stmt = conn.prepareStatement(sql);

        stmt.setString(1, user.getuser_id());
        stmt.setString(2, user.getpass());
        stmt.setString(3, user.getname());
        stmt.setString(4, user.getphone());
        stmt.setString(5, user.getgender());

        stmt.executeUpdate();
        stmt.close();
        conn.close();
    }
}