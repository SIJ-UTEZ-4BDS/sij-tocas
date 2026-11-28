package mx.edu.utez.gestiondetocasendemandas.model.dto;

import java.time.LocalDate;
import java.time.LocalTime;

public class DetalleTocaDto {
    private Long idToca;
    private Long idExpediente;
    private String folioToca;
    private String estado;
    private LocalDate fechaRecibido;
    private String materia;
    private String organoDeOrigen;
    private String numeroExpediente;
    private LocalDate fechaApertura;
    private String nombreSala;
    private String distrito;
    private String nombreMagistrado;
    private LocalDate fechaAudiencia;
    private LocalTime horario;
    private String modalidad;
    private String sintesis;

    public Long getIdToca() {
        return idToca;
    }

    public void setIdToca(Long idToca) {
        this.idToca = idToca;
    }

    public Long getIdExpediente() {
        return idExpediente;
    }

    public void setIdExpediente(Long idExpediente) {
        this.idExpediente = idExpediente;
    }

    public String getFolioToca() {
        return folioToca;
    }

    public void setFolioToca(String folioToca) {
        this.folioToca = folioToca;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public LocalDate getFechaRecibido() {
        return fechaRecibido;
    }

    public void setFechaRecibido(LocalDate fechaRecibido) {
        this.fechaRecibido = fechaRecibido;
    }

    public String getMateria() {
        return materia;
    }

    public void setMateria(String materia) {
        this.materia = materia;
    }

    public String getOrganoDeOrigen() {
        return organoDeOrigen;
    }

    public void setOrganoDeOrigen(String organoDeOrigen) {
        this.organoDeOrigen = organoDeOrigen;
    }

    public String getNumeroExpediente() {
        return numeroExpediente;
    }

    public void setNumeroExpediente(String numeroExpediente) {
        this.numeroExpediente = numeroExpediente;
    }

    public LocalDate getFechaApertura() {
        return fechaApertura;
    }

    public void setFechaApertura(LocalDate fechaApertura) {
        this.fechaApertura = fechaApertura;
    }

    public String getNombreSala() {
        return nombreSala;
    }

    public void setNombreSala(String nombreSala) {
        this.nombreSala = nombreSala;
    }

    public String getDistrito() {
        return distrito;
    }

    public void setDistrito(String distrito) {
        this.distrito = distrito;
    }

    public String getNombreMagistrado() {
        return nombreMagistrado;
    }

    public void setNombreMagistrado(String nombreMagistrado) {
        this.nombreMagistrado = nombreMagistrado;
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

    public String getModalidad() {
        return modalidad;
    }

    public void setModalidad(String modalidad) {
        this.modalidad = modalidad;
    }

    public String getSintesis() {
        return sintesis;
    }

    public void setSintesis(String sintesis) {
        this.sintesis = sintesis;
    }
}
