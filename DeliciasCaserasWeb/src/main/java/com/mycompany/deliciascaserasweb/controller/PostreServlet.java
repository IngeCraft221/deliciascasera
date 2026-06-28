/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.deliciascaserasweb.controller;

import com.mycompany.deliciascaserasweb.model.DAOPostre;
import com.mycompany.deliciascaserasweb.model.postre;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "PostreServlet", urlPatterns = {"/PostreServlet"})
public class PostreServlet extends HttpServlet {

    DAOPostre dao = new DAOPostre();

    // 🔐 VALIDAR SESIÓN
    private boolean validarSesion(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession sesion = request.getSession(false);

        if (sesion == null || sesion.getAttribute("usuario") == null) {
            response.sendRedirect("login.jsp");
            return false;
        }
        return true;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!validarSesion(request, response)) return;

        String action = request.getParameter("action");

        if (action == null) action = "listar";

        switch (action) {

            case "listar":
                listar(request, response);
                break;

            case "eliminar":
                eliminar(request, response);
                break;

            case "editar":
                editar(request, response);
                break;

            default:
                listar(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!validarSesion(request, response)) return;

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if (action == null) action = "guardar";

        switch (action) {

            case "guardar":
                guardar(request, response);
                break;

            case "actualizar":
                actualizar(request, response);
                break;
        }
    }

    // 🔥 LISTAR (ENVÍA DATOS AL DASHBOARD)
    private void listar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<postre> lista = dao.listar();

        request.setAttribute("lista", lista);

        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }

    // 🔥 GUARDAR
    private void guardar(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {
            postre p = new postre();

            p.setNombre(request.getParameter("nombre"));
            p.setDescripcion(request.getParameter("descripcion"));
            p.setPrecio(Double.parseDouble(request.getParameter("precio")));
            p.setStock(Integer.parseInt(request.getParameter("stock")));

            dao.agregar(p);

            response.sendRedirect("PostreServlet?action=listar&msg=ok");

        } catch (Exception e) {
            System.out.println("ERROR GUARDAR: " + e.getMessage());
            response.sendRedirect("PostreServlet?action=listar&msg=error");
        }
    }

    // 🔥 ELIMINAR
    private void eliminar(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));

            dao.eliminar(id);

            response.sendRedirect("PostreServlet?action=listar&msg=deleted");

        } catch (Exception e) {
            System.out.println("ERROR ELIMINAR: " + e.getMessage());
            response.sendRedirect("PostreServlet?action=listar&msg=error");
        }
    }

    // 🔥 EDITAR
    private void editar(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));

            postre p = dao.obtenerPorId(id);

            request.setAttribute("postre", p);

            request.getRequestDispatcher("editarPostre.jsp").forward(request, response);

        } catch (Exception e) {
            System.out.println("ERROR EDITAR: " + e.getMessage());
            response.sendRedirect("PostreServlet?action=listar&msg=error");
        }
    }

    // 🔥 ACTUALIZAR
    private void actualizar(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {
            postre p = new postre();

            p.setId(Integer.parseInt(request.getParameter("id")));
            p.setNombre(request.getParameter("nombre"));
            p.setDescripcion(request.getParameter("descripcion"));
            p.setPrecio(Double.parseDouble(request.getParameter("precio")));
            p.setStock(Integer.parseInt(request.getParameter("stock")));

            dao.actualizar(p);

            response.sendRedirect("PostreServlet?action=listar&msg=updated");

        } catch (Exception e) {
            System.out.println("ERROR ACTUALIZAR: " + e.getMessage());
            response.sendRedirect("PostreServlet?action=listar&msg=error");
        }
    }
}