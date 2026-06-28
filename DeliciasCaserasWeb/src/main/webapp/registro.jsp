<%-- 
    Document   : registro
    Created on : 25 abr 2026, 8:01:26 p.m.
    Author     : BRAYAN MORENO
--%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registro - Delicias Caseras</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

<style>
body{
    background: linear-gradient(135deg,#fff3e0,#ffe0b2);
    min-height:100vh;
    display:flex;
    align-items:center;
    justify-content:center;
    font-family:Arial;
}

.card-box{
    width:100%;
    max-width:430px;
    background:white;
    border-radius:20px;
    padding:35px;
    box-shadow:0 15px 40px rgba(0,0,0,0.2);
}

.title{
    color:#ff6f00;
    font-weight:bold;
}

.icon{
    font-size:55px;
    color:#ff6f00;
}

/* botón */
.btn-custom{
    width:100%;
    border-radius:12px;
    font-weight:600;
}

/* loading */
.spinner{
    display:none;
    margin-left:8px;
}

/* inputs focus UX */
.form-control:focus{
    border-color:#ff9800;
    box-shadow:0 0 0 0.2rem rgba(255,152,0,.25);
}
</style>
</head>

<body>

<div class="card-box">

    <!-- HEADER -->
    <div class="text-center mb-3">
        <i class="bi bi-person-plus-fill icon"></i>
        <h2 class="title">Crear Cuenta</h2>
        <p class="text-muted">Delicias Caseras 🍰</p>
    </div>

    <!-- ERROR -->
    <%
        String error = (String) request.getAttribute("error");
        if(error != null){
    %>
        <div class="alert alert-danger">
            <i class="bi bi-exclamation-triangle"></i> <%=error%>
        </div>
    <%
        }
    %>

    <!-- FORM -->
    <form id="formRegistro" action="UsuarioServlet" method="post">

        <input type="hidden" name="action" value="registrar">

        <!-- NOMBRE -->
        <div class="mb-3">
            <label>Nombre</label>
            <div class="input-group">
                <span class="input-group-text"><i class="bi bi-person"></i></span>
                <input type="text" name="nombre" class="form-control" required>
            </div>
        </div>

        <!-- EMAIL -->
        <div class="mb-3">
            <label>Email</label>
            <div class="input-group">
                <span class="input-group-text"><i class="bi bi-envelope"></i></span>
                <input type="email" name="email" class="form-control" required>
            </div>
        </div>

        <!-- PASSWORD -->
        <div class="mb-3">
            <label>Contraseña</label>
            <div class="input-group">
                <span class="input-group-text"><i class="bi bi-lock"></i></span>
                <input type="password" name="password" class="form-control" required>
            </div>
        </div>

        <!-- BOTÓN -->
        <button id="btnSubmit" type="submit" class="btn btn-warning btn-custom">
            <i class="bi bi-check-circle"></i> Registrarme
            <span class="spinner-border spinner-border-sm spinner" id="loading"></span>
        </button>

        <!-- LOGIN -->
        <a href="login.jsp" class="btn btn-outline-dark btn-custom mt-2">
            Ya tengo cuenta
        </a>

    </form>

</div>

<!-- UX SCRIPT -->
<script>
document.getElementById("formRegistro").addEventListener("submit", function(){

    const btn = document.getElementById("btnSubmit");
    const load = document.getElementById("loading");

    btn.disabled = true;
    load.style.display = "inline-block";

    btn.innerHTML = "Registrando...";
});
</script>

</body>
</html>