package data;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnect {
    private static Connection conn;

    public static Connection getConnection() {
        try {
            if (conn == null || conn.isClosed()) {
                Class.forName("com.mysql.cj.jdbc.Driver");
                conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/duynguyen0407_myshop?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC",
                    "duynguyen0407_shopuser",
                    "Duy_472004"
                );
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return conn;
    }
}