package Logica;

import java.util.Date;

public class RecuperacionClave {

    // Atributos
    private int idRecuperacion;
    private String token;
    private Date fechaSolicitud;
    private Date fechaExpiracion;
    private boolean utilizado;

    // Relación
    private Usuario usuario;

    // Constructor vacío
    public RecuperacionClave() {
    }

    // Constructor completo
    public RecuperacionClave(int idRecuperacion, String token,
                             Date fechaSolicitud,
                             Date fechaExpiracion,
                             boolean utilizado,
                             Usuario usuario) {

        this.idRecuperacion = idRecuperacion;
        this.token = token;
        this.fechaSolicitud = fechaSolicitud;
        this.fechaExpiracion = fechaExpiracion;
        this.utilizado = utilizado;
        this.usuario = usuario;
    }

    // Métodos principales

    public void generarToken() {
        System.out.println("Token generado correctamente.");
    }

    public boolean validarToken() {

        Date fechaActual = new Date();

        return !utilizado &&
               fechaActual.before(fechaExpiracion);
    }

    public void restablecerClave(String nuevaClave) {

        usuario.setContraseña(nuevaClave);
        utilizado = true;

        System.out.println("Contraseña actualizada correctamente.");
    }

    // Getters y Setters

    public int getIdRecuperacion() {
        return idRecuperacion;
    }

    public void setIdRecuperacion(int idRecuperacion) {
        this.idRecuperacion = idRecuperacion;
    }

    public String getToken() {
        return token;
    }

    public void setToken(String token) {
        this.token = token;
    }

    public Date getFechaSolicitud() {
        return fechaSolicitud;
    }

    public void setFechaSolicitud(Date fechaSolicitud) {
        this.fechaSolicitud = fechaSolicitud;
    }

    public Date getFechaExpiracion() {
        return fechaExpiracion;
    }

    public void setFechaExpiracion(Date fechaExpiracion) {
        this.fechaExpiracion = fechaExpiracion;
    }

    public boolean isUtilizado() {
        return utilizado;
    }

    public void setUtilizado(boolean utilizado) {
        this.utilizado = utilizado;
    }

    public Usuario getUsuario() {
        return usuario;
    }

    public void setUsuario(Usuario usuario) {
        this.usuario = usuario;
    }

}