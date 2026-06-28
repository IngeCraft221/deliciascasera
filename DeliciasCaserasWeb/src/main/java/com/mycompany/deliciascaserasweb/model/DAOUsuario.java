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
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class DAOUsuario {

    Connection con;

    public DAOUsuario() {
        con = ConexionDB.getConnection();
    }

    // 🔥 REGISTRAR USUARIO (CORREGIDO)
    public void registrar(Usuario u) {

        try {
            String sql = "INSERT INTO usuarios(nombre, email, password) VALUES (?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, u.getNombre());
            ps.setString(2, u.getEmail());
            ps.setString(3, u.getPassword());

            int filas = ps.executeUpdate();

            System.out.println("✔ USUARIO INSERTADO: " + filas);

            ps.close();

        } catch (Exception e) {
            System.out.println("❌ ERROR REGISTRAR USUARIO: " + e.getMessage());
        }
    }

    // 🔥 LOGIN (CORREGIDO)
    public Usuario login(String email, String password) {

        Usuario u = null;

        try {
            String sql = "SELECT * FROM usuarios WHERE email=? AND password=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                u = new Usuario();

                u.setId(rs.getInt("id"));
                u.setNombre(rs.getString("nombre"));
                u.setEmail(rs.getString("email"));
                u.setPassword(rs.getString("password"));
            }

            rs.close();
            ps.close();

        } catch (Exception e) {
            System.out.println("❌ ERROR LOGIN: " + e.getMessage());
        }

        return u;
    }
}