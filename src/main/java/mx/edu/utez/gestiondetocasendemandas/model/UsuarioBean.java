package mx.edu.utez.gestiondetocasendemandas.model;

import java.sql.Timestamp;

public class UsuarioBean {
    private Long idUsuario;
    private Long idRol;
    private String correo;
    private String contra;
    private String nombreCompleto;
    private int activo; // 1 = Activo, 0 = Inactivo
    private Timestamp fechaCreacion;
    private Timestamp ultimoAcceso;
    private String cargoEspecifico;
    private String moduloAdscripcion;
    private int intentosFallidos;
    private Timestamp bloqueadoHasta;

    public String getCargoEspecifico() {
        return cargoEspecifico;
    }

    public void setCargoEspecifico(String cargoEspecifico) {
        this.cargoEspecifico = cargoEspecifico;
    }

    public String getModuloAdscripcion() {
        return moduloAdscripcion;
    }

    public void setModuloAdscripcion(String moduloAdscripcion) {
        this.moduloAdscripcion = moduloAdscripcion;
    }

    public int getIntentosFallidos() {
        return intentosFallidos;
    }

    public void setIntentosFallidos(int intentosFallidos) {
        this.intentosFallidos = intentosFallidos;
    }

    public Timestamp getBloqueadoHasta() {
        return bloqueadoHasta;
    }

    public void setBloqueadoHasta(Timestamp bloqueadoHasta) {
        this.bloqueadoHasta = bloqueadoHasta;
    }

    public String getNombreCompleto() {
        return nombreCompleto;
    }

    public void setNombreCompleto(String nombreCompleto) {
        this.nombreCompleto = nombreCompleto;
    }

    public UsuarioBean() {
    }

    public Long getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(Long idUsuario) {
        this.idUsuario = idUsuario;
    }

    public Long getIdRol() {
        return idRol;
    }

    public void setIdRol(Long idRol) {
        this.idRol = idRol;
    }

    public String getCorreo() {
        return correo;
    }

    public void setCorreo(String correo) {
        this.correo = correo;
    }

    public String getContra() {
        return contra;
    }

    public void setContra(String contra) {
        this.contra = contra;
    }

    public Integer getActivo() {
        return activo;
    }

    public void setActivo(Integer activo) {
        this.activo = activo;
    }

    public Timestamp getFechaCreacion() {
        return fechaCreacion;
    }

    public void setFechaCreacion(Timestamp fechaCreacion) {
        this.fechaCreacion = fechaCreacion;
    }

    public Timestamp getUltimoAcceso() {
        return ultimoAcceso;
    }

    public void setUltimoAcceso(Timestamp ultimoAcceso) {
        this.ultimoAcceso = ultimoAcceso;
    }

    public Long getId() {
        return this.idUsuario;
    }

    public void setId(Long id) {
        this.idUsuario = id;
    }

    public void setActivo(int activo) {
        this.activo = activo;
    }
}