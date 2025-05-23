package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private static final String URL = "jdbc:mysql://localhost:3306/SellOutEasyTrack_SQL";
    private static final String USER = "kevin";
    private static final String PASSWORD = "COLOQUE_AQUI_A_SENHA_DO_ENV";

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
