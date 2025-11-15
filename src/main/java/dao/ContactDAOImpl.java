package dao;

import model.Contact;
import utils.ConnectionDB;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ContactDAOImpl implements ContactDAO {

    @Override
    public void create(Contact contact) throws Exception {
        String sql = "INSERT INTO contactos (clave, nombre, telefono, direccion) VALUES (?, ?, ?, ?)";
        try (Connection conn = ConnectionDB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, contact.getClave());
            ps.setString(2, contact.getNombre());
            ps.setString(3, contact.getTelefono());
            ps.setString(4, contact.getDireccion());
            ps.executeUpdate();
        }
    }

    @Override
    public Contact readByClave(int clave) throws Exception {
        String sql = "SELECT * FROM contactos WHERE clave = ?";
        try (Connection conn = ConnectionDB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, clave);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Contact(
                        rs.getInt("clave"),
                        rs.getString("nombre"),
                        rs.getString("telefono"),
                        rs.getString("direccion")
                    );
                }
                return null;
            }
        }
    }

    @Override
    public List<Contact> readAll() throws Exception {
        String sql = "SELECT * FROM contactos ORDER BY clave";
        List<Contact> list = new ArrayList<>();
        try (Connection conn = ConnectionDB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(new Contact(
                    rs.getInt("clave"),
                    rs.getString("nombre"),
                    rs.getString("telefono"),
                    rs.getString("direccion")
                ));
            }
        }
        return list;
    }

    @Override
    public List<Contact> readBySearch(String search) throws Exception {
        String sql = "SELECT * FROM contactos WHERE CAST(clave AS TEXT) ILIKE ? OR nombre ILIKE ? ORDER BY clave";
        List<Contact> list = new ArrayList<>();
        try (Connection conn = ConnectionDB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, "%" + search + "%");
            ps.setString(2, "%" + search + "%");
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(new Contact(
                        rs.getInt("clave"),
                        rs.getString("nombre"),
                        rs.getString("telefono"),
                        rs.getString("direccion")
                    ));
                }
            }
        }
        return list;
    }

    @Override
    public void update(Contact contact) throws Exception {
        String sql = "UPDATE contactos SET nombre=?, telefono=?, direccion=? WHERE clave=?";
        try (Connection conn = ConnectionDB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, contact.getNombre());
            ps.setString(2, contact.getTelefono());
            ps.setString(3, contact.getDireccion());
            ps.setInt(4, contact.getClave());
            ps.executeUpdate();
        }
    }

    @Override
    public void delete(int clave) throws Exception {
        String sql = "DELETE FROM contactos WHERE clave=?";
        try (Connection conn = ConnectionDB.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, clave);
            ps.executeUpdate();
        }
    }
}
