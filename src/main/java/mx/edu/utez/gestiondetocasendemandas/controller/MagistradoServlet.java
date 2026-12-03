package mx.edu.utez.gestiondetocasendemandas.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import mx.edu.utez.gestiondetocasendemandas.model.dto.DetalleTocaDto;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListaPonenciaDto;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListaTocasDto;
import mx.edu.utez.gestiondetocasendemandas.model.dto.ListarTocasPorHorarioDto;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.MagistradoBean;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.PonenciaBean;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.TocaBean;
import mx.edu.utez.gestiondetocasendemandas.service.MagistradoService;
import mx.edu.utez.gestiondetocasendemandas.service.PonenciaService;
import mx.edu.utez.gestiondetocasendemandas.service.TocaService;

import java.io.IOException;
import java.time.DayOfWeek;
import java.time.LocalDate;
import java.time.LocalTime;
import java.time.YearMonth;
import java.time.format.DateTimeFormatter;
import java.time.format.TextStyle;
import java.util.*;
@WebServlet("/magistrados")
public class MagistradoServlet extends HttpServlet {

    private final MagistradoService magService = new MagistradoService();
    private final TocaService tocService = new TocaService();
    private final PonenciaService ponService = new PonenciaService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        res.setCharacterEncoding("UTF-8");
        res.setContentType("text/html; charset=UTF-8");

        Long idMagistrado = obtenerIdMagistradoSesion(req, res);
        if (idMagistrado == null) return;

        String action = req.getParameter("action");
        if (action == null || action.isBlank()) {
            action = "inicio";
        }

        switch (action) {
            case "inicio":
                inicio(req, res, idMagistrado);
                break;
            case "tocas":
                tocas(req, res, idMagistrado);
                break;
            case "agenda":
                agenda(req, res, idMagistrado);
                break;
            case "resultadoAudiencia":
                mostrarResultadoAudiencia(req, res, idMagistrado);
                break;
            default:
                inicio(req, res, idMagistrado);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        res.setCharacterEncoding("UTF-8");
        res.setContentType("text/html; charset=UTF-8");

        Long idMagistrado = obtenerIdMagistradoSesion(req, res);
        if (idMagistrado == null) return;

        String action = req.getParameter("action");
        if ("programarAudiencia".equals(action)) {
            programarAudiencia(req, res);
        } else if ("cambiarEstadoToca".equals(action)) {
            cambiarEstadoToca(req, res, idMagistrado);
        } else if ("guardarResultadoAudiencia".equals(action)) {
            guardarResultadoAudiencia(req, res, idMagistrado);
        } else if ("crearPonencia".equals(action)) {
            crearPonencia(req, res, idMagistrado);
        } else if ("editarPonencia".equals(action)) {
            editarPonencia(req, res, idMagistrado);
        } else {
            res.sendRedirect(req.getContextPath() + "/magistrados?action=tocas");
        }
    }

    private void inicio(HttpServletRequest req, HttpServletResponse res, Long idMagistrado)
            throws ServletException, IOException {
        if (idMagistrado == null) return;

        MagistradoBean mag = magService.buscarPorId(idMagistrado);
        String saludo = "Magistratura";
        if (mag != null && mag.getUsuario() != null && mag.getUsuario().getNombreCompleto() != null) {
            String[] partes = mag.getUsuario().getNombreCompleto().trim().split("\\s+");
            saludo = (partes.length >= 2) ? ("magistrada/o " + partes[1]) : partes[0];
        }

        int recibidosMes = tocService.contarRecibidasMes(idMagistrado);
        int resueltosMes = tocService.contarResueltosMes(idMagistrado);
        int pendientesFecha = tocService.contarPendientesPorMagistrado(idMagistrado, "porProgramar");
        List<ListarTocasPorHorarioDto> proximasAudiencias = tocService.obtenerProximasAudiencias(idMagistrado);

        LocalDate hoy = LocalDate.now();
        Locale esMX = new Locale("es", "MX");
        String mesActualTexto = hoy.format(DateTimeFormatter.ofPattern("MMMM 'de' yyyy", esMX));
        String rangoFechas = hoy.getDayOfMonth() + "–" + hoy.plusDays(1).getDayOfMonth() + " "
                + hoy.format(DateTimeFormatter.ofPattern("MMM", esMX)).toUpperCase();

        req.setAttribute("hoyDate", hoy);
        req.setAttribute("saludoMagistrado", saludo);
        req.setAttribute("recibidosMes", recibidosMes);
        req.setAttribute("resueltosMes", resueltosMes);
        req.setAttribute("pendientesFecha", pendientesFecha);
        req.setAttribute("proximasAudienciasCount", proximasAudiencias != null ? proximasAudiencias.size() : 0);
        req.setAttribute("listaProximasAudiencias", proximasAudiencias);
        req.setAttribute("mesActualTexto", mesActualTexto);
        req.setAttribute("rangoFechasAudiencias", rangoFechas);

        req.getRequestDispatcher("/mag-inicio.jsp").forward(req, res);
    }

