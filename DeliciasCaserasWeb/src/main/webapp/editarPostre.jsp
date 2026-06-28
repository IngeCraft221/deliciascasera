<%-- 
    Document   : editarPostre.jsp
    Created on : 25 abr 2026, 9:26:25 p.m.
    Author     : BRAYAN MORENO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.deliciascaserasweb.model.postre"%>

<%
    postre p = (postre) request.getAttribute("postre");

    if (p == null) {
        response.sendRedirect("PostreServlet?action=listar");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Editar Postre</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

<style>

body{
    background: linear-gradient(135deg,#eef2f7,#f8fafc);
    font-family:Segoe UI;
}

.card-edit{
    width:500px;
    margin:auto;
    margin-top:80px;
    background:white;
    padding:30px;
    border-radius:18px;
    box-shadow:0 15px 40px rgba(0,0,0,0.1);
}

.title{
    text-align:center;
    margin-bottom:20px;
    font-weight:bold;
}

.btn-save{
    background: linear-gradient(45deg,#2563eb,#3b82f6);
    border:none;
    width:100%;
}

</style>

</head>

<body>

<div class="card-edit">

    <h4 class="title">✏️ Editar Postre</h4>

    <form action="PostreServlet" method="post">

        <input type="hidden" name="action" value="actualizar">
        <input type="hidden" name="id" value="<%=p.getId()%>">

        <div class="mb-3">
            <label>Nombre</label>
            <input type="text" name="nombre" class="form-control"
                   value="<%=p.getNombre()%>" required>
        </div>

        <div class="mb-3">
            <label>Descripción</label>
            <input type="text" name="descripcion" class="form-control"
                   value="<%=p.getDescripcion()%>" required>
        </div>

        <div class="mb-3">
            <label>Precio</label>
            <input type="number" step="0.01" name="precio" class="form-control"
                   value="<%=p.getPrecio()%>" required>
        </div>

        <div class="mb-3">
            <label>Stock</label>
            <input type="number" name="stock" class="form-control"
                   value="<%=p.getStock()%>" required>
        </div>

        <button class="btn btn-primary btn-save">
            Guardar cambios
        </button>

        <a href="PostreServlet?action=listar" class="btn btn-secondary w-100 mt-2">
            Cancelar
        </a>

    </form>

</div>

</body>
</html>