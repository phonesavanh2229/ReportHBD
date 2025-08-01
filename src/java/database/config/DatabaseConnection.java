package database.config;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.ResourceBundle;

public class DatabaseConnection {

    public static Connection getConnection() throws SQLException {
        ResourceBundle bundle = ResourceBundle.getBundle("config");
        String URL = bundle.getString("URL");
        String user = bundle.getString("USER");
        String password = bundle.getString("PASSWORD");
        try {
            Class.forName("org.mariadb.jdbc.Driver"); 

        } catch (ClassNotFoundException e) {
            throw new SQLException("MariaDB JDBC Driver not found.", e);
        }

        return DriverManager.getConnection(URL, user, password);
    }
    public static void main(String[] args) {
        try (Connection conn = DatabaseConnection.getConnection()) {
            if (conn != null && !conn.isClosed()) {
                System.out.println("✅ Connection to MariaDB successful!");
            } else {
                System.out.println("❌ Connection failed.");
            }
        } catch (SQLException e) {
            System.err.println("❌ Database connection error:");
            e.printStackTrace();
        }
    }
}
