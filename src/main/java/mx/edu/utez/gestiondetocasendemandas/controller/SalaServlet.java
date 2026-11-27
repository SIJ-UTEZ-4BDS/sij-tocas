package mx.edu.utez.gestiondetocasendemandas.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.SalaBean;
import mx.edu.utez.gestiondetocasendemandas.service.SalaService;

import java.io.IOException;

@WebServlet(urlPatterns = {"", "/salas"})
public class SalaServlet extends HttpServlet {
    SalaService service=new SalaService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) {
            action = "inicio";
        }
        switch (action) {
            case "inicio":
                inicio(req, res);
                break;
            case "listar":
                break;
            case "nuevo":
                break;
            case "editar":
                Long idEditar = Long.parseLong(req.getParameter("id"));
                SalaBean salaEditar = service.buscarPorId(idEditar);
                break;
            case "asignar":
                break;
            default:
                inicio(req, res);
                break;
        }
    }

    public void inicio(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        int totalAsignadas=service.contarSalasPorEstado("Activo");
        int totalInactivas=service.contarSalasPorEstado("Inactivo");
        req.setAttribute("activas",totalAsignadas);
        req.setAttribute("inactivas",totalInactivas);
        req.getRequestDispatcher("principalAdmin.jsp").forward(req, res);
    }
}
