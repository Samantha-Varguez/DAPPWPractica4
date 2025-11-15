<%@ page import="java.util.List" %>
<%@ page import="dao.ContactDAO" %>
<%@ page import="factory.DAOFactory" %>
<%@ page import="model.Contact" %>
<%@ page contentType="text/html; charset=UTF-8" language="java" %>

<%
    request.setCharacterEncoding("UTF-8");
    String action = request.getParameter("action");
    String search = request.getParameter("search");

    ContactDAO dao = DAOFactory.getContactDAO();
    Contact editingContact = null;

    try {
        if ("save".equals(action)) {
            int clave = Integer.parseInt(request.getParameter("clave"));
            Contact c = new Contact(
                clave,
                request.getParameter("nombre"),
                request.getParameter("telefono"),
                request.getParameter("direccion")
            );

            // Check if contact exists
            Contact existing = dao.readByClave(clave);
            if (existing != null) {
                dao.update(c);
            } else {
                dao.create(c);
            }

            // Redirect to avoid form resubmission
            response.sendRedirect("controller.jsp?action=read");
            return;

        } else if ("edit".equals(action)) {
            int clave = Integer.parseInt(request.getParameter("clave"));
            editingContact = dao.readByClave(clave);

        } else if ("delete".equals(action)) {
            int clave = Integer.parseInt(request.getParameter("clave"));
            dao.delete(clave);

            // Redirect to avoid form resubmission
            response.sendRedirect("controller.jsp?action=read");
            return;
        }

        // Fetch contact list
        List<Contact> contacts;
        if (search != null && !search.isEmpty()) {
            contacts = dao.readBySearch(search);
        } else {
            contacts = dao.readAll();
        }

        request.setAttribute("contacts", contacts);
        request.setAttribute("editingContact", editingContact);

        // Forward to JSP
        request.getRequestDispatcher("index.jsp").forward(request, response);

    } catch (Exception e) {
        e.printStackTrace();
        out.println("<p style='color:red;'>Error: " + e.getMessage() + "</p>");
    }
%>