    private void tocas(HttpServletRequest req, HttpServletResponse res, Long idMagistrado)
            throws ServletException, IOException {
        String texto = req.getParameter("texto");
        String estado = req.getParameter("estado");
        String periodo = req.getParameter("periodo");

        if (periodo == null || periodo.isBlank()) {
            periodo = "todos";
        }

        int mes = 0;
        int anio = 0;
        if (periodo.contains("-")) {
            String[] partes = periodo.split("-");
            anio = parseIntOrZero(partes[0]);
            mes = parseIntOrZero(partes[1]);
        }

        List<ListaTocasDto> lista = tocService.obtenerTocasDashboard(idMagistrado, texto, estado, mes, anio);

        Map<String, String> periodosDisponibles = new LinkedHashMap<>();
        Locale localeEs = new Locale("es", "MX");
        YearMonth actual = YearMonth.now();

        for (int m = actual.getMonthValue(); m >= 1; m--) {
            YearMonth ym = YearMonth.of(actual.getYear(), m);
            String nombreMes = ym.getMonth().getDisplayName(TextStyle.FULL, localeEs);
            nombreMes = nombreMes.substring(0, 1).toUpperCase() + nombreMes.substring(1);
            periodosDisponibles.put(ym.toString(), nombreMes + " " + ym.getYear());
        }

        req.setAttribute("periodosDisponibles", periodosDisponibles);

        String idTocaParam = req.getParameter("idToca");
        if (idTocaParam != null && !idTocaParam.isBlank()) {
            try {
                Long idToca = Long.parseLong(idTocaParam.trim());
                DetalleTocaDto detalle = tocService.obtenerDetalleToca(idToca);
                if (detalle != null) {
                    if ("resuelto".equals(detalle.getEstado())) {
                        req.setAttribute("detalleToca", detalle);
                        req.setAttribute("listaPonencias", ponService.listarPonencias(idMagistrado, idToca));
                        req.setAttribute("documentoResolucion", tocService.traerResolucion(idToca, idMagistrado));
                        req.getRequestDispatcher("/mag-resolucion-toca.jsp").forward(req, res);
                        return;
                    }

                    String verDetalle = req.getParameter("detalle");
                    if (!"1".equals(verDetalle)
                            && ("programada".equals(detalle.getEstado()) || "enProceso".equals(detalle.getEstado()))) {
                        cargarDatosResultadoAudiencia(req, idMagistrado, idToca, detalle);
                        req.getRequestDispatcher("/mag-resultado-audiencia.jsp").forward(req, res);
                        return;
                    }
                    req.setAttribute("detalleToca", detalle);
                    req.setAttribute("listaPonencias", ponService.listarPonencias(idMagistrado, idToca));
                }
            } catch (NumberFormatException ignored) { }
        }

        int recibidosMes = tocService.contarRecibidasMes(idMagistrado);
        int resueltosMes = tocService.contarResueltosMes(idMagistrado);
        long pendientesFecha = lista.stream()
                .filter(t -> "porProgramar".equals(t.getEstado()))
                .count();

        req.setAttribute("listaTocas", lista);
        req.setAttribute("recibidosMes", recibidosMes);
        req.setAttribute("pendientesFecha", pendientesFecha);
        req.setAttribute("resueltosMes", resueltosMes);
        req.setAttribute("fechaHoy", LocalDate.now().toString());
        req.setAttribute("estadoActual", (estado != null && !estado.isBlank()) ? estado : "todos");
        req.setAttribute("periodoActual", periodo);

        req.getRequestDispatcher("/mag-tocas.jsp").forward(req, res);
    }

