/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.deliciascaserasweb.controller;

import com.mycompany.deliciascaserasweb.model.DAOUsuario;
import com.mycompany.deliciascaserasweb.model.Usuario;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet(name = "UsuarioServlet", urlPatterns = {"/UsuarioServlet"})
public class UsuarioServlet extends HttpServlet {

    DAOUsuario dao = new DAOUsuario();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        if (action == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        switch (action) {

            case "registrar":
                registrar(request, response);
                break;

            case "login":
                login(request, response);
                break;

            case "logout":
                logout(request, response);
                break;

            default:
                response.sendRedirect("login.jsp");
        }
    }

    // 🔥 REGISTRO MEJORADO
    private void registrar(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        System.out.println("➡ ENTRO AL REGISTRO");

        Usuario u = new Usuario();
        u.setNombre(request.getParameter("nombre"));
        u.setEmail(request.getParameter("email"));
        u.setPassword(request.getParameter("password"));

        try {
            dao.registrar(u);

            // ✔ registro exitoso
            response.sendRedirect("login.jsp?success=1");

        } catch (Exception e) {
            System.out.println("❌ ERROR REGISTRO: " + e.getMessage());
            response.sendRedirect("registro.jsp?error=1");
        }
    }

    // 🔥 LOGIN MEJORADO CON MENSAJES
    private void login(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        try {
            Usuario u = dao.login(email, password);

            if (u != null) {

                HttpSession session = request.getSession();
                session.setAttribute("usuario", u);

                // ✔ login exitoso → dashboard
                response.sendRedirect("dashboard.jsp?msg=login_ok");

            } else {

                request.setAttribute("error", "❌ Usuario o contraseña incorrectos");
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }

        } catch (Exception e) {
            System.out.println("❌ ERROR LOGIN: " + e.getMessage());
            request.setAttribute("error", "Error en el sistema, intenta nuevamente");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }

    // 🔥 LOGOUT SEGURO
    private void logout(HttpServletRequest request, HttpServletResponse response)
        throws IOException {

    HttpSession session = request.getSession(false);

    if (session != null) {
        session.removeAttribute("usuario"); // opcional (más control)
        session.invalidate();              // cierra sesión completamente
    }

    response.sendRedirect(request.getContextPath() + "/login.jsp?logout=1");
} }