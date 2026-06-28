package Database;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class Database {
	 private static Connection conn = null;

	    public static Connection getConnection() {
	        try {
	            if (conn == null || conn.isClosed()) {
	        		try {
						Class.forName("com.mysql.jdbc.Driver");
					} catch (ClassNotFoundException e) {
						// TODO Auto-generated catch block
						e.printStackTrace();
					}
	                conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/vtjcc25-25","root","root");
	            }
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	        return conn;
	    }
}

