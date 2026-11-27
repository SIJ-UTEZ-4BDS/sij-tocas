package mx.edu.utez.gestiondetocasendemandas.model.dto;

public class ListasMagistradosDto {
    private Long idMag;
    private Long idUsuario;
    private String nombreCompleto;
    private String correo;
    private String cedula;
    private String nombreMateria;
    private String estado;

    public Long getIdMag() {
        return idMag;
    }

    public void setIdMag(Long idMag) {
        this.idMag = idMag;
    }

    public Long getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(Long idUsuario) {
        this.idUsuario = idUsuario;
    }

    public String getNombreCompleto() {
        return nombreCompleto;
    }

    public void setNombreCompleto(String nombreCompleto) {
        this.nombreCompleto = nombreCompleto;
    }

    public String getCorreo() {
        return correo;
    }

    public void setCorreo(String correo) {
        this.correo = correo;
    }

    public String getCedula() {
        return cedula;
    }

    public void setCedula(String cedula) {
        this.cedula = cedula;
    }

    public String getNombreMateria() {
        return nombreMateria;
    }

    public void setNombreMateria(String nombreMateria) {
        this.nombreMateria = nombreMateria;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }
}
