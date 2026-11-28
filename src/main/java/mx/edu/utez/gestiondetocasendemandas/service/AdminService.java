package mx.edu.utez.gestiondetocasendemandas.service;

import mx.edu.utez.gestiondetocasendemandas.dao.AdminDao;
import mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas.AdminBean;

public class AdminService {
    private final AdminDao adminDao = new AdminDao();

    public AdminBean obtenerDatosAdmin(Long idUsuario) {
        if (idUsuario == null || idUsuario <= 0) {
            throw new IllegalArgumentException("ID de usuario inválido.");
        }
        return adminDao.buscarPorIdUsuario(idUsuario);
    }
}

