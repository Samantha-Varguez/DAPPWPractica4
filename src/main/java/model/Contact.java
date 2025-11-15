// src/main/java/model/Contact.java
package model;

public class Contact {
    private int clave;
    private String nombre;
    private String telefono;
    private String direccion;

    public Contact() {}

    public Contact(int clave, String nombre, String telefono, String direccion) {
        this.clave = clave;
        this.nombre = nombre;
        this.telefono = telefono;
        this.direccion = direccion;
    }

    // Getters and setters
    public int getClave() { return clave; }
    public void setClave(int clave) { this.clave = clave; }
    public String getNombre() { return nombre; }
    public void setNombre(String nombre) { this.nombre = nombre; }
    public String getTelefono() { return telefono; }
    public void setTelefono(String telefono) { this.telefono = telefono; }
    public String getDireccion() { return direccion; }
    public void setDireccion(String direccion) { this.direccion = direccion; }
}

