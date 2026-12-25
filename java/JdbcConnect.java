import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;

/** Connects to the Oracle database through JDBC and prints every player. */
public class JdbcConnect {
    public static void main(String[] args) {
        String url = env("DB_URL", "jdbc:oracle:thin:@localhost:1521:xe");
        String user = env("DB_USER", "system");
        String password = env("DB_PASSWORD", "");   // never write the password in the code

        try (Connection con = DriverManager.getConnection(url, user, password);
             Statement smt = con.createStatement();
             ResultSet rs = smt.executeQuery("SELECT * FROM player_info")) {
            while (rs.next()) {
                System.out.println("Player ID   : " + rs.getInt("player_id"));
                System.out.println("Full Name   : " + rs.getString("full_name"));
                System.out.println("Jersey Name : " + rs.getString("jersey_name"));
                System.out.println("Email ID    : " + rs.getString("email_id"));
                System.out.println("Team ID     : " + rs.getInt("team_id"));
                System.out.println();
            }
        } catch (SQLException e) {
            System.out.println("Database error: " + e.getMessage());
        }
    }

    private static String env(String name, String fallback) {
        String value = System.getenv(name);
        return value == null ? fallback : value;
    }
}
