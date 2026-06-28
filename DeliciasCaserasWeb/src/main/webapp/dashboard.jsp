<%-- 
    Document   : dashboard
    Created on : 25 abr 2026, 8:34:59 p.m.
    Author     : BRAYAN MORENO
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*, com.mycompany.deliciascaserasweb.model.postre"%>

<%
HttpSession sesion = request.getSession(false);

if (sesion == null || sesion.getAttribute("usuario") == null) {
    response.sendRedirect("login.jsp");
    return;
}

com.mycompany.deliciascaserasweb.model.Usuario u =
    (com.mycompany.deliciascaserasweb.model.Usuario) sesion.getAttribute("usuario");

List<postre> lista = (List<postre>) request.getAttribute("lista");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delicias Caseras Pro</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

<style>

body{
    background: linear-gradient(135deg,#eef2f7,#f8fafc);
    font-family: 'Segoe UI';
}

/* SIDEBAR */
.sidebar{
    position:fixed;
    width:260px;
    height:100vh;
    background: linear-gradient(180deg,#0f172a,#111827);
    color:white;
    padding:25px;
    box-shadow: 5px 0 20px rgba(0,0,0,0.2);
}

.sidebar h2{
    text-align:center;
    margin-bottom:35px;
    font-weight:bold;
}

.sidebar a{
    display:flex;
    align-items:center;
    gap:10px;
    padding:12px;
    color:#cbd5e1;
    text-decoration:none;
    border-radius:12px;
    margin-bottom:10px;
    transition:0.3s;
}

.sidebar a:hover{
    background:rgba(255,255,255,0.08);
    transform: translateX(5px);
    color:white;
}

/* CONTENT */
.content{
    margin-left:280px;
    padding:30px;
}

/* HEADER */
.header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:25px;
}

.header h3{
    font-weight:700;
}

.user{
    background: linear-gradient(45deg,#2563eb,#3b82f6);
    color:white;
    padding:8px 18px;
    border-radius:25px;
    box-shadow:0 5px 15px rgba(37,99,235,0.3);
}

/* CARDS */
.card-modern{
    background:white;
    border-radius:18px;
    padding:22px;
    box-shadow:0 10px 25px rgba(0,0,0,0.06);
    transition:0.3s;
}

.card-modern:hover{
    transform: translateY(-5px);
}

/* ICON CARDS */
.icon-box{
    font-size:40px;
    margin-bottom:10px;
}

/* FORM */
input{
    border-radius:12px !important;
}

/* BUTTON */
.btn-modern{
    border-radius:12px;
    background: linear-gradient(45deg,#2563eb,#3b82f6);
    border:none;
}

.btn-modern:hover{
    opacity:0.9;
}

/* TABLE */
.table{
    border-radius:15px;
    overflow:hidden;
}

.table thead{
    background: linear-gradient(45deg,#2563eb,#1d4ed8);
    color:white;
}

.table tbody tr:hover{
    background:#f1f5f9;
}

</style>

</head>

<body>

<!-- SIDEBAR -->
<div class="sidebar">

    <h2>🍰 Delicias</h2>

    <a href="PostreServlet?action=listar"><i class="bi bi-speedometer2"></i> Dashboard</a>

    <a href="PostreServlet?action=listar"><i class="bi bi-cake2"></i> Postres</a>

    <a href="registro.jsp"><i class="bi bi-people"></i> Usuarios</a>

    <a href="UsuarioServlet?action=logout"><i class="bi bi-box-arrow-right"></i> Salir</a>

</div>

<!-- CONTENT -->
<div class="content">

    <!-- HEADER -->
    <div class="header">
        <h3>Dashboard</h3>
        <div class="user">👤 <%=u.getNombre()%></div>
    </div>

    <!-- CARDS -->
    <div class="row g-4">

        <div class="col-md-4">
            <div class="card-modern text-center">
                <div class="icon-box text-primary"><i class="bi bi-cake2"></i></div>
                <h5>Postres</h5>
                <small>Gestión de productos</small>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card-modern text-center">
                <div class="icon-box text-success"><i class="bi bi-people"></i></div>
                <h5>Usuarios</h5>
                <small>Administración</small>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card-modern text-center">
                <div class="icon-box text-warning"><i class="bi bi-bar-chart"></i></div>
                <h5>Sistema</h5>
                <small>Panel general</small>
            </div>
        </div>

    </div>

    <!-- FORM -->
    <div class="card-modern mt-4">

        <h5 class="mb-3">➕ Agregar Postre</h5>

        <form action="PostreServlet" method="post" class="row g-3">

            <input type="hidden" name="action" value="guardar">

            <div class="col-md-3">
                <input name="nombre" class="form-control" placeholder="Nombre">
            </div>

            <div class="col-md-3">
                <input name="descripcion" class="form-control" placeholder="Descripción">
            </div>

            <div class="col-md-2">
                <input name="precio" class="form-control" placeholder="Precio">
            </div>

            <div class="col-md-2">
                <input name="stock" class="form-control" placeholder="Stock">
            </div>

            <div class="col-md-2">
                <button class="btn btn-primary w-100 btn-modern">
                    Guardar
                </button>
            </div>

        </form>

    </div>

    <!-- TABLE -->
    <div class="card-modern mt-4">

        <h5 class="mb-3">🍰 Lista de Postres</h5>

        <div class="table-responsive">

        <table class="table table-hover align-middle">

            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nombre</th>
                    <th>Descripción</th>
                    <th>Precio</th>
                    <th>Stock</th>
                    <th>Acciones</th>
                </tr>
            </thead>

            <tbody>

            <%
            if(lista != null){
                for(postre p : lista){
            %>

                <tr>
                    <td><%=p.getId()%></td>
                    <td><%=p.getNombre()%></td>
                    <td><%=p.getDescripcion()%></td>
                    <td>$<%=p.getPrecio()%></td>
                    <td><%=p.getStock()%></td>

                    <td>
                        <a href="PostreServlet?action=eliminar&id=<%=p.getId()%>"
                           class="btn btn-danger btn-sm">
                           <i class="bi bi-trash"></i>
                        </a>

                        <a href="PostreServlet?action=editar&id=<%=p.getId()%>"
                           class="btn btn-warning btn-sm">
                           <i class="bi bi-pencil"></i>
                        </a>
                    </td>
                </tr>

            <%
                }
            }
            %>

            </tbody>

        </table>

        </div>

    </div>

</div>

</body>
</html>