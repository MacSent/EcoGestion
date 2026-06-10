<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>EcoGestión | Iniciar Sesión</title>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    overflow:hidden;
    position:relative;

    background:
    linear-gradient(
        rgba(16,82,49,.72),
        rgba(16,82,49,.72)
    ),
    url('https://images.unsplash.com/photo-1517048676732-d65bc937f952');

    background-size:cover;
    background-position:center;
    background-repeat:no-repeat;
}

/* EFECTOS DIFUMINADOS */

.cloud{
    position:absolute;
    border-radius:50%;
    background:rgba(255,255,255,.15);
    filter:blur(100px);
    z-index:1;
}

.cloud1{
    width:350px;
    height:350px;
    top:-80px;
    left:-80px;
}

.cloud2{
    width:450px;
    height:450px;
    bottom:-120px;
    right:-100px;
}

.cloud3{
    width:280px;
    height:280px;
    top:50%;
    left:50%;
}

/* CONTENEDOR */

.login-container{
    width:100%;
    max-width:1150px;
    display:grid;
    grid-template-columns:1fr 1fr;

    background:rgba(255,255,255,.97);

    backdrop-filter:blur(18px);

    border:1px solid rgba(255,255,255,.40);

    border-radius:30px;

    overflow:hidden;

    box-shadow:0 25px 60px rgba(0,0,0,.25);

    z-index:10;

    margin:20px;
}

/* PANEL IZQUIERDO */

.left{
    background:linear-gradient(
        135deg,
        #4d8e6c,
        #6eb28b
    );

    color:white;

    display:flex;

    flex-direction:column;

    justify-content:center;

    align-items:center;

    text-align:center;

    padding:60px;
}

.left i{
    font-size:90px;
    margin-bottom:25px;
}

.left h1{
    font-size:46px;
    margin-bottom:20px;
}

.left p{
    max-width:450px;
    font-size:18px;
    line-height:1.8;
}

.badges{
    margin-top:35px;

    display:flex;

    gap:12px;

    flex-wrap:wrap;

    justify-content:center;
}

.badges span{
    padding:10px 18px;

    border-radius:30px;

    background:rgba(255,255,255,.18);

    border:1px solid rgba(255,255,255,.25);

    font-size:14px;

    font-weight:600;
}

/* PANEL DERECHO */

.right{
    padding:60px;

    display:flex;

    flex-direction:column;

    justify-content:center;
}

.logo{
    text-align:center;
    margin-bottom:35px;
}

.logo h2{
    color:#2c3e50;
    font-size:38px;
    margin-bottom:10px;
}

.logo p{
    color:#7f8c8d;
}

/* FORMULARIO */

.form-group{
    margin-bottom:22px;
}

.form-group label{
    display:block;
    margin-bottom:8px;
    color:#34495e;
    font-weight:600;
}

.input-box{
    position:relative;
}

.input-box i{
    position:absolute;
    left:15px;
    top:50%;
    transform:translateY(-50%);
    color:#7f8c8d;
}

.input-box input{
    width:100%;

    padding:15px 15px 15px 48px;

    border:1px solid #dfe6e9;

    border-radius:14px;

    outline:none;

    font-size:15px;

    transition:.3s;
}

.input-box input:focus{
    border-color:#5c9d7b;
    box-shadow:0 0 15px rgba(92,157,123,.25);
}

.options{
    display:flex;

    justify-content:space-between;

    align-items:center;

    margin-bottom:25px;

    font-size:14px;
}

.options a{
    color:#3498db;
    text-decoration:none;
}

.btn-login{
    width:100%;

    border:none;

    padding:16px;

    border-radius:14px;

    background:linear-gradient(
        90deg,
        #5c9d7b,
        #7bb998
    );

    color:white;

    font-size:16px;

    font-weight:700;

    cursor:pointer;

    transition:.3s;
}

.btn-login:hover{
    transform:translateY(-3px);

    box-shadow:0 12px 25px rgba(92,157,123,.35);
}

/* INFO */

.info-box{
    margin-top:30px;

    padding:15px;

    background:#f4f8f5;

    border-left:5px solid #5c9d7b;

    border-radius:10px;
}

.info-box h4{
    color:#2c3e50;
    margin-bottom:8px;
}

.info-box p{
    color:#666;
    line-height:1.6;
    font-size:14px;
}

/* RESPONSIVE */

@media(max-width:950px){

    .login-container{
        grid-template-columns:1fr;
    }

    .left{
        display:none;
    }

    .right{
        padding:40px 25px;
    }

}

</style>
</head>

<body>

<div class="cloud cloud1"></div>
<div class="cloud cloud2"></div>
<div class="cloud cloud3"></div>

<div class="login-container">

    <div class="left">

        <i class="fas fa-leaf"></i>

        <h1>EcoGestión</h1>

        <p>
            Plataforma colaborativa para empresas,
            organizaciones e instituciones que impulsan
            proyectos ambientales, sostenibilidad,
            gestión de actividades y trabajo en equipo
            desde una única plataforma integrada.
        </p>


    </div>

    <div class="right">

        <div class="logo">
            <h2>Bienvenido</h2>
            <p>Accede a la plataforma EcoGestión</p>
        </div>

        <form onsubmit="window.location.replace('Dashboard.jsp'); return false;">

    <div class="form-group">

        <label>Correo Electrónico</label>

        <div class="input-box">
            <i class="fas fa-envelope"></i>

            <input
                type="email"
                name="correo"
                placeholder="correo@empresa.com"
                required>
        </div>

    </div>

    <div class="form-group">

        <label>Contraseña</label>

        <div class="input-box">
            <i class="fas fa-lock"></i>

            <input
                type="password"
                name="password"
                placeholder="Ingrese su contraseña"
                required>
        </div>

    </div>

    <div class="options">

        <label>
            <input type="checkbox">
            Recordarme
        </label>

        <a href="#">
            ¿Olvidó su contraseña?
        </a>

    </div>

    <button type="submit" class="btn-login">
        <i class="fas fa-sign-in-alt"></i>
        Ingresar al Sistema
    </button>

</form>

        <div class="info-box">

            <h4>
                <i class="fas fa-shield-alt"></i>
                Plataforma Segura
            </h4>

            <p>
                Administra proyectos ambientales,
                actividades, reportes, indicadores
                y equipos de trabajo para múltiples
                organizaciones desde un único sistema.
            </p>

        </div>

    </div>

</div>

</body>
</html>