    private void agenda(HttpServletRequest req, HttpServletResponse res, Long idMagistrado)
            throws ServletException, IOException {
        LocalDate hoy = LocalDate.now();
        LocalDate fechaSeleccionada = hoy;

        String fechaParam = req.getParameter("fecha");
        if (fechaParam != null && !fechaParam.isBlank()) {
            try {
                fechaSeleccionada = LocalDate.parse(fechaParam.trim());
            } catch (Exception ignored) { }
        }

        LocalDate lunesSemana = fechaSeleccionada.with(DayOfWeek.MONDAY);
        LocalDate domingoSemana = lunesSemana.plusDays(6);

        List<LocalDate> diasSemana = new ArrayList<>();
        for (int i = 0; i < 7; i++) {
            diasSemana.add(lunesSemana.plusDays(i));
        }

        List<ListarTocasPorHorarioDto> audienciasSemana =
                tocService.obtenerAudienciasSemana(idMagistrado, lunesSemana, domingoSemana);

        List<ListaTocasDto> tocasPendientes =
                tocService.obtenerTocasDashboard(idMagistrado, null, "porProgramar", 0, 0);

        Locale esMX = new Locale("es", "MX");
        String mesAnioTexto = lunesSemana.format(DateTimeFormatter.ofPattern("MMMM 'de' yyyy", esMX));
        String rangoSemanaTexto = lunesSemana.getDayOfMonth() + "–" + domingoSemana.getDayOfMonth() + " de " + mesAnioTexto;

        req.setAttribute("hoyDate", hoy);
        req.setAttribute("fechaSeleccionada", fechaSeleccionada);
        req.setAttribute("semanaAnterior", lunesSemana.minusWeeks(1).toString());
        req.setAttribute("semanaSiguiente", lunesSemana.plusWeeks(1).toString());
        req.setAttribute("diasSemana", diasSemana);
        req.setAttribute("rangoSemanaTexto", rangoSemanaTexto);
        req.setAttribute("listaAudienciasSemana", audienciasSemana);
        req.setAttribute("tocasPendientes", tocasPendientes);

        req.getRequestDispatcher("/mag-agenda.jsp").forward(req, res);
    }

    private void mostrarResultadoAudiencia(HttpServletRequest req, HttpServletResponse res, Long idMagistrado)
            throws ServletException, IOException {
        String idTocaParam = req.getParameter("idToca");
        if (idTocaParam == null || idTocaParam.isBlank()) {
            res.sendRedirect(req.getContextPath() + "/magistrados?action=agenda");
            return;
        }
        try {
            Long idToca = Long.parseLong(idTocaParam.trim());
            DetalleTocaDto detalle = tocService.obtenerDetalleToca(idToca);
            if (detalle == null) {
                req.getSession().setAttribute("errorMsg", "No se encontró el toca seleccionado.");
                res.sendRedirect(req.getContextPath() + "/magistrados?action=agenda");
                return;
            }

            if ("resuelto".equals(detalle.getEstado())) {
                req.setAttribute("detalleToca", detalle);
                req.setAttribute("listaPonencias", ponService.listarPonencias(idMagistrado, idToca));
                req.setAttribute("documentoResolucion", tocService.traerResolucion(idToca, idMagistrado));
                req.getRequestDispatcher("/mag-resolucion-toca.jsp").forward(req, res);
                return;
            }

            cargarDatosResultadoAudiencia(req, idMagistrado, idToca, detalle);
            req.getRequestDispatcher("/mag-resultado-audiencia.jsp").forward(req, res);
        } catch (NumberFormatException e) {
            res.sendRedirect(req.getContextPath() + "/magistrados?action=agenda");
        }
    }

