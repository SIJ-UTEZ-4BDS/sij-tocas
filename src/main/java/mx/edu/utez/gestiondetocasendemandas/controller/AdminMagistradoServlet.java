package mx.edu.utez.gestiondetocasendemandas.controller;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import mx.edu.utez.gestiondetocasendemandas.model.UsuarioBean;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListaSalasDto;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListasMagistradosDto;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.MagistradoBean;
import mx.edu.utez.gestiondetocasendemandas.service.MagistradoService;
import mx.edu.utez.gestiondetocasendemandas.service.SalaService;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;
import java.util.stream.Collectors;
@WebServlet("/admin-magistrados")
public class AdminMagistradoServlet extends HttpServlet {

    private final SalaService salaService = new SalaService();
    private final MagistradoService magService = new MagistradoService();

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
            case "cambiarEstado":
                cambiarEstado(req, res);
                break;
            case "inicio":
                principalAdmin(req, res);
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
        } else {
            res.sendRedirect(req.getContextPath() + "/admin-magistrados?action=listar");
        }
    }

    private void listar(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        String filtroTexto = req.getParameter("texto");
        String filtroMateria = req.getParameter("materia");
        String filtroEstado = req.getParameter("estado");

        List<ListasMagistradosDto> lista = (filtroTexto != null && !filtroTexto.isBlank())
                ? magService.listarTodos(filtroTexto.trim())
                : magService.listarTodos();

        if (filtroMateria != null && !filtroMateria.isBlank() && !"todas".equalsIgnoreCase(filtroMateria)) {
            lista = lista.stream()
                    .filter(m -> filtroMateria.equalsIgnoreCase(m.getNombreMateria()))
                    .collect(Collectors.toList());
        }

        if (filtroEstado != null && !filtroEstado.isBlank() && !"todos".equalsIgnoreCase(filtroEstado)) {
            int estadoBuscado = "activo".equalsIgnoreCase(filtroEstado) ? 1 : 0;
            lista = lista.stream()
                    .filter(m -> m.getEstado() == estadoBuscado)
                    .collect(Collectors.toList());
        }

        req.setAttribute("listaMagistrados", lista);
        req.setAttribute("listaMaterias", salaService.listarMaterias());
        req.setAttribute("listaDistritos", salaService.listarDistritos());
        req.setAttribute("fechaHoy", LocalDate.now().toString());
        req.getRequestDispatcher("/admin-magistrados.jsp").forward(req, res);
    }

    private void registrar(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        HttpSession session = req.getSession();
        try {
            UsuarioBean usr = new UsuarioBean();
            usr.setNombreCompleto(req.getParameter("nombre"));
            usr.setCorreo(req.getParameter("correo"));

            MagistradoBean mag = new MagistradoBean();
            mag.setCedula(req.getParameter("cedula"));
            mag.setIdMateria(parseLongOrNull(req.getParameter("idMateria")));
            mag.setUsuario(usr);

            if (magService.guardar(mag)) {
                session.setAttribute("okMsg", "Magistrado registrado correctamente.");
            } else {
                session.setAttribute("errorMsg", "No se pudo guardar el registro del magistrado.");
            }
        } catch (IllegalArgumentException e) {
            session.setAttribute("errorMsg", e.getMessage());
        } catch (Exception e) {
            session.setAttribute("errorMsg", "Error inesperado al registrar al magistrado.");
        }

        res.sendRedirect(req.getContextPath() + "/admin-magistrados?action=listar");
    }

    private void mostrarEdicion(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        try {
            Long id = parseLongOrNull(req.getParameter("id"));
            MagistradoBean mag = magService.buscarPorId(id);

            if (mag == null) {
                req.getSession().setAttribute("errorMsg", "El magistrado solicitado no existe.");
                res.sendRedirect(req.getContextPath() + "/admin-magistrados?action=listar");
                return;
            }

            String nombreMag = (mag.getUsuario() != null) ? mag.getUsuario().getNombreCompleto() : "";
            String salaAsignada = salaService.listarSalasConDetalle().stream()
                    .filter(s -> nombreMag != null && nombreMag.equalsIgnoreCase(s.getNombreMagistrado()))
                    .map(ListaSalasDto::getNombreSala)
                    .findFirst()
                    .orElse("Sin sala asignada");

            req.setAttribute("magistradoEditar", mag);
            req.setAttribute("listaMaterias", salaService.listarMaterias());
            req.setAttribute("listaDistritos", salaService.listarDistritos());
            req.setAttribute("salaAsignada", salaAsignada);
            req.setAttribute("fechaHoy", LocalDate.now().toString());
            req.getRequestDispatcher("/admin-magistrados-editar.jsp").forward(req, res);
        } catch (IllegalArgumentException e) {
            req.getSession().setAttribute("errorMsg", e.getMessage());
            res.sendRedirect(req.getContextPath() + "/admin-magistrados?action=listar");
        }
    }

    private void actualizar(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        HttpSession session = req.getSession();
        try {
            UsuarioBean usr = new UsuarioBean();
            usr.setIdUsuario(parseLongOrNull(req.getParameter("idUsuario")));
            usr.setNombreCompleto(req.getParameter("nombre"));
            usr.setCorreo(req.getParameter("correo"));
            usr.setActivo(parseIntOrDefault(req.getParameter("activo"), 1));

            MagistradoBean mag = new MagistradoBean();
            mag.setId(parseLongOrNull(req.getParameter("idMagistrado")));
            mag.setCedula(req.getParameter("cedula"));
            mag.setIdMateria(parseLongOrNull(req.getParameter("idMateria")));
            mag.setUsuario(usr);

            if (magService.actualizar(mag)) {
                session.setAttribute("okMsg", "Datos del magistrado actualizados.");
            } else {
                session.setAttribute("errorMsg", "No se pudieron actualizar los datos.");
            }
        } catch (IllegalArgumentException e) {
            session.setAttribute("errorMsg", e.getMessage());
        } catch (Exception e) {
            session.setAttribute("errorMsg", "Error inesperado al actualizar.");
        }

        res.sendRedirect(req.getContextPath() + "/admin-magistrados?action=listar");
    }

    private void cambiarEstado(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        HttpSession session = req.getSession();
        try {
            Long idUsuario = parseLongOrNull(req.getParameter("idUsuario"));
            int nuevoEstado = parseIntOrDefault(req.getParameter("estado"), -1);

            if (magService.cambiarEstado(idUsuario, nuevoEstado)) {
                session.setAttribute("okMsg", "Estado del magistrado actualizado.");
            } else {
                session.setAttribute("errorMsg", "No se pudo cambiar el estado.");
            }
        } catch (IllegalArgumentException e) {
            session.setAttribute("errorMsg", e.getMessage());
        } catch (Exception e) {
            session.setAttribute("errorMsg", "Error inesperado al cambiar el estado.");
        }

        res.sendRedirect(req.getContextPath() + "/admin-magistrados?action=listar");
    }
    private void principalAdmin(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        List<ListaSalasDto> salas = salaService.listarSalasConDetalle();
        List<ListasMagistradosDto> magistrados = magService.listarTodos();

        int totalSalas = salas.size();
        long salasActivas = salas.stream()
                .filter(s -> s.getEstado() == null || !"inactiva".equalsIgnoreCase(s.getEstado().trim()))
                .count();
        long salasInactivas = totalSalas - salasActivas;

        long salasAsignadas = salas.stream()
                .filter(s -> {
                    String estado = s.getEstado() != null ? s.getEstado().trim() : "";
                    return !"inactiva".equalsIgnoreCase(estado)
                            && ("asignada".equalsIgnoreCase(estado) || s.getIdMagistrado() != null);
                })
                .count();
        long salasSinAsignar = Math.max(0, salasActivas - salasAsignadas);

        int totalMagistrados = magistrados.size();
        long magActivos = magistrados.stream().filter(m -> m.getEstado() == 1).count();
        long magInactivos = totalMagistrados - magActivos;

        int porcentajeCobertura = (salasActivas > 0)
                ? (int) Math.round((salasAsignadas * 100.0) / salasActivas)
                : 0;

        req.setAttribute("totalSalas", totalSalas);
        req.setAttribute("salasActivas", salasActivas);
        req.setAttribute("salasInactivas", salasInactivas);
        req.setAttribute("salasAsignadas", salasAsignadas);
        req.setAttribute("salasSinAsignar", salasSinAsignar);
        req.setAttribute("totalMagistrados", totalMagistrados);
        req.setAttribute("magActivos", magActivos);
        req.setAttribute("magInactivos", magInactivos);
        req.setAttribute("porcentajeCobertura", porcentajeCobertura);
        req.setAttribute("fechaActualizacion", LocalDate.now().toString());

        req.getRequestDispatcher("/principalAdmin.jsp").forward(req, res);
    }

    private Long parseLongOrNull(String val) {
        if (val == null || val.isBlank()) return null;
        try {
            return Long.parseLong(val.trim());
        } catch (NumberFormatException e) {
            return null;
        }
    }

    private int parseIntOrDefault(String val, int def) {
        if (val == null || val.isBlank()) return def;
        try {
            return Integer.parseInt(val.trim());
        } catch (NumberFormatException e) {
            return def;
        }
    }
}