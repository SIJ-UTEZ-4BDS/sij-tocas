package mx.edu.utez.gestiondetocasendemandas.controller;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/AsignacionServlet")
public class AsignacionServlet extends HttpServlet {

    private static final String LISTA  = "/admin-asignaciones.jsp";
    private static final String EDITAR = "/admin-asignaciones-editar.jsp";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String vista = "editar".equals(request.getParameter("accion")) ? EDITAR : LISTA;
        request.getRequestDispatcher(vista).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        // TODO: lógica de negocio (registrar / actualizar) pendiente.
        response.sendRedirect(request.getContextPath() + LISTA);
    }
}