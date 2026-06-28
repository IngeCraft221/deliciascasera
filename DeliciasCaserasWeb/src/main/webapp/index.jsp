<%-- 
    Document   : index
    Created on : 25 abr 2026, 7:55:32 p.m.
    Author     : BRAYAN MORENO
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delicias Caseras | E-commerce</title>

<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons/font/bootstrap-icons.css" rel="stylesheet">

<style>

body{
    font-family:Segoe UI;
    margin:0;
    background:#f8fafc;
}

/* NAV */
.navbar{
    background:#0f172a;
}

/* HERO */
.hero{
    height:100vh;
    display:flex;
    align-items:center;
    background: linear-gradient(135deg,#0f172a,#1e3a8a,#2563eb);
    color:white;
}

.hero h1{
    font-size:65px;
    font-weight:900;
}

.hero p{
    font-size:18px;
    opacity:0.9;
}

/* BOTONES */
.btn-main{
    background:#22c55e;
    padding:12px 28px;
    border-radius:12px;
    color:white;
    text-decoration:none;
    display:inline-block;
    transition:0.3s;
}

.btn-main:hover{
    transform:scale(1.05);
}

/* SECCIONES */
.section{
    padding:80px 20px;
}

/* CARDS GENERALES */
.card-box{
    background:white;
    border-radius:15px;
    padding:25px;
    box-shadow:0 10px 25px rgba(0,0,0,0.08);
    transition:0.3s;
}

.card-box:hover{
    transform:translateY(-8px);
}

/* CATEGORIAS */
.category{
    text-align:center;
}

/* PRODUCTOS */
.product{
    background:white;
    border-radius:15px;
    overflow:hidden;
    box-shadow:0 10px 25px rgba(0,0,0,0.08);
    transition:0.3s;
}

.product:hover{
    transform:translateY(-10px);
}

.product img{
    width:100%;
    height:180px;
    object-fit:cover;
}

/* STATS */
.stats{
    background:#eef2ff;
}

/* TESTIMONIOS */
.testimonial{
    background:white;
    padding:20px;
    border-radius:15px;
    box-shadow:0 10px 20px rgba(0,0,0,0.06);
}

/* FOOTER */
footer{
    background:#0f172a;
    color:white;
    text-align:center;
    padding:35px;
}

.badge-new{
    position:absolute;
    margin:10px;
    background:#22c55e;
    color:white;
    padding:5px 10px;
    border-radius:10px;
    font-size:12px;
}

</style>

</head>

<body>

<!-- NAV -->
<nav class="navbar navbar-dark">
<div class="container">
    <span class="navbar-brand">🍰 Delicias Caseras</span>

    <div>
        <a href="#productos" class="text-white me-3">Productos</a>
        <a href="#contacto" class="text-white me-3">Contacto</a>
        <a href="login.jsp" class="btn btn-success btn-sm">Entrar</a>
    </div>
</div>
</nav>

<!-- HERO -->
<section class="hero">
<div class="container">

    <h1>Tu tienda de postres online</h1>

    <p>
        Administra, vende y organiza tus productos de repostería con un sistema moderno tipo e-commerce.
    </p>

    <a href="login.jsp" class="btn-main">🛒 Ir al sistema</a>

</div>
</section>

<!-- STATS -->
<section class="section stats">
<div class="container text-center">

    <h2 class="mb-5">📊 Nuestro sistema</h2>

    <div class="row g-4">

        <div class="col-md-3">
            <div class="card-box">
                <h2>250+</h2>
                <p>Productos</p>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card-box">
                <h2>100+</h2>
                <p>Clientes</p>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card-box">
                <h2>24/7</h2>
                <p>Disponible</p>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card-box">
                <h2>5★</h2>
                <p>Calificación</p>
            </div>
        </div>

    </div>

</div>
</section>

<!-- CATEGORIAS -->
<section class="section">
<div class="container text-center">

    <h2 class="mb-5">🍩 Categorías</h2>

    <div class="row g-4">

        <div class="col-md-3">
            <div class="card-box category">🍰 Tortas</div>
        </div>

        <div class="col-md-3">
            <div class="card-box category">🍪 Galletas</div>
        </div>

        <div class="col-md-3">
            <div class="card-box category">🍮 Postres fríos</div>
        </div>

        <div class="col-md-3">
            <div class="card-box category">🧁 Cupcakes</div>
        </div>

    </div>

</div>
</section>

<!-- PRODUCTOS -->
<section id="productos" class="section" style="background:#f1f5f9;">
<div class="container">

    <h2 class="text-center mb-5">🔥 Productos destacados</h2>

    <div class="row g-4">

        <div class="col-md-4">
            <div class="product position-relative">
                <div class="badge-new">Nuevo</div>
                <img src="https://images.unsplash.com/photo-1542826438-bd32f43d626f">
                <div class="p-3">
                    <h5>Torta chocolate</h5>
                    <p>Suave y cremosa</p>
                    <b>$25.000</b>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="product">
                <img src="https://images.unsplash.com/photo-1551024601-bec78aea704b">
                <div class="p-3">
                    <h5>Cheesecake</h5>
                    <p>Fresco y ligero</p>
                    <b>$30.000</b>
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="product">
                <img src="https://images.unsplash.com/photo-1601979031925-424e53b6caaa">
                <div class="p-3">
                    <h5>Cupcakes</h5>
                    <p>Perfectos para eventos</p>
                    <b>$15.000</b>
                </div>
            </div>
        </div>

    </div>

</div>
</section>

<!-- TESTIMONIOS -->
<section class="section">
<div class="container text-center">

    <h2 class="mb-5">💬 Opiniones de clientes</h2>

    <div class="row g-4">

        <div class="col-md-4">
            <div class="testimonial">
                “Sistema muy completo, me ayuda mucho en mi negocio.”
                <br><b>- Ana</b>
            </div>
        </div>

        <div class="col-md-4">
            <div class="testimonial">
                “Todo organizado y fácil de usar.”
                <br><b>- Carlos</b>
            </div>
        </div>

        <div class="col-md-4">
            <div class="testimonial">
                “Diseño moderno, me encanta.”
                <br><b>- Laura</b>
            </div>
        </div>

    </div>

</div>
</section>

<!-- CONTACTO -->
<section id="contacto" class="section stats">
<div class="container text-center">

    <h2>📩 Contacto</h2>

    <p>Email: delicias@caseras.com</p>
    <p>WhatsApp: +57 300 000 0000</p>

</div>
</section>

<!-- FOOTER -->
<footer>
    © 2026 Delicias Caseras | E-commerce de postres
</footer>

</body>
</html>