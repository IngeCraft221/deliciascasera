<%-- 
    Document   : login
    Created on : 25 abr 2026, 8:03:21 p.m.
    Author     : BRAYAN MORENO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login - Delicias Caseras</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

<style>

body{
    background: linear-gradient(135deg, #fff3e0, #ffe0b2);
    height: 100vh;
    display:flex;
    align-items:center;
}

.card-login{
    border-radius:20px;
    box-shadow:0 15px 35px rgba(0,0,0,0.2);
    padding:40px;
    background:white;
}

.title{
    font-weight:bold;
    color:#ff6f00;
}

.btn-custom{
    width:100%;
    border-radius:10px;
    font-weight:bold;
}

/* LOADING OVERLAY */
#loadingScreen{
    display:none;
    position:fixed;
    top:0;
    left:0;
    width:100%;
    height:100%;
    background:rgba(0,0,0,0.6);
    z-index:9999;
    justify-content:center;
    align-items:center;
    color:white;
    flex-direction:column;
}

.spinner-border{
    width:3rem;
    height:3rem;
}

</style>
</head>

<body>

<!-- LOADING SCREEN -->
<div id="loadingScreen">
    <div class="spinner-border text-warning"></div>
    <h4 class="mt-3">Validando acceso...</h4>
    <p>Iniciando en <span id="count">3</span> segundos</p>
</div>

<div class="container">
<div class="row justify-content-center">

<div class="col-md-5">

<div class="card card-login">

    <div class="text-center mb-3">
        <i class="bi bi-box-arrow-in-right fs-1 text-warning"></i>
        <h2 class="title">Iniciar Sesión</h2>
        <p class="text-muted">Bienvenido 🍰</p>
    </div>

    <form id="loginForm" action="UsuarioServlet" method="post">

        <input type="hidden" name="action" value="login">

        <div class="mb-3">
            <label>Email</label>
            <input type="email" name="email" class="form-control" required>
        </div>

        <div class="mb-3">
            <label>Contraseña</label>
            <input type="password" name="password" class="form-control" required>
        </div>

        <button type="submit" class="btn btn-warning btn-custom">
            <i class="bi bi-unlock"></i> Entrar
        </button>

    </form>

</div>

</div>
</div>
</div>

<script>
let form = document.getElementById("loginForm");
let loading = document.getElementById("loadingScreen");
let count = document.getElementById("count");

form.addEventListener("submit", function(e){
    e.preventDefault(); // detiene envío

    loading.style.display = "flex";

    let time = 3;

    let interval = setInterval(() => {
        time--;
        count.innerText = time;

        if(time === 0){
            clearInterval(interval);
            form.submit(); // envía después de 3 segundos
        }

    }, 1000);
});
</script>

</body>
</html>