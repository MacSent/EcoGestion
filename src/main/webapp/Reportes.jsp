<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>EcoGestión - Reportes</title>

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
}

.logo{
    display:flex;
    align-items:center;
    gap:12px;
    margin-bottom:35px;
}

.logo i{
    font-size:40px;
    color:#5c9d7b;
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
    border-radius:12px;
    margin-bottom:10px;
    cursor:pointer;
    transition:.3s;
    font-weight:600;
    color:#455a64;
}

.menu li:hover{
    background:#dce9df;
}

.menu li.active{
    background:linear-gradient(135deg,#5c9d7b,#85b99d);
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
}

.nav{
    display:flex;
    gap:30px;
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
    cursor:pointer;
    color:#555;
}

/* HEADER */

.page-header{
    margin:30px 0;
    display:flex;
    justify-content:space-between;
    align-items:center;
    flex-wrap:wrap;
    gap:15px;
}

.page-header h1{
    color:#263238;
    font-size:34px;
}

.btn-reporte{
    border:none;
    background:linear-gradient(135deg,#5c9d7b,#85b99d);
    color:white;
    padding:14px 25px;
    border-radius:12px;
    cursor:pointer;
    font-size:15px;
    font-weight:600;
}

.btn-reporte:hover{
    opacity:.9;
}

/* CARD */

.card{
    background:white;
    border-radius:20px;
    padding:25px;
    box-shadow:0 2px 10px rgba(0,0,0,.05);
}

/* TABLE */

.table-responsive{
    overflow-x:auto;
}

table{
    width:100%;
    border-collapse:collapse;
}

thead{
    background:#edf5ef;
}

thead th{
    padding:18px;
    text-align:left;
    color:#263238;
}

tbody td{
    padding:18px;
    border-bottom:1px solid #eee;
}

tbody tr:hover{
    background:#f8fbf9;
}

/* FORMATOS */

.formato{
    background:#eef2f7;
    padding:8px 15px;
    border-radius:8px;
    font-weight:600;
    display:inline-block;
}

/* BOTONES */

.acciones{
    display:flex;
    gap:8px;
    flex-wrap:nowrap;
}

.btn-descargar{
    border:none;
    background:#3498db;
    color:white;
    padding:10px 15px;
    border-radius:10px;
    cursor:pointer;
    display:flex;
    align-items:center;
    gap:6px;
    font-weight:600;
}

.btn-eliminar{
    border:none;
    background:#e74c3c;
    color:white;
    padding:10px 15px;
    border-radius:10px;
    cursor:pointer;
    display:flex;
    align-items:center;
    gap:6px;
    font-weight:600;
}

.btn-descargar:hover{
    background:#2980b9;
}

.btn-eliminar:hover{
    background:#c0392b;
}

.menu li a{
    display:block;
    width:100%;
    text-decoration:none;
    color:inherit;
}

.menu li a:hover{
    color:inherit;
}



.user a{
    text-decoration:none;
    color:#555;
}

.admin-link{
    color:#263238;
    font-weight:600;
}

.admin-link:hover{
    color:#5c9d7b;
}

.user img{
    cursor:pointer;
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

@media(max-width:768px){

    .sidebar{
        display:none;
    }

    .topbar{
        flex-direction:column;
        align-items:flex-start;
        gap:15px;
    }

    .nav{
        flex-wrap:wrap;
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

    <li class="active">
        <a href="Reportes.jsp">
            <i class="fas fa-file-alt"></i>
            Reportes
        </a>
    </li>

    <li>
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
<a href="Reportes.jsp" class="active">Reportes</a>
<a href="Perfil.jsp">Mi Perfil</a>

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
                <h1>Generación de Reportes</h1>
            </div>

            <button class="btn-reporte">
                <i class="fas fa-plus"></i>
                Generar Nuevo Reporte
            </button>

        </div>

        <div class="card">

            <div class="table-responsive">

                <table>

                    <thead>
                        <tr>
                            <th>Fecha de Generación</th>
                            <th>Tipo de Reporte</th>
                            <th>Formato</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>

                    <tbody>

                        <tr>
                            <td>20/04/2025</td>
                            <td>Reporte de Avance</td>
                            <td><span class="formato">PDF</span></td>
                            <td>
                                <div class="acciones">
                                    <button class="btn-descargar">
                                        <i class="fas fa-download"></i>
                                        Descargar
                                    </button>

                                    <button class="btn-eliminar">
                                        <i class="fas fa-trash"></i>
                                        Eliminar
                                    </button>
                                </div>
                            </td>
                        </tr>

                        <tr>
                            <td>15/04/2025</td>
                            <td>Informe Mensual</td>
                            <td><span class="formato">XLSX</span></td>
                            <td>
                                <div class="acciones">
                                    <button class="btn-descargar">
                                        <i class="fas fa-download"></i>
                                        Descargar
                                    </button>

                                    <button class="btn-eliminar">
                                        <i class="fas fa-trash"></i>
                                        Eliminar
                                    </button>
                                </div>
                            </td>
                        </tr>

                        <tr>
                            <td>05/04/2025</td>
                            <td>Reporte Final</td>
                            <td><span class="formato">WORD</span></td>
                            <td>
                                <div class="acciones">
                                    <button class="btn-descargar">
                                        <i class="fas fa-download"></i>
                                        Descargar
                                    </button>

                                    <button class="btn-eliminar">
                                        <i class="fas fa-trash"></i>
                                        Eliminar
                                    </button>
                                </div>
                            </td>
                        </tr>

                        <tr>
                            <td>01/04/2025</td>
                            <td>Reporte Ambiental</td>
                            <td><span class="formato">PDF</span></td>
                            <td>
                                <div class="acciones">
                                    <button class="btn-descargar">
                                        <i class="fas fa-download"></i>
                                        Descargar
                                    </button>

                                    <button class="btn-eliminar">
                                        <i class="fas fa-trash"></i>
                                        Eliminar
                                    </button>
                                </div>
                            </td>
                        </tr>

                    </tbody>

                </table>

            </div>

        </div>

    </main>

</div>

</body>
</html>