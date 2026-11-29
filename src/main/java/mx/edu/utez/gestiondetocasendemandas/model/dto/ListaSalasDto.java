package mx.edu.utez.gestiondetocasendemandas.model.dto;

public class ListaSalasDto {
    private Long idSala;
    private String nombreSala;
    private String estado;

    private String nombreDistrito;
    private String nombreMateria;
    private String ubicacionTexto;

    private Long idMagistrado;
    private String nombreMagistrado;

    public ListaSalasDto() {
    }

    public Long getIdSala() {
        return idSala;
    }

    public void setIdSala(Long idSala) {
        this.idSala = idSala;
    }

    public String getNombreSala() {
        return nombreSala;
    }

    public void setNombreSala(String nombreSala) {
        this.nombreSala = nombreSala;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public String getNombreDistrito() {
        return nombreDistrito;
    }

    public void setNombreDistrito(String nombreDistrito) {
        this.nombreDistrito = nombreDistrito;
    }

    public String getNombreMateria() {
        return nombreMateria;
    }

    public void setNombreMateria(String nombreMateria) {
        this.nombreMateria = nombreMateria;
    }

    public String getUbicacionTexto() {
        return ubicacionTexto;
    }

    public void setUbicacionTexto(String ubicacionTexto) {
        this.ubicacionTexto = ubicacionTexto;
    }

    public Long getIdMagistrado() {
        return idMagistrado;
    }

    public void setIdMagistrado(Long idMagistrado) {
        this.idMagistrado = idMagistrado;
    }

    public String getNombreMagistrado() {
        return nombreMagistrado;
    }

    public void setNombreMagistrado(String nombreMagistrado) {
        this.nombreMagistrado = nombreMagistrado;
    }


    public boolean isAsignada() {
        return idMagistrado != null && idMagistrado > 0;
    }

}
