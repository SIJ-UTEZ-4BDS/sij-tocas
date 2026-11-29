package mx.edu.utez.gestiondetocasendemandas.model.sistemaTocas;

import java.time.LocalDate;
import java.time.LocalTime;

public class TocaBean {
    private String folioToca;
    private Long idToca;
    private Long idMagistrado;
    private Long idExpediente;
    private LocalDate fechaRecibido;
    private LocalDate fechaAudiencia;
    private LocalTime horario;
    private String estado;
    private String modalidad;

    public String getModalidad() {
        return modalidad;
    }

    public void setModalidad(String modalidad) {
        this.modalidad = modalidad;
    }

    public String getFolioToca() {
        return folioToca;
    }

    public void setFolioToca(String folioToca) {
        this.folioToca = folioToca;
    }

    public Long getIdToca() {
        return idToca;
    }

    public void setIdToca(Long idToca) {
        this.idToca = idToca;
    }

    public Long getIdMagistrado() {
        return idMagistrado;
    }

    public void setIdMagistrado(Long idMagistrado) {
        this.idMagistrado = idMagistrado;
    }

    public Long getIdExpediente() {
        return idExpediente;
    }

    public void setIdExpediente(Long idExpediente) {
        this.idExpediente = idExpediente;
    }

    public LocalDate getFechaRecibido() {
        return fechaRecibido;
    }

    public void setFechaRecibido(LocalDate fechaRecibido) {
        this.fechaRecibido = fechaRecibido;
    }

    public LocalDate getFechaAudiencia() {
        return fechaAudiencia;
    }

    public void setFechaAudiencia(LocalDate fechaAudiencia) {
        this.fechaAudiencia = fechaAudiencia;
    }

    public LocalTime getHorario() {
        return horario;
    }

    public void setHorario(LocalTime horario) {
        this.horario = horario;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }
}
