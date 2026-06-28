<%-- 
    Document   : listarPostres.jsp
    Created on : 25 abr 2026, 8:38:44 p.m.
    Author     : BRAYAN MORENO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*, com.mycompany.deliciascaserasweb.model.postre"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Gestión de Postres</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

<style>

body{
    background: linear-gradient(135deg,#f4f6f9,#e9eef5);
    font-family:'Segoe UI';
}

/* HEADER */
.header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:20px;
    padding:15px 20px;
    background:white;
    border-radius:15px;
    box-shadow:0 8px 20px rgba(0,0,0,0.08);
}

.logo{
    display:flex;
    align-items:center;
    gap:10px;
}

.logo img{
    width:45px;
    height:45px;
    border-radius:50%;
    object-fit:cover;
}

.title{
    font-weight:bold;
}

/* CARD */
.card-modern{
    background:white;
    border-radius:18px;
    padding:20px;
    box-shadow:0 10px 25px rgba(0,0,0,0.06);
    margin-bottom:20px;
}

/* TABLE */
.table thead{
    background:#111827;
    color:white;
}

.table tbody tr:hover{
    background:#f3f4f6;
}

/* IMAGE */
.img-postre{
    width:65px;
    height:65px;
    object-fit:cover;
    border-radius:12px;
    border:2px solid #ddd;
    transition:0.3s;
}

.img-postre:hover{
    transform:scale(1.2);
}

/* PRICE */
.badge-price{
    background:#ff6f00;
    color:white;
    padding:5px 10px;
    border-radius:10px;
    font-weight:600;
}

/* EMPTY IMAGE */
.no-img{
    width:65px;
    height:65px;
    display:flex;
    align-items:center;
    justify-content:center;
    background:#f1f1f1;
    border-radius:12px;
    color:#888;
    font-size:12px;
}

</style>

</head>

<body class="p-4">

<!-- HEADER -->
<div class="header">

    <div class="logo">
        <img src="https://cdn-icons-png.flaticon.com/512/1046/1046784.png">
        <h3 class="title">Delicias Caseras</h3>
    </div>

    <a href="dashboard.jsp" class="btn btn-dark">
        <i class="bi bi-arrow-left"></i> Volver
    </a>

</div>

<!-- ALERTAS -->
<%
String msg = request.getParameter("msg");

if("ok".equals(msg)){
%>
<div class="alert alert-success">✔ Guardado correctamente</div>
<%
} else if("deleted".equals(msg)){
%>
<div class="alert alert-warning">🗑 Eliminado correctamente</div>
<%
} else if("updated".equals(msg)){
%>
<div class="alert alert-info">✏ Actualizado correctamente</div>
<%
}
%>

<!-- FORM -->
<div class="card-modern">

<h5>➕ Nuevo Postre</h5>

<form action="PostreServlet" method="post" class="row g-2">

    <input type="hidden" name="action" value="guardar">

    <div class="col-md-3">
        <input name="nombre" class="form-control" placeholder="Nombre" required>
    </div>

    <div class="col-md-3">
        <input name="descripcion" class="form-control" placeholder="Descripción" required>
    </div>

    <div class="col-md-2">
        <input name="precio" class="form-control" placeholder="Precio" required>
    </div>

    <div class="col-md-2">
        <input name="stock" class="form-control" placeholder="Stock" required>
    </div>

    <div class="col-md-2">
        <button class="btn btn-primary w-100">
            <i class="bi bi-save"></i> Guardar
        </button>
    </div>

</form>

</div>

<!-- TABLA -->
<div class="card-modern">

<h5>📋 Lista de Postres</h5>

<table class="table table-hover align-middle">

<thead>
<tr>
    <th>ID</th>
    <th>Imagen</th>
    <th>Nombre</th>
    <th>Descripción</th>
    <th>Precio</th>
    <th>Stock</th>
    <th>Acciones</th>
</tr>
</thead>

<tbody>

<%
List<postre> lista = (List<postre>) request.getAttribute("lista");

if(lista != null && !lista.isEmpty()){
    for(postre p : lista){
%>

<tr>
    <td><%=p.getId()%></td>

    <!-- IMAGEN -->
    <td>
        <%
            if (p.getImagen() != null && p.getImagen().length > 0) {
        %>
            <img class="img-postre"
                 src="PostreServlet?action=imagen&id=<%=p.getId()%>">
        <%
            } else {
        %>
            <div class="no-img">Sin imagen</div>
        <%
            }
        %>
    </td>

    <td><%=p.getNombre()%></td>
    <td><%=p.getDescripcion()%></td>

    <td>
        <span class="badge-price">$<%=p.getPrecio()%></span>
    </td>

    <td><%=p.getStock()%></td>

    <td>
        <a href="PostreServlet?action=editar&id=<%=p.getId()%>"
           class="btn btn-warning btn-sm">
            <i class="bi bi-pencil"></i>
        </a>

        <a href="PostreServlet?action=eliminar&id=<%=p.getId()%>"
           class="btn btn-danger btn-sm"
           onclick="return confirm('¿Eliminar postre?')">
            <i class="bi bi-trash"></i>
        </a>
    </td>

</tr>

<%
    }
} else {
%>

<tr>
    <td colspan="7" class="text-center text-muted">
        No hay postres registrados
    </td>
</tr>

<%
}
%>

</tbody>

</table>

</div>

</body>
</html>