package Logica;

public class Empresa {

    // Atributos
    private int idEmpresa;
    private String nombreEmpresa;
    private String tipoEmpresa;
    private String direccion;
    private String telefono;
    private String correo;
    private boolean estado;

    // Constructor vacío
    public Empresa() {
    }

    // Constructor completo
    public Empresa(int idEmpresa, String nombreEmpresa,
                   String tipoEmpresa, String direccion,
                   String telefono, String correo,
                   boolean estado) {

        this.idEmpresa = idEmpresa;
        this.nombreEmpresa = nombreEmpresa;
        this.tipoEmpresa = tipoEmpresa;
        this.direccion = direccion;
        this.telefono = telefono;
        this.correo = correo;
        this.estado = estado;
    }

    // Métodos de negocio

    public void registrarEmpresa() {
        System.out.println("Empresa registrada correctamente.");
    }

    public void actualizarEmpresa() {
        System.out.println("Empresa actualizada correctamente.");
    }

    // Getters y Setters

    public int getIdEmpresa() {
        return idEmpresa;
    }

    public void setIdEmpresa(int idEmpresa) {
        this.idEmpresa = idEmpresa;
    }

    public String getNombreEmpresa() {
        return nombreEmpresa;
    }

    public void setNombreEmpresa(String nombreEmpresa) {
        this.nombreEmpresa = nombreEmpresa;
    }

    public String getTipoEmpresa() {
        return tipoEmpresa;
    }

    public void setTipoEmpresa(String tipoEmpresa) {
        this.tipoEmpresa = tipoEmpresa;
    }

    public String getDireccion() {
        return direccion;
    }

    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }

    public String getTelefono() {
        return telefono;
    }

    public void setTelefono(String telefono) {
        this.telefono = telefono;
    }

    public String getCorreo() {
        return correo;
    }

    public void setCorreo(String correo) {
        this.correo = correo;
    }

    public boolean isEstado() {
        return estado;
    }

    public void setEstado(boolean estado) {
        this.estado = estado;
    }

}