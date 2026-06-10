package Logica;

import java.util.Date;

public class Notificacion {

    // Atributos
    private int idNotificacion;
    private String titulo;
    private String mensaje;
    private Date fechaEnvio;
    private boolean leida;
    private String tipo;

    // Relación
    private Usuario usuario;

    // Constructor vacío
    public Notificacion() {
    }

    // Constructor completo
    public Notificacion(int idNotificacion, String titulo,
                        String mensaje, Date fechaEnvio,
                        boolean leida, String tipo,
                        Usuario usuario) {

        this.idNotificacion = idNotificacion;
        this.titulo = titulo;
        this.mensaje = mensaje;
        this.fechaEnvio = fechaEnvio;
        this.leida = leida;
        this.tipo = tipo;
        this.usuario = usuario;
    }

    // Métodos principales

    public void enviarNotificacion() {
        System.out.println("Notificación enviada.");
    }

    public void marcarComoLeida() {
        this.leida = true;
        System.out.println("Notificación leída.");
    }

    public void eliminarNotificacion() {
        System.out.println("Notificación eliminada.");
    }

    // Getters y Setters

    public int getIdNotificacion() {
        return idNotificacion;
    }

    public void setIdNotificacion(int idNotificacion) {
        this.idNotificacion = idNotificacion;
    }

    public String getTitulo() {
        return titulo;
    }

    public void setTitulo(String titulo) {
        this.titulo = titulo;
    }

    public String getMensaje() {
        return mensaje;
    }

    public void setMensaje(String mensaje) {
        this.mensaje = mensaje;
    }

    public Date getFechaEnvio() {
        return fechaEnvio;
    }

    public void setFechaEnvio(Date fechaEnvio) {
        this.fechaEnvio = fechaEnvio;
    }

    public boolean isLeida() {
        return leida;
    }

    public void setLeida(boolean leida) {
        this.leida = leida;
    }

    public String getTipo() {
        return tipo;
    }

    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    public Usuario getUsuario() {
        return usuario;
    }

    public void setUsuario(Usuario usuario) {
        this.usuario = usuario;
    }

}