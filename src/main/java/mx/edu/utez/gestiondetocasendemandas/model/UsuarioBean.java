package mx.edu.utez.gestiondetocasendemandas.model;

import java.sql.Timestamp;

public class UsuarioBean {
    private Long idUsuario;
    private Long idRol;
    private String correo;
    private String contra;
    private Integer activo; // 1 = Activo, 0 = Inactivo
    private Timestamp fechaCreacion;
    private Timestamp ultimoAcceso;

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

    public String getEstado() {
        if (this.activo == null) return null;
        return this.activo == 1 ? "Activo" : "Inactivo";
    }

    public void setEstado(String estado) {
        if (estado == null) {
            this.activo = null;
        } else {
            this.activo = ("Activo".equalsIgnoreCase(estado.trim()) || "1".equals(estado.trim())) ? 1 : 0;
        }
    }
}