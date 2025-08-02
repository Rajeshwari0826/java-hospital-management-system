/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package database;

import java.sql.Connection;
import java.sql.DriverManager;

public class DatabaseOperation {

    private static Connection connection;

    public static Connection getConnection() {

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            // TODO: Replace with your actual database credentials
            // For security, these should be stored in environment variables or config files
            connection = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/hospital_management",
                    "your_username",
                    "your_password");
        } catch (Exception ex) {
            System.out.println("Database connection error: " + ex);
        }
        return connection;
    }

}