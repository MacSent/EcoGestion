package Logica;

import java.util.Date;

public class Reporte {

    // Atributos
    private int idReporte;
    private String nombreReporte;
    private String tipoReporte;
    private String formato;
    private Date fechaGeneracion;
    private String rutaArchivo;

    // Relación
    private Usuario usuario;

    // Constructor vacío
    public Reporte() {
    }

    // Constructor completo
    public Reporte(int idReporte, String nombreReporte,
                   String tipoReporte, String formato,
                   Date fechaGeneracion, String rutaArchivo,
                   Usuario usuario) {

        this.idReporte = idReporte;
        this.nombreReporte = nombreReporte;
        this.tipoReporte = tipoReporte;
        this.formato = formato;
        this.fechaGeneracion = fechaGeneracion;
        this.rutaArchivo = rutaArchivo;
        this.usuario = usuario;
    }

    // Métodos principales

    public void generarReporte() {
        System.out.println("Reporte generado correctamente.");
    }

    public void descargarReporte() {
        System.out.println("Descargando reporte...");
    }

    public void eliminarReporte() {
        System.out.println("Reporte eliminado.");
    }

    // Getters y Setters

    public int getIdReporte() {
        return idReporte;
    }

    public void setIdReporte(int idReporte) {
        this.idReporte = idReporte;
    }

    public String getNombreReporte() {
        return nombreReporte;
    }

    public void setNombreReporte(String nombreReporte) {
        this.nombreReporte = nombreReporte;
    }

    public String getTipoReporte() {
        return tipoReporte;
    }

    public void setTipoReporte(String tipoReporte) {
        this.tipoReporte = tipoReporte;
    }

    public String getFormato() {
        return formato;
    }

    public void setFormato(String formato) {
        this.formato = formato;
    }

    public Date getFechaGeneracion() {
        return fechaGeneracion;
    }

    public void setFechaGeneracion(Date fechaGeneracion) {
        this.fechaGeneracion = fechaGeneracion;
    }

    public String getRutaArchivo() {
        return rutaArchivo;
    }

    public void setRutaArchivo(String rutaArchivo) {
        this.rutaArchivo = rutaArchivo;
    }

    public Usuario getUsuario() {
        return usuario;
    }

    public void setUsuario(Usuario usuario) {
        this.usuario = usuario;
    }
}