package Logica;

import java.util.Date;

public class Proyecto {

    // Atributos
    private int idProyecto;
    private String nombre;
    private String descripcion;
    private Date fechaInicio;
    private Date fechaFin;
    private String estado;
    private double porcentajeAvance;
    private Date fechaRegistro;

    // Relaciones
    private Cliente cliente;
    private Usuario usuario;

    // Constructor vacío
    public Proyecto() {
    }

    // Constructor con parámetros
    public Proyecto(int idProyecto, String nombre, String descripcion,
                    Date fechaInicio, Date fechaFin, String estado,
                    double porcentajeAvance, Date fechaRegistro,
                    Cliente cliente, Usuario usuario) {

        this.idProyecto = idProyecto;
        this.nombre = nombre;
        this.descripcion = descripcion;
        this.fechaInicio = fechaInicio;
        this.fechaFin = fechaFin;
        this.estado = estado;
        this.porcentajeAvance = porcentajeAvance;
        this.fechaRegistro = fechaRegistro;
        this.cliente = cliente;
        this.usuario = usuario;
    }

    // Métodos principales

    public void registrarProyecto() {
        System.out.println("Proyecto registrado correctamente.");
    }

    public void editarProyecto() {
        System.out.println("Proyecto actualizado correctamente.");
    }

    public void eliminarProyecto() {
        System.out.println("Proyecto eliminado correctamente.");
    }

    public double calcularAvance() {
        return porcentajeAvance;
    }

    // Getters y Setters

    public int getIdProyecto() {
        return idProyecto;
    }

    public void setIdProyecto(int idProyecto) {
        this.idProyecto = idProyecto;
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

    public double getPorcentajeAvance() {
        return porcentajeAvance;
    }

    public void setPorcentajeAvance(double porcentajeAvance) {
        this.porcentajeAvance = porcentajeAvance;
    }

    public Date getFechaRegistro() {
        return fechaRegistro;
    }

    public void setFechaRegistro(Date fechaRegistro) {
        this.fechaRegistro = fechaRegistro;
    }

    public Cliente getCliente() {
        return cliente;
    }

    public void setCliente(Cliente cliente) {
        this.cliente = cliente;
    }

    public Usuario getUsuario() {
        return usuario;
    }

    public void setUsuario(Usuario usuario) {
        this.usuario = usuario;
    }
}