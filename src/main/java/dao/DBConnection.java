package dao;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    private static final String URL  = "jdbc:mysql://localhost:3306/assign1db?useSSL=false&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASS = "gj18ba1641"; //PAssword

    public static Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(URL, USER, PASS);
    }
}