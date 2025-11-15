package factory;

import dao.ContactDAO;
import dao.ContactDAOImpl;

public class DAOFactory {
    private static ContactDAO contactDAO;

    public static ContactDAO getContactDAO() {
        if (contactDAO == null) {
            contactDAO = new ContactDAOImpl();
        }
        return contactDAO;
    }
}
