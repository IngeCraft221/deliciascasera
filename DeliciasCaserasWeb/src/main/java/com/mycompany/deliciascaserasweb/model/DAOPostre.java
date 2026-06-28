/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.deliciascaserasweb.model;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DAOPostre {

    Connection con;

    public DAOPostre() {
        con = ConexionDB.getConnection();
    }

    // 🔹 LISTAR (CON IMAGEN)
    public List<postre> listar() {

        List<postre> lista = new ArrayList<>();

        try {
            String sql = "SELECT * FROM postres";
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                postre p = new postre();

                p.setId(rs.getInt("id"));
                p.setNombre(rs.getString("nombre"));
                p.setDescripcion(rs.getString("descripcion"));
                p.setPrecio(rs.getDouble("precio"));
                p.setStock(rs.getInt("stock"));

                // 🔥 IMAGEN (CLAVE)
                p.setImagen(rs.getBytes("imagen"));

                lista.add(p);
            }

        } catch (Exception e) {
            System.out.println("Error listar postres: " + e.getMessage());
        }

        return lista;
    }

    // 🔹 AGREGAR (CON IMAGEN)
    public void agregar(postre p) {

        try {
            String sql = "INSERT INTO postres(nombre, descripcion, precio, stock, imagen) VALUES (?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, p.getNombre());
            ps.setString(2, p.getDescripcion());
            ps.setDouble(3, p.getPrecio());
            ps.setInt(4, p.getStock());

            // 🔥 IMAGEN
            ps.setBytes(5, p.getImagen());

            ps.executeUpdate();

        } catch (Exception e) {
            System.out.println("Error agregar postre: " + e.getMessage());
        }
    }

    // 🔹 ELIMINAR
    public void eliminar(int id) {

        try {
            String sql = "DELETE FROM postres WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);

            ps.executeUpdate();

        } catch (Exception e) {
            System.out.println("Error eliminar postre: " + e.getMessage());
        }
    }

    // 🔹 OBTENER POR ID (CON IMAGEN)
    public postre obtenerPorId(int id) {

        postre p = new postre();

        try {
            String sql = "SELECT * FROM postres WHERE id=?";
            PreparedStatement ps = con.prepareStatement(sql);
            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                p.setId(rs.getInt("id"));
                p.setNombre(rs.getString("nombre"));
                p.setDescripcion(rs.getString("descripcion"));
                p.setPrecio(rs.getDouble("precio"));
                p.setStock(rs.getInt("stock"));

                // 🔥 IMAGEN
                p.setImagen(rs.getBytes("imagen"));
            }

        } catch (Exception e) {
            System.out.println("Error obtener postre: " + e.getMessage());
        }

        return p;
    }

    // 🔹 ACTUALIZAR (CON IMAGEN)
    public void actualizar(postre p) {

        try {
            String sql = "UPDATE postres SET nombre=?, descripcion=?, precio=?, stock=?, imagen=? WHERE id=?";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, p.getNombre());
            ps.setString(2, p.getDescripcion());
            ps.setDouble(3, p.getPrecio());
            ps.setInt(4, p.getStock());

            // 🔥 IMAGEN
            ps.setBytes(5, p.getImagen());

            ps.setInt(6, p.getId());

            ps.executeUpdate();

        } catch (Exception e) {
            System.out.println("Error actualizar postre: " + e.getMessage());
        }
    }
}