package mx.edu.utez.gestiondetocasendemandas.controller;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/ResultadoServlet")
public class ResultadoServlet extends HttpServlet {

    private static final String FORMULARIO = "/mag-resultado.jsp";
    private static final String AGENDA     = "/mag-agenda.jsp";

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher(FORMULARIO).forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        // TODO: lógica de negocio (guardar resolución / actualizar estado del toca) pendiente.
        response.sendRedirect(request.getContextPath() + AGENDA);
    }
}