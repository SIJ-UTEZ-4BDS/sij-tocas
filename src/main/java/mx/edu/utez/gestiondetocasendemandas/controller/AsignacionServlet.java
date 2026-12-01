package mx.edu.utez.gestiondetocasendemandas.controller;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListaSalasDto;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListasMagistradosDto;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.SalaBean;
import mx.edu.utez.gestiondetocasendemandas.service.MagistradoService;
import mx.edu.utez.gestiondetocasendemandas.service.SalaService;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/AsignacionServlet")
public class AsignacionServlet extends HttpServlet {

    private final SalaService salaService = new SalaService();
    private final MagistradoService magService = new MagistradoService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null || action.isBlank()) action = "listar";

        switch (action) {
            case "editar":
                mostrarEdicion(req, res);
                break;
            case "desasignar":
                desasignar(req, res);
                break;
            default:
                listar(req, res);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");

        if ("asignar".equals(action)) {
            asignar(req, res);
        } else if ("actualizar".equals(action)) {
            actualizar(req, res);
        } else {
            res.sendRedirect(req.getContextPath() + "/AsignacionServlet?action=listar");
        }
    }

    private void listar(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        List<ListaSalasDto> todasLasSalas = salaService.listarSalasConDetalle();
        List<ListaSalasDto> asignaciones = todasLasSalas.stream()
                .filter(s -> "asignada".equalsIgnoreCase(s.getEstado()))
                .collect(Collectors.toList());

        List<ListaSalasDto> salasDisponibles = todasLasSalas.stream()
                .filter(s -> "sinAsignar".equalsIgnoreCase(s.getEstado()))
                .collect(Collectors.toList());

        List<ListasMagistradosDto> magistradosActivos = magService.listarTodos().stream()
                .filter(m -> m.getEstado() == 1)
                .collect(Collectors.toList());

        req.setAttribute("listaAsignaciones", asignaciones);
        req.setAttribute("salasDisponibles", salasDisponibles);
        req.setAttribute("magistradosActivos", magistradosActivos);
        req.setAttribute("fechaHoy", LocalDate.now().toString());
        req.getRequestDispatcher("/admin-asignaciones.jsp").forward(req, res);
    }

    private void mostrarEdicion(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        Long idSala = parseLongOrNull(req.getParameter("idSala"));
        if (idSala == null) {
            res.sendRedirect(req.getContextPath() + "/AsignacionServlet?action=listar");
            return;
        }

        SalaBean salaActual = salaService.buscarPorId(idSala);
        List<ListaSalasDto> salasActivas = salaService.listarSalasConDetalle().stream()
                .filter(s -> !"inactiva".equalsIgnoreCase(s.getEstado()))
                .collect(Collectors.toList());

        List<ListasMagistradosDto> magistradosActivos = magService.listarTodos().stream()
                .filter(m -> m.getEstado() == 1)
                .collect(Collectors.toList());

        req.setAttribute("salaActual", salaActual);
        req.setAttribute("listaSalasActivas", salasActivas);
        req.setAttribute("listaMagistradosActivos", magistradosActivos);
        req.setAttribute("fechaHoy", LocalDate.now().toString());
        req.getRequestDispatcher("/admin-asignaciones-editar.jsp").forward(req, res);
    }

    private void asignar(HttpServletRequest req, HttpServletResponse res) throws IOException {
        HttpSession session = req.getSession();
        try {
            Long idSala = parseLongOrNull(req.getParameter("idSala"));
            Long idMagistrado = parseLongOrNull(req.getParameter("idMagistrado"));

            if (salaService.asignacion(idSala, idMagistrado)) {
                session.setAttribute("okMsg", "Magistrado asignado a la sala correctamente.");
            } else {
                session.setAttribute("errorMsg", "No se pudo realizar la asignación.");
            }
        } catch (IllegalArgumentException e) {
            session.setAttribute("errorMsg", e.getMessage());
        }
        res.sendRedirect(req.getContextPath() + "/AsignacionServlet?action=listar");
    }

    private void actualizar(HttpServletRequest req, HttpServletResponse res) throws IOException {
        HttpSession session = req.getSession();
        try {
            Long idSalaAnterior = parseLongOrNull(req.getParameter("idSalaAnterior"));
            Long idSalaNueva = parseLongOrNull(req.getParameter("idSala"));
            Long idMagistrado = parseLongOrNull(req.getParameter("idMagistrado"));

            if (idSalaAnterior != null && !idSalaAnterior.equals(idSalaNueva)) {
                salaService.desasignar(idSalaAnterior);
            }

            if (salaService.asignacion(idSalaNueva, idMagistrado)) {
                session.setAttribute("okMsg", "Asignación actualizada correctamente.");
            } else {
                session.setAttribute("errorMsg", "No se pudo actualizar la asignación.");
            }
        } catch (IllegalArgumentException e) {
            session.setAttribute("errorMsg", e.getMessage());
        }
        res.sendRedirect(req.getContextPath() + "/AsignacionServlet?action=listar");
    }

    private void desasignar(HttpServletRequest req, HttpServletResponse res) throws IOException {
        HttpSession session = req.getSession();
        try {
            Long idSala = parseLongOrNull(req.getParameter("idSala"));
            if (salaService.desasignar(idSala)) {
                session.setAttribute("okMsg", "Sala desasignada correctamente.");
            } else {
                session.setAttribute("errorMsg", "No se pudo desasignar la sala.");
            }
        } catch (IllegalArgumentException e) {
            session.setAttribute("errorMsg", e.getMessage());
        }
        res.sendRedirect(req.getContextPath() + "/AsignacionServlet?action=listar");
    }

    private Long parseLongOrNull(String val) {
        if (val == null || val.isBlank()) return null;
        try {
            return Long.parseLong(val.trim());
        } catch (NumberFormatException e) {
            return null;
        }
    }
}