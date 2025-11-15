<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Gestión de Contactos</title>
    <style>
        table { border-collapse: collapse; width: 100%; }
        th, td { border: 1px solid #ccc; padding: 8px; text-align: left; }
        tr.editing { background-color: #ffffcc; }
        form { margin: 0; display: inline; }
    </style>
</head>
<body>
    <h1>Contactos CRUD</h1>

    <!-- formulario de busquedas--> 
    <form method="get" action="controller.jsp">
        <input type="text" name="search" placeholder="Buscar por nombre o clave" value="${param.search}">
        <input type="hidden" name="action" value="read">
        <button type="submit">Buscar</button>
    </form>

    <h2>Lista de Contactos</h2>
    <table>
        <thead>
            <tr>
                <th>Clave</th>
                <th>Nombre</th>
                <th>Teléfono</th>
                <th>Dirección</th>
                <th>Acciones</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="c" items="${contacts}">
                <tr class="${editingContact != null && editingContact.clave == c.clave ? 'editing' : ''}">
                    <td>${c.clave}</td>
                    <td>${c.nombre}</td>
                    <td>${c.telefono}</td>
                    <td>${c.direccion}</td>
                    <td>
                        <!-- Boton editar -->
                        <form method="post" action="controller.jsp">
                            <input type="hidden" name="action" value="edit">
                            <input type="hidden" name="clave" value="${c.clave}">
                            <button type="submit">Editar</button>
                        </form>

                        <!-- Boton p/borrar -->
                        <form method="post" action="controller.jsp" onsubmit="return confirm('¿Desea eliminar este contacto?');">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="clave" value="${c.clave}">
                            <button type="submit">Eliminar</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>


    <!-- Formulario -->
    <h2>${editingContact != null ? 'Editar' : 'Agregar'} Contacto</h2>
    <form method="post" action="controller.jsp">
        <input type="hidden" name="action" value="save">

        <label>Clave:
            <input type="text" name="clave" 
                   value="${editingContact != null ? editingContact.clave : ''}" 
                   required 
                   ${editingContact != null ? 'readonly' : ''}>
        </label><br>

        <label>Nombre:
            <input type="text" name="nombre" value="${editingContact != null ? editingContact.nombre : ''}" required>
        </label><br>

        <label>Teléfono:
            <input type="text" name="telefono" value="${editingContact != null ? editingContact.telefono : ''}" required>
        </label><br>

        <label>Dirección:
            <input type="text" name="direccion" value="${editingContact != null ? editingContact.direccion : ''}" required>
        </label><br>

        <button type="submit">${editingContact != null ? 'Actualizar' : 'Agregar'}</button>
        <c:if test="${editingContact != null}">
            <a href="controller.jsp?action=read">Cancelar</a>
        </c:if>
    </form>
</body>
</html>
