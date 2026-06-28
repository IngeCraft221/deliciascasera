/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.deliciascaserasweb.model;

/**
 *
 * @author BRAYAN MORENO
 */



import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConexionDB {

    public static Connection getConnection() {

        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/delicias_caseras?useSSL=false&serverTimezone=UTC",
                "root",
                ""
            );

            System.out.println("✔ CONEXIÓN OK A BD");

        } catch (ClassNotFoundException e) {
            System.out.println("❌ DRIVER NO ENCONTRADO: " + e.getMessage());

        } catch (SQLException e) {
            System.out.println("❌ ERROR MYSQL: " + e.getMessage());
        }

        return con;
    }
}