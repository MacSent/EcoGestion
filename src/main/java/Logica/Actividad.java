package Logica;

import java.util.Date;

public class Actividad {

    // Atributos
    private int idActividad;
    private String nombre;
    private String descripcion;
    private Date fechaInicio;
    private Date fechaFin;
    private String estado;
    private Date fechaRegistro;

    // Relación
    private Proyecto proyecto;

    // Constructor vacío
    public Actividad() {
    }

    // Constructor con parámetros
    public Actividad(int idActividad, String nombre, String descripcion,
                     Date fechaInicio, Date fechaFin, String estado,
                     Date fechaRegistro, Proyecto proyecto) {

        this.idActividad = idActividad;
        this.nombre = nombre;
        this.descripcion = descripcion;
        this.fechaInicio = fechaInicio;
        this.fechaFin = fechaFin;
        this.estado = estado;
        this.fechaRegistro = fechaRegistro;
        this.proyecto = proyecto;
    }

    // Métodos principales

    public void registrarActividad() {
        System.out.println("Actividad registrada correctamente.");
    }

    public void actualizarActividad() {
        System.out.println("Actividad actualizada correctamente.");
    }

    public void completarActividad() {
        this.estado = "Completada";
        System.out.println("Actividad completada.");
    }

    public int getIdActividad() {
        return idActividad;
    }

    // Getters y Setters

    public void setIdActividad(int idActividad) {
        this.idActividad = idActividad;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getDescripcion() {
        return descripcion;
    }

    public void setDescripcion(String descripcion) {
        this.descripcion = descripcion;
    }

    public Date getFechaInicio() {
        return fechaInicio;
    }

    public void setFechaInicio(Date fechaInicio) {
        this.fechaInicio = fechaInicio;
    }

    public Date getFechaFin() {
        return fechaFin;
    }

    public void setFechaFin(Date fechaFin) {
        this.fechaFin = fechaFin;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public Date getFechaRegistro() {
        return fechaRegistro;
    }

    public void setFechaRegistro(Date fechaRegistro) {
        this.fechaRegistro = fechaRegistro;
    }

    public Proyecto getProyecto() {
        return proyecto;
    }

    public void setProyecto(Proyecto proyecto) {
        this.proyecto = proyecto;
    }
}