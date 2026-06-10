<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Mi Perfil - EcoGestión</title>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',sans-serif;
}

body{
    background:#f5f7fb;
    overflow-x:hidden;
}

.container{
    display:flex;
    min-height:100vh;
}

/* SIDEBAR */

.sidebar{
    width:260px;
    background:#edf5ef;
    border-right:1px solid #ddd;
    padding:20px;
    flex-shrink:0;
}

.logo{
    display:flex;
    align-items:center;
    gap:12px;
    margin-bottom:35px;
}

.logo i{
    color:#5c9d7b;
    font-size:38px;
}

.logo h2{
    color:#263238;
}

.logo small{
    color:#777;
}

.menu{
    list-style:none;
}

.menu li{
    padding:15px;
    margin-bottom:10px;
    border-radius:12px;
    cursor:pointer;
    color:#445;
    font-weight:600;
    transition:.3s;
}

.menu li:hover{
    background:#dce9df;
}

.menu li.active{
    background:linear-gradient(90deg,#5c9d7b,#85b99d);
    color:white;
}

.menu li i{
    margin-right:10px;
}

/* MAIN */

.main{
    flex:1;
    padding:20px;
}

/* TOPBAR */

.topbar{
    background:white;
    border-radius:18px;
    padding:20px 25px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    box-shadow:0 2px 10px rgba(0,0,0,.05);
    flex-wrap:wrap;
    gap:15px;
}

/* NAVEGACION SUPERIOR */

.nav{
    display:flex;
    gap:25px;
    flex-wrap:wrap;
}

.nav a{
    text-decoration:none;
    color:#555;
    font-weight:600;
    transition:.3s;
}

.nav a:hover{
    color:#5c9d7b;
}

.nav a.active{
    color:#5c9d7b;
    border-bottom:3px solid #5c9d7b;
    padding-bottom:8px;
}

.user{
    display:flex;
    align-items:center;
    gap:15px;
}

.user img{
    width:42px;
    height:42px;
    border-radius:50%;
}

.user i{
    color:#555;
    cursor:pointer;
}

.user i:hover{
    color:#5c9d7b;
}

/* PAGE HEADER */

.page-header{
    margin:25px 0;
    display:flex;
    justify-content:space-between;
    align-items:center;
    flex-wrap:wrap;
    gap:15px;
}

.page-header h1{
    color:#263238;
}

.page-header p{
    color:#777;
    margin-top:5px;
}

.btn-editar-perfil{
    border:none;
    background:linear-gradient(135deg,#5c9d7b,#85b99d);
    color:white;
    padding:14px 24px;
    border-radius:12px;
    cursor:pointer;
    font-weight:600;
}

/* PERFIL */

.perfil-grid{
    display:grid;
    grid-template-columns:340px 1fr;
    gap:25px;
}

.perfil-card{
    background:white;
    border-radius:20px;
    padding:30px;
    text-align:center;
    box-shadow:0 2px 10px rgba(0,0,0,.05);
}

.foto-perfil{
    width:150px;
    height:150px;
    border-radius:50%;
    margin:auto;
    background:linear-gradient(135deg,#5c9d7b,#85b99d);
    display:flex;
    align-items:center;
    justify-content:center;
    color:white;
    font-size:60px;
}

.perfil-card h2{
    margin-top:20px;
    color:#263238;
}

.cargo{
    color:#555;
    margin-top:8px;
}

.empresa{
    color:#888;
    margin-top:5px;
}

.btn-foto{
    width:100%;
    border:none;
    margin-top:20px;
    padding:12px;
    border-radius:10px;
    background:#edf5ef;
    color:#5c9d7b;
    font-weight:600;
    cursor:pointer;
}

.datos-extra{
    margin-top:25px;
    text-align:left;
}

.datos-extra div{
    padding:15px 0;
    border-top:1px solid #eee;
    color:#555;
}

/* INFO */

.perfil-info{
    display:flex;
    flex-direction:column;
    gap:20px;
}

.card-info{
    background:white;
    border-radius:20px;
    padding:25px;
    box-shadow:0 2px 10px rgba(0,0,0,.05);
}

.card-header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:20px;
}

.card-header a{
    text-decoration:none;
    color:#5c9d7b;
    font-weight:600;
}

.info-grid{
    display:grid;
    grid-template-columns:1fr 1fr;
    gap:15px;
}

.campo{
    display:flex;
    flex-direction:column;
}

.campo label{
    margin-bottom:8px;
    color:#555;
    font-size:14px;
}

.campo input{
    border:none;
    background:#f7f8fa;
    padding:12px;
    border-radius:10px;
}

.full{
    grid-column:1/3;
}

/* ESTADISTICAS */

.estadisticas{
    display:grid;
    grid-template-columns:repeat(3,1fr);
    gap:15px;
}

.stat{
    padding:25px;
    text-align:center;
    border-radius:15px;
}

.stat h2{
    margin-bottom:10px;
}

.verde{
    background:#edf7ef;
    color:#2ecc71;
}

.azul{
    background:#eef5ff;
    color:#3498db;
}

.naranja{
    background:#fff4e6;
    color:#f39c12;
}

/* ENLACES MENU */

.menu li a{
    display:block;
    width:100%;
    text-decoration:none;
    color:inherit;
}

.menu li a:hover{
    color:inherit;
}





/* USUARIO */

.user a{
    text-decoration:none;
}

.admin-link{
    color:#263238;
    font-weight:600;
}

.admin-link:hover{
    color:#5c9d7b;
}

.user img{
    width:42px;
    height:42px;
    border-radius:50%;
    cursor:pointer;
}

/* ICONOS */

.user i{
    color:#555;
    cursor:pointer;
    transition:.3s;
}

.user i:hover{
    color:#5c9d7b;
}

.btn-logout{
    width:100%;
    border:none;
    margin-top:12px;
    padding:12px;
    border-radius:10px;
    background:#e74c3c;
    color:white;
    font-weight:600;
    cursor:pointer;
    transition:.3s;
}

.btn-logout:hover{
    background:#c0392b;
    transform:translateY(-2px);
}

.btn-logout i{
    margin-right:8px;
}

.logout-link{
    text-decoration:none;
    background:linear-gradient(135deg,#5c9d7b,#85b99d);
    color:white !important;
    padding:10px 15px;
    border-radius:10px;
    font-weight:600;
    display:flex;
    align-items:center;
    gap:8px;
    transition:.3s;
}

.logout-link:hover{
    background:linear-gradient(135deg,#4d8a6c,#76ab8f);
    color:white !important;
}
/* RESPONSIVE */

@media(max-width:992px){

    .sidebar{
        display:none;
    }

    .perfil-grid{
        grid-template-columns:1fr;
    }

    .info-grid{
        grid-template-columns:1fr;
    }

    .full{
        grid-column:auto;
    }

    .estadisticas{
        grid-template-columns:1fr;
    }

}

</style>
</head>

<body>

<div class="container">

    <aside class="sidebar">

        <div class="logo">
            <i class="fas fa-leaf"></i>
            <div>
                <h2>EcoGestión</h2>
                <small>Perú S.A.C.</small>
            </div>
        </div>

        <ul class="menu">

    <li>
        <a href="Dashboard.jsp">
            <i class="fas fa-chart-pie"></i>
            Dashboard
        </a>
    </li>

    <li>
        <a href="Proyectos.jsp">
            <i class="fas fa-folder-open"></i>
            Proyectos
        </a>
    </li>

    <li>
        <a href="Reportes.jsp">
            <i class="fas fa-file-alt"></i>
            Reportes
        </a>
    </li>

    <li class="active">
        <a href="Perfil.jsp">
            <i class="fas fa-user"></i>
            Mi Perfil
        </a>
    </li>

</ul>

    </aside>

    <main class="main">

        <div class="topbar">

            <div class="nav">

<a href="Dashboard.jsp">Dashboard</a>
<a href="Proyectos.jsp">Proyectos</a>
<a href="Reportes.jsp">Reportes</a>
<a href="Perfil.jsp" class="active">Mi Perfil</a>

</div>

            <div class="user">

    <a href="Perfil.jsp">
        <img src="https://cdn-icons-png.flaticon.com/512/149/149071.png">
    </a>

    <a href="Perfil.jsp" class="admin-link">
        María González
    </a>

    <i class="fas fa-bell"></i>

    <i class="fas fa-cog"></i>

    <a href="Login.jsp" class="logout-link">
        <i class="fas fa-right-from-bracket"></i>
        Salir
    </a>

</div>

        </div>

        <div class="page-header">

            <div>
                <h1>Mi Perfil</h1>
                <p>Información personal y empresarial</p>
            </div>

            <button class="btn-editar-perfil">
                <i class="fas fa-user-pen"></i>
                Editar Perfil
            </button>

        </div>

        <div class="perfil-grid">

            <div class="perfil-card">

                <div class="foto-perfil">
                    <i class="fas fa-user"></i>
                </div>

                <h2>María González</h2>

                <p class="cargo">
                    Coordinadora de Proyectos
                </p>

                <p class="empresa">
                    EcoGestión Perú S.A.C.
                </p>

                <button class="btn-foto">
                    <i class="fas fa-camera"></i>
                    Cambiar Foto
                </button>
                
                <button class="btn-logout"
        onclick="window.location.href='Login.jsp'">

    <i class="fas fa-right-from-bracket"></i>
    Cerrar Sesión

</button>

                <div class="datos-extra">

                    <div>
                        <i class="fas fa-calendar"></i>
                        Fecha de ingreso<br>
                        <strong>15/01/2024</strong>
                    </div>

                    <div>
                        <i class="fas fa-location-dot"></i>
                        Ubicación<br>
                        <strong>Lima, Perú</strong>
                    </div>

                </div>

            </div>

            <div class="perfil-info">

                <div class="card-info">

                    <div class="card-header">
                        <h3>Información Personal</h3>
                    </div>

                    <div class="info-grid">

                        <div class="campo">
                            <label>Nombre Completo</label>
                            <input type="text" value="María González" readonly>
                        </div>

                        <div class="campo">
                            <label>Correo Electrónico</label>
                            <input type="text" value="maria.gonzalez@ecogestion.com" readonly>
                        </div>

                        <div class="campo">
                            <label>Teléfono</label>
                            <input type="text" value="+51 987654321" readonly>
                        </div>

                        <div class="campo">
                            <label>Cargo / Rol</label>
                            <input type="text" value="Coordinadora de Proyectos" readonly>
                        </div>

                    </div>

                </div>

                <div class="card-info">

                    <h3>Empresa Afiliada</h3>

                    <br>

                    <div class="info-grid">

                        <div class="campo">
                            <label>Nombre Empresa</label>
                            <input type="text" value="EcoGestión Perú S.A.C." readonly>
                        </div>

                        <div class="campo">
                            <label>Tipo Empresa</label>
                            <input type="text" value="Consultoría Ambiental" readonly>
                        </div>

                        <div class="campo full">
                            <label>Ubicación</label>
                            <input type="text" value="Lima, Perú" readonly>
                        </div>

                    </div>

                </div>

                <div class="card-info">

                    <h3>Estadísticas de Actividad</h3>

                    <br>

                    <div class="estadisticas">

                        <div class="stat verde">
                            <h2>12</h2>
                            <span>Proyectos Activos</span>
                        </div>

                        <div class="stat azul">
                            <h2>38</h2>
                            <span>Tareas Completadas</span>
                        </div>

                        <div class="stat naranja">
                            <h2>5</h2>
                            <span>Reportes Generados</span>
                        </div>

                    </div>

                </div>

            </div>

        </div>

    </main>

</div>

</body>
</html>