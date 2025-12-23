package com.tap.util;

import java.sql.Connection;
import java.sql.DriverManager;

public class DOA_connection {

    private static final String URL =
        "jdbc:mysql://localhost:3306/deo_design"
      + "?useSSL=false"
      + "&allowPublicKeyRetrieval=true"
      + "&serverTimezone=UTC";

    private static final String USER = "root";
    private static final String PASSWORD = "1037";

    static {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            System.out.println("✅ MySQL Driver Loaded");
        } catch (ClassNotFoundException e) {
            System.out.println("❌ MySQL Driver NOT Found");
            e.printStackTrace();
        }
    }

    public static Connection getConnection() {
        try {
            return DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (Exception e) {
            System.out.println("❌ DB Connection Failed");
            e.printStackTrace();
            return null; // we’ll guard against this below
        }
    }
}
