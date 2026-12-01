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
import java.util.List;@WebServlet("/SalaServlet")
public class SalaServlet extends HttpServlet {

    private final SalaService salaService = new SalaService();
    private final MagistradoService magistradoService = new MagistradoService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null || action.isBlank()) {
            action = "listar";
        }

        switch (action) {
            case "listar":
                listar(req, res);
                break;
            case "editar":
                mostrarEdicion(req, res);
                break;
            case "asignaciones":
                mostrarAsignaciones(req, res);
                break;
            case "desasignar":
                desasignar(req, res);
                break;
            case "cambiarEstado":
                cambiarEstado(req, res);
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
        if ("registrar".equals(action)) {
            registrar(req, res);
        } else if ("actualizar".equals(action)) {
            actualizar(req, res);
        } else if ("asignar".equals(action)) {
            asignar(req, res);
        } else {
            res.sendRedirect(req.getContextPath() + "/SalaServlet?action=listar");
        }
    }

    private void listar(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String filtro = req.getParameter("texto");
        List<ListaSalasDto> lista = (filtro != null && !filtro.isBlank())
                ? salaService.listarSalasConDetalle(filtro.trim())
                : salaService.listarSalasConDetalle();

        req.setAttribute("listaSalas", lista);
        req.setAttribute("listaDistritos", salaService.listarDistritos());
        req.setAttribute("fechaHoy", LocalDate.now().toString());
        req.setAttribute("listaMaterias", salaService.listarMaterias());
        req.getRequestDispatcher("/admin-salas.jsp").forward(req, res);
    }

    private void mostrarAsignaciones(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String filtro = req.getParameter("texto");
        List<ListaSalasDto> salas = (filtro != null && !filtro.isBlank())
                ? salaService.listarSalasConDetalle(filtro.trim())
                : salaService.listarSalasConDetalle();

        List<ListaSalasDto> salasActivas = salas.stream()
                .filter(s -> s.getEstado() == null || !"inactiva".equalsIgnoreCase(s.getEstado().trim()))
                .toList();

        List<ListasMagistradosDto> magistrados = magistradoService.listarTodos();

        req.setAttribute("listaSalas", salasActivas);
        req.setAttribute("listaMagistrados", magistrados);
        req.setAttribute("fechaHoy", LocalDate.now().toString());
        req.getRequestDispatcher("/admin-asignaciones.jsp").forward(req, res);
    }
    private void registrar(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        HttpSession session = req.getSession();
        try {
            SalaBean sala = new SalaBean();
            sala.setNombreSala(req.getParameter("nombre"));
            sala.setIdDistrito(parseLongOrNull(req.getParameter("idDistrito")));
            sala.setIdMateria(parseLongOrNull(req.getParameter("idMateria")));

            if (salaService.guardar(sala)) {
                session.setAttribute("okMsg", "Sala registrada correctamente.");
            } else {
                session.setAttribute("errorMsg", "No se pudo guardar la sala.");
            }
        } catch (IllegalArgumentException e) {
            session.setAttribute("errorMsg", e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMsg", "Error inesperado al registrar la sala.");
        }

        res.sendRedirect(req.getContextPath() + "/SalaServlet?action=listar");
    }

    private void asignar(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        HttpSession session = req.getSession();
        try {
            Long idSala = parseLongOrNull(req.getParameter("idSala"));
            Long idMagistrado = parseLongOrNull(req.getParameter("idMagistrado"));

            if (salaService.asignacion(idSala, idMagistrado)) {
                session.setAttribute("okMsg", "Magistrado asignado a la sala correctamente.");
            } else {
                session.setAttribute("errorMsg", "No se pudo completar la asignación.");
            }
        } catch (IllegalArgumentException e) {
            session.setAttribute("errorMsg", e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMsg", "Error inesperado al asignar el magistrado.");
        }

        res.sendRedirect(req.getContextPath() + "/SalaServlet?action=asignaciones");
    }

    private void desasignar(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        HttpSession session = req.getSession();
        try {
            Long idSala = parseLongOrNull(req.getParameter("idSala"));
            if (salaService.desasignar(idSala)) {
                session.setAttribute("okMsg", "Magistrado desasignado de la sala.");
            } else {
                session.setAttribute("errorMsg", "No se pudo desasignar al magistrado.");
            }
        } catch (IllegalArgumentException e) {
            session.setAttribute("errorMsg", e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMsg", "Error inesperado al desasignar.");
        }

        res.sendRedirect(req.getContextPath() + "/SalaServlet?action=asignaciones");
    }

    private void mostrarEdicion(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        try {
            Long idSala = parseLongOrNull(req.getParameter("idSala"));
            if (idSala == null || idSala <= 0) {
                req.getSession().setAttribute("errorMsg", "ID de sala inválido.");
                res.sendRedirect(req.getContextPath() + "/SalaServlet?action=listar");
                return;
            }

            SalaBean sala = salaService.buscarPorId(idSala);
            if (sala == null) {
                req.getSession().setAttribute("errorMsg", "La sala solicitada no existe.");
                res.sendRedirect(req.getContextPath() + "/SalaServlet?action=listar");
                return;
            }

            ListaSalasDto detalle = salaService.listarSalasConDetalle().stream()
                    .filter(s -> idSala.equals(s.getIdSala()))
                    .findFirst()
                    .orElse(null);

            req.setAttribute("salaEditar", sala);
            req.setAttribute("listaDistritos", salaService.listarDistritos());
            req.setAttribute("listaMaterias", salaService.listarMaterias());
            req.setAttribute("nombreMagistradoAsignado",
                    (detalle != null && detalle.getNombreMagistrado() != null)
                            ? detalle.getNombreMagistrado()
                            : "Sin magistrado asignado");
            req.setAttribute("ubicacionSala",
                    (detalle != null && detalle.getUbicacionTexto() != null)
                            ? detalle.getUbicacionTexto()
                            : "Sede Judicial · Sincronizada con Oficialía");
            req.setAttribute("fechaHoy", LocalDate.now().toString());

            req.getRequestDispatcher("/admin-salas-editar.jsp").forward(req, res);
        } catch (Exception e) {
            e.printStackTrace();
            req.getSession().setAttribute("errorMsg", e.getMessage());
            res.sendRedirect(req.getContextPath() + "/SalaServlet?action=listar");
        }
    }

    private void actualizar(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        HttpSession session = req.getSession();
        try {
            SalaBean sala = new SalaBean();
            sala.setIdSala(parseLongOrNull(req.getParameter("idSala")));
            sala.setNombreSala(req.getParameter("nombre"));
            sala.setIdDistrito(parseLongOrNull(req.getParameter("idDistrito")));
            sala.setIdMateria(parseLongOrNull(req.getParameter("idMateria")));
            sala.setEstado(req.getParameter("estado"));

            if (salaService.actualizar(sala)) {
                session.setAttribute("okMsg", "Sala actualizada correctamente.");
            } else {
                session.setAttribute("errorMsg", "No se pudo actualizar la sala.");
            }
        } catch (IllegalArgumentException e) {
            session.setAttribute("errorMsg", e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMsg", "Error inesperado al actualizar la sala.");
        }

        res.sendRedirect(req.getContextPath() + "/SalaServlet?action=listar");
    }

    private void cambiarEstado(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        HttpSession session = req.getSession();
        try {
            Long idSala = parseLongOrNull(req.getParameter("id"));
            String nuevoEstado = req.getParameter("estado");

            if (salaService.cambiarEstado(idSala, nuevoEstado)) {
                session.setAttribute("okMsg", "Estado de la sala actualizado.");
            } else {
                session.setAttribute("errorMsg", "No se pudo cambiar el estado.");
            }
        } catch (IllegalArgumentException e) {
            session.setAttribute("errorMsg", e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("errorMsg", "Error inesperado al cambiar el estado.");
        }

        res.sendRedirect(req.getContextPath() + "/SalaServlet?action=listar");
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