package com.mobilestore.dao;

import java.sql.*;

public class DBConnection {
    private static Connection con;
    public static Connection getConnection() {
        try {
            if (con == null || con.isClosed()) {
                Class.forName("com.mysql.cj.jdbc.Driver");
                con = DriverManager.getConnection("jdbc:mysql://localhost:3306/mobilestore", "root", "");
           System.out.println("✅ Database connected successfully!");
            }
        } catch (ClassNotFoundException e) {
            System.err.println("❌ JDBC Driver not found. Add mysql-connector-j.jar to WEB-INF/lib.");
            e.printStackTrace();
        } catch (SQLException e) {
            System.err.println("❌ Database connection failed due to SQL error:");
            e.printStackTrace();
        }
        return con;
    }
}
