package dao;

import model.Contact;
import java.util.List;

public interface ContactDAO {
    void create(Contact contact) throws Exception;
    Contact readByClave(int clave) throws Exception;
    List<Contact> readAll() throws Exception;
    List<Contact> readBySearch(String search) throws Exception;
    void update(Contact contact) throws Exception;
    void delete(int clave) throws Exception;
}

