<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>EcoGestión - Proyectos</title>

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

.nav{
    display:flex;
    gap:25px;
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

.user i:hover{
    color:#5c9d7b;
}

/* HEADER */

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

.btn-nuevo{
    border:none;
    background:linear-gradient(135deg,#5c9d7b,#85b99d);
    color:white;
    padding:14px 24px;
    border-radius:12px;
    cursor:pointer;
    font-weight:600;
    transition:.3s;
}

.btn-nuevo:hover{
    transform:translateY(-2px);
}

/* TABLE CARD */

.table-card{
    background:white;
    border-radius:20px;
    padding:25px;
    box-shadow:0 2px 10px rgba(0,0,0,.05);
}

.table-top{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:20px;
    flex-wrap:wrap;
    gap:15px;
}

.search-box{
    position:relative;
}

.search-box input{
    padding:12px 15px 12px 40px;
    border:1px solid #ddd;
    border-radius:12px;
    width:280px;
    outline:none;
}

.search-box i{
    position:absolute;
    left:15px;
    top:50%;
    transform:translateY(-50%);
    color:#888;
}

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
    padding:16px;
    text-align:left;
    color:#263238;
}

tbody td{
    padding:16px;
    border-bottom:1px solid #eee;
}

tbody tr:hover{
    background:#f8fbf9;
}

/* STATUS */

.estado{
    padding:8px 15px;
    border-radius:20px;
    font-size:13px;
    font-weight:600;
}

.completado{
    background:#daf5df;
    color:#2ecc71;
}

.pendiente{
    background:#fde8cb;
    color:#f39c12;
}

/* BUTTONS */

td:last-child{
    white-space: nowrap;
    min-width: 240px;
}

.acciones{
    display:flex;
    align-items:center;
    justify-content:center;
    gap:8px;
}

.btn-editar,
.btn-eliminar{
    border:none;
    color:white;
    padding:10px 14px;
    border-radius:10px;
    cursor:pointer;
    font-size:14px;
    font-weight:600;
    display:flex;
    align-items:center;
    justify-content:center;
    gap:6px;
    min-width:100px;
    height:40px;
    transition:.3s;
}

.btn-editar{
    background:#3498db;
}

.btn-editar:hover{
    background:#2980b9;
    transform:translateY(-2px);
}

.btn-eliminar{
    background:#e74c3c;
}

.btn-eliminar:hover{
    background:#c0392b;
    transform:translateY(-2px);
}

.btn-editar i,
.btn-eliminar i{
    font-size:14px;
}

.btn-editar:focus,
.btn-eliminar:focus{
    outline:none;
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

@media(max-width:768px){

    .sidebar{
        display:none;
    }

    .search-box input{
        width:100%;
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

    <li class="active">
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
<a href="Proyectos.jsp" class="active">Proyectos</a>
<a href="Reportes.jsp">Reportes</a>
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
                <h1>Gestión de Proyectos</h1>
                <p>Administración y seguimiento de proyectos ambientales</p>
            </div>

            <button class="btn-nuevo">
                <i class="fas fa-plus"></i>
                Nuevo Proyecto
            </button>

        </div>

        <div class="table-card">

            <div class="table-top">

                <h3>
                    <i class="fas fa-folder-tree"></i>
                    Lista de Proyectos
                </h3>

                <div class="search-box">
                    <i class="fas fa-search"></i>
                    <input type="text" placeholder="Buscar proyecto...">
                </div>

            </div>

            <div class="table-responsive">

                <table>

                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Nombre del Proyecto</th>
                            <th>Cliente</th>
                            <th>Fecha Inicio</th>
                            <th>Estado</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>

                    <tbody>

<tr>
    <td>PR001</td>
    <td>Restauración de Humedales</td>
    <td>Municipalidad Provincial</td>
    <td>10/01/2025</td>
    <td>
        <span class="estado completado">
            Completado
        </span>
    </td>
    <td>
        <div class="acciones">

            <button class="btn-editar">
                <i class="fas fa-pen-to-square"></i>
                Editar
            </button>

            <button class="btn-eliminar">
                <i class="fas fa-trash"></i>
                Eliminar
            </button>

        </div>
    </td>
</tr>

<tr>
    <td>PR002</td>
    <td>Programa de Reforestación</td>
    <td>Gobierno Regional</td>
    <td>18/02/2025</td>
    <td>
        <span class="estado pendiente">
            Pendiente
        </span>
    </td>
    <td>
        <div class="acciones">

            <button class="btn-editar">
                <i class="fas fa-pen-to-square"></i>
                Editar
            </button>

            <button class="btn-eliminar">
                <i class="fas fa-trash"></i>
                Eliminar
            </button>

        </div>
    </td>
</tr>

<tr>
    <td>PR003</td>
    <td>Monitoreo de Calidad del Agua</td>
    <td>SEDAPAR</td>
    <td>05/03/2025</td>
    <td>
        <span class="estado completado">
            Completado
        </span>
    </td>
    <td>
        <div class="acciones">

            <button class="btn-editar">
                <i class="fas fa-pen-to-square"></i>
                Editar
            </button>

            <button class="btn-eliminar">
                <i class="fas fa-trash"></i>
                Eliminar
            </button>

        </div>
    </td>
</tr>

<tr>
    <td>PR004</td>
    <td>Reducción de Residuos</td>
    <td>Empresa Minera Sur</td>
    <td>12/04/2025</td>
    <td>
        <span class="estado pendiente">
            Pendiente
        </span>
    </td>
    <td>
        <div class="acciones">

            <button class="btn-editar">
                <i class="fas fa-pen-to-square"></i>
                Editar
            </button>

            <button class="btn-eliminar">
                <i class="fas fa-trash"></i>
                Eliminar
            </button>

        </div>
    </td>
</tr>

<tr>
    <td>PR005</td>
    <td>Gestión Integral de Residuos</td>
    <td>AgroIndustria Perú</td>
    <td>21/05/2025</td>
    <td>
        <span class="estado completado">
            Completado
        </span>
    </td>
    <td>
        <div class="acciones">

            <button class="btn-editar">
                <i class="fas fa-pen-to-square"></i>
                Editar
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