    private void cargarDatosResultadoAudiencia(HttpServletRequest req, Long idMagistrado, Long idToca, DetalleTocaDto detalle) {
        req.setAttribute("detalleToca", detalle);
        req.setAttribute("fechaHoy", LocalDate.now().toString());
        List<ListaPonenciaDto> ponencias = ponService.listarPonencias(idMagistrado, idToca);
        req.setAttribute("listaPonencias", ponencias);
    }

    private void crearPonencia(HttpServletRequest req, HttpServletResponse res, Long idMagistrado)
            throws IOException {
        Long idToca = null;
        try {
            idToca = Long.parseLong(req.getParameter("idToca"));
            PonenciaBean bean = new PonenciaBean();
            bean.setIdToca(idToca);
            bean.setNombrePonencia(req.getParameter("nombrePonencia")); // Si va vacío, PonenciaService genera "Ponencia N"
            bean.setTexto(req.getParameter("textoPonencia"));

            String error = ponService.crearPonencia(bean, idMagistrado);
            if (error != null) {
                req.getSession().setAttribute("errorMsg", error);
            } else {
                req.getSession().setAttribute("okMsg", "Ponencia agregada: " + bean.getNombrePonencia());
            }
        } catch (Exception e) {
            req.getSession().setAttribute("errorMsg", "No se pudo agregar la ponencia.");
        }
        res.sendRedirect(req.getContextPath() + "/magistrados?action=resultadoAudiencia" + (idToca != null ? "&idToca=" + idToca : ""));
    }

    private void editarPonencia(HttpServletRequest req, HttpServletResponse res, Long idMagistrado)
            throws IOException {
        Long idToca = null;
        try {
            idToca = Long.parseLong(req.getParameter("idToca"));
            Long idPonencia = Long.parseLong(req.getParameter("idPonencia"));

            PonenciaBean bean = new PonenciaBean();
            bean.setId(idPonencia);
            bean.setIdToca(idToca);
            bean.setNombrePonencia(req.getParameter("nombrePonencia"));
            bean.setTexto(req.getParameter("textoPonencia"));
            bean.setEstado(req.getParameter("estadoPonencia"));

            String error = ponService.editarPonencia(bean, idMagistrado);
            if (error != null) {
                req.getSession().setAttribute("errorMsg", error);
            } else {
                req.getSession().setAttribute("okMsg", "Ponencia actualizada correctamente.");
            }
        } catch (Exception e) {
            req.getSession().setAttribute("errorMsg", "No se pudo editar la ponencia.");
        }
        res.sendRedirect(req.getContextPath() + "/magistrados?action=resultadoAudiencia" + (idToca != null ? "&idToca=" + idToca : ""));
    }

    private void programarAudiencia(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        String origen = req.getParameter("origen");
        Long idToca = null;
        try {
            idToca = Long.parseLong(req.getParameter("idToca"));
            TocaBean bean = new TocaBean();
            bean.setIdToca(idToca);
            bean.setFechaAudiencia(LocalDate.parse(req.getParameter("fechaAudiencia")));
            bean.setHorario(LocalTime.parse(req.getParameter("horario")));
            bean.setModalidad(req.getParameter("modalidad"));

            String error = tocService.programarAudiencia(bean);
            if (error != null) {
                req.getSession().setAttribute("errorMsg", error);
                if ("resultadoAudiencia".equals(origen)) {
                    res.sendRedirect(req.getContextPath() + "/magistrados?action=resultadoAudiencia&idToca=" + idToca);
                } else {
                    res.sendRedirect(req.getContextPath() + "/magistrados?action=tocas&idToca=" + idToca + "&detalle=1");
                }
                return;
            }

            req.getSession().setAttribute("okMsg", "Audiencia programada correctamente.");
            if ("resultadoAudiencia".equals(origen)) {
                res.sendRedirect(req.getContextPath() + "/magistrados?action=resultadoAudiencia&idToca=" + idToca);
            } else {
                res.sendRedirect(req.getContextPath() + "/magistrados?action=tocas");
            }
        } catch (Exception e) {
            req.getSession().setAttribute("errorMsg", "Datos inválidos al programar la audiencia.");
            if ("resultadoAudiencia".equals(origen) && idToca != null) {
                res.sendRedirect(req.getContextPath() + "/magistrados?action=resultadoAudiencia&idToca=" + idToca);
            } else {
                res.sendRedirect(req.getContextPath() + "/magistrados?action=tocas");
            }
        }
    }

