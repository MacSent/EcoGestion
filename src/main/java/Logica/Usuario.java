package Logica;

import java.util.Date;

public class Usuario {

    // Atributos
    private int idUsuario;
    private String nombre;
    private String correo;
    private String contraseña;
    private String telefono;
    private boolean estado;
    private Date fechaRegistro;

    // Relaciones
    private Rol rol;
    private Empresa empresa;

    // Constructor vacío
    public Usuario() {
    }

    // Constructor completo
    public Usuario(int idUsuario, String nombre, String correo,
                   String contraseña, String telefono,
                   boolean estado, Date fechaRegistro,
                   Rol rol, Empresa empresa) {

        this.idUsuario = idUsuario;
        this.nombre = nombre;
        this.correo = correo;
        this.contraseña = contraseña;
        this.telefono = telefono;
        this.estado = estado;
        this.fechaRegistro = fechaRegistro;
        this.rol = rol;
        this.empresa = empresa;
    }

    // Métodos de negocio

    public boolean iniciarSesion(String correo, String clave) {
        return this.correo.equals(correo)
                && this.contraseña.equals(clave);
    }

    public void cerrarSesion() {
        System.out.println("Sesión cerrada correctamente.");
    }

    public void actualizarPerfil(String nombre, String telefono) {
        this.nombre = nombre;
        this.telefono = telefono;
    }

    public boolean cambiarClave(String claveActual, String nuevaClave) {

        if(this.contraseña.equals(claveActual)){
            this.contraseña = nuevaClave;
            return true;
        }

        return false;
    }

    // Getters y Setters

    public int getIdUsuario() {
        return idUsuario;
    }

    public void setIdUsuario(int idUsuario) {
        this.idUsuario = idUsuario;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public String getCorreo() {
        return correo;
    }

    public void setCorreo(String correo) {
        this.correo = correo;
    }

    public String getContraseña() {
        return contraseña;
    }

    public void setContraseña(String contraseña) {
        this.contraseña = contraseña;
    }

    public String getTelefono() {
        return telefono;
    }

    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }

    public boolean isEstado() {
        return estado;
    }

    public void setEstado(boolean estado) {
        this.estado = estado;
    }

    public Date getFechaRegistro() {
        return fechaRegistro;
    }

    public void setFechaRegistro(Date fechaRegistro) {
        this.fechaRegistro = fechaRegistro;
    }

    public Rol getRol() {
        return rol;
    }

    public void setRol(Rol rol) {
        this.rol = rol;
    }

    public Empresa getEmpresa() {
        return empresa;
    }

    public void setEmpresa(Empresa empresa) {
        this.empresa = empresa;
    }

}