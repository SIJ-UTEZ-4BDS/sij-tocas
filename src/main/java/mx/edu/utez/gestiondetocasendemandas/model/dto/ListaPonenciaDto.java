package mx.edu.utez.gestiondetocasendemandas.model.dto;

import java.time.LocalDate;

public class ListaPonenciaDto {
    private Long id;
    private String texto;
    private Long idToca;
    private String nombrePonencia;
    private String estado;
    private LocalDate fechaMod;
    private String folioToca;
    private String estadoToca;
    private LocalDate fechaCreacion;         
    public LocalDate getFechaCreacion() {         return fechaCreacion;     }
    public void setFechaCreacion(LocalDate fechaCreacion) {         this.fechaCreacion = fechaCreacion;     }

    public String getNombrePonencia() {
        return nombrePonencia;
    }

    public void setNombrePonencia(String nombrePonencia) {
        this.nombrePonencia = nombrePonencia;
    }

    public String getFolioToca() {
        return folioToca;
    }

    public void setFolioToca(String folioToca) {
        this.folioToca = folioToca;
    }

    public String getEstadoToca() {
        return estadoToca;
    }

    public void setEstadoToca(String estadoToca) {
        this.estadoToca = estadoToca;
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getTexto() {
        return texto;
    }

    public void setTexto(String texto) {
        this.texto = texto;
    }

    public Long getIdToca() {
        return idToca;
    }

    public void setIdToca(Long idToca) {
        this.idToca = idToca;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public LocalDate getFechaMod() {
        return fechaMod;
    }

    public void setFechaMod(LocalDate fechaMod) {
        this.fechaMod = fechaMod;
    }
}