    private void cambiarEstadoToca(HttpServletRequest req, HttpServletResponse res, Long idMagistrado)
            throws IOException {
        Long idToca = null;
        try {
            idToca = Long.parseLong(req.getParameter("idToca"));
            String nuevoEstado = req.getParameter("estado");

            String error = tocService.cambiarEstado(idToca, nuevoEstado, idMagistrado);
            if (error != null) {
                req.getSession().setAttribute("errorMsg", error);
                res.sendRedirect(req.getContextPath() + "/magistrados?action=tocas&idToca=" + idToca + "&detalle=1");
                return;
            }

            req.getSession().setAttribute("okMsg", "Estado del toca actualizado.");
            if ("resuelto".equals(nuevoEstado)) {
                res.sendRedirect(req.getContextPath() + "/magistrados?action=tocas&idToca=" + idToca + "&detalle=1");
            } else {
                res.sendRedirect(req.getContextPath() + "/magistrados?action=tocas");
            }
        } catch (Exception e) {
            req.getSession().setAttribute("errorMsg", "No se pudo actualizar el estado.");
            if (idToca != null) {
                res.sendRedirect(req.getContextPath() + "/magistrados?action=tocas&idToca=" + idToca + "&detalle=1");
            } else {
                res.sendRedirect(req.getContextPath() + "/magistrados?action=tocas");
            }
        }
    }

    private void guardarResultadoAudiencia(HttpServletRequest req, HttpServletResponse res, Long idMagistrado)
            throws IOException {
        Long idToca = null;
        try {
            idToca = Long.parseLong(req.getParameter("idToca"));
            String nuevoEstado = req.getParameter("estado");
            if (nuevoEstado == null || nuevoEstado.isBlank()) {
                nuevoEstado = "resuelto";
            }

            String error = tocService.cambiarEstado(idToca, nuevoEstado, idMagistrado);
            if (error != null) {
                req.getSession().setAttribute("errorMsg", error);
                res.sendRedirect(req.getContextPath() + "/magistrados?action=resultadoAudiencia&idToca=" + idToca);
                return;
            }

            req.getSession().setAttribute("okMsg", "Toca actualizado y resuelto correctamente.");
            res.sendRedirect(req.getContextPath() + "/magistrados?action=tocas&idToca=" + idToca + "&detalle=1");
        } catch (Exception e) {
            req.getSession().setAttribute("errorMsg", "No se pudo actualizar el estado del toca.");
            if (idToca != null) {
                res.sendRedirect(req.getContextPath() + "/magistrados?action=resultadoAudiencia&idToca=" + idToca);
            } else {
                res.sendRedirect(req.getContextPath() + "/magistrados?action=agenda");
            }
        }
    }

    /*
    private Long obtenerIdMagistradoSesion(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("idMagistrado") == null) {
            res.sendRedirect(req.getContextPath() + "/login.jsp");
            return null;
        }
        return (Long) session.getAttribute("idMagistrado");
    }
    */
    private Long obtenerIdMagistradoSesion(HttpServletRequest req, HttpServletResponse res)
            throws IOException {
        HttpSession session = req.getSession(true);
        Object attr = session.getAttribute("idMagistrado");
        if (attr instanceof Long) {
            return (Long) attr;
        }
        if (attr instanceof Number) {
            return ((Number) attr).longValue();
        }
        // Fallback temporal de prueba: ID 41
        Long idPrueba = 41L;
        session.setAttribute("idMagistrado", idPrueba);
        return idPrueba;
    }

    private int parseIntOrZero(String val) {
        if (val == null || val.isBlank()) return 0;
        try {
            return Integer.parseInt(val.trim());
        } catch (NumberFormatException e) {
            return 0;
        }
    }
}