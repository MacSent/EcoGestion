
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>EcoGestión Dashboard</title>

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
<script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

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
    min-width:0;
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

.page-title{
    margin:25px 0;
    color:#263238;
}

/* CARDS */

.cards{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
    gap:20px;
}

.card{
    background:white;
    border-radius:18px;
    padding:25px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    box-shadow:0 2px 10px rgba(0,0,0,.05);
}

.card h2{
    font-size:clamp(28px,3vw,40px);
    color:#1e293b;
}

.card p{
    color:#666;
    margin-bottom:5px;
}

.icon{
    width:65px;
    height:65px;
    border-radius:15px;
    display:flex;
    justify-content:center;
    align-items:center;
    font-size:25px;
}

.blue{
    background:#dceffd;
    color:#3498db;
}

.cyan{
    background:#d9f8f4;
    color:#16a085;
}

.orange{
    background:#fde8cb;
    color:#f39c12;
}

.green{
    background:#daf5df;
    color:#2ecc71;
}

/* ROWS */

.row{
    display:grid;
    gap:20px;
    margin-top:20px;
}

.row-two{
    grid-template-columns:minmax(0,2fr) minmax(350px,1fr);
}

.row-three{
    grid-template-columns:repeat(auto-fit,minmax(400px,1fr));
}

/* PANEL */

.panel{
    background:white;
    border-radius:18px;
    padding:25px;
    box-shadow:0 2px 10px rgba(0,0,0,.05);
    min-width:0;
}

.panel h3{
    margin-bottom:20px;
    color:#263238;
}

/* CHART */

.chart-wrapper{
    position:relative;
    width:100%;
    height:450px;
}

canvas{
    max-width:100%;
}

/* DONUT */

.estado-panel{
    display:flex;
    flex-direction:column;
}

.donut-box{
    width:100%;
    max-width:420px;
    aspect-ratio:1/1;
    margin:auto;
    position:relative;
}

.stats{
    margin-top:20px;
}

.stats div{
    display:flex;
    justify-content:space-between;
    padding:12px 0;
    border-bottom:1px solid #ececec;
}

/* PROJECTS */

.project{
    margin-bottom:25px;
}

.project h4{
    margin-bottom:10px;
}

.progress{
    width:100%;
    height:10px;
    background:#e5e7eb;
    border-radius:30px;
}

.progress-bar{
    height:100%;
    border-radius:30px;
}

.bg-green{
    background:#2ecc71;
}

.bg-blue{
    background:#3498db;
}

.bg-orange{
    background:#f39c12;
}

.bg-purple{
    background:#9b59b6;
}

.percent{
    text-align:right;
    margin-top:6px;
    color:#666;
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
    font-weight:600;
    color:#263238;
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

.user i{
    color:#555;
    cursor:pointer;
}

.user i:hover{
    color:#5c9d7b;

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

@media(max-width:1400px){

    .row-two{
        grid-template-columns:1fr;
    }

}

@media(max-width:992px){

    .sidebar{
        width:220px;
    }

}

@media(max-width:768px){

    .sidebar{
        display:none;
    }

    .main{
        padding:15px;
    }

    .topbar{
        flex-direction:column;
        align-items:flex-start;
    }

    .row-three{
        grid-template-columns:1fr;
    }

    .chart-wrapper{
        height:300px;
    }

    .donut-box{
        max-width:300px;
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

        <!-- SIDEBAR -->

<ul class="menu">

    <li class="active">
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

<a href="Dashboard.jsp" class="active">Dashboard</a>
<a href="Proyectos.jsp">Proyectos</a>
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

        <h1 class="page-title"></h1>

        <div class="cards">

            <div class="card">
                <div>
                    <p>Proyectos Activos</p>
                    <h2>16</h2>
                </div>
                <div class="icon blue">
                    <i class="fas fa-folder-open"></i>
                </div>
            </div>

            <div class="card">
                <div>
                    <p>Actividades</p>
                    <h2>54</h2>
                </div>
                <div class="icon cyan">
                    <i class="fas fa-tasks"></i>
                </div>
            </div>

            <div class="card">
                <div>
                    <p>Completadas</p>
                    <h2>38</h2>
                </div>
                <div class="icon orange">
                    <i class="fas fa-check-circle"></i>
                </div>
            </div>

            <div class="card">
                <div>
                    <p>Pendientes</p>
                    <h2>12</h2>
                </div>
                <div class="icon green">
                    <i class="fas fa-clock"></i>
                </div>
            </div>

        </div>

        <div class="row row-two">

            <div class="panel">

    <div style="display:flex;
                justify-content:space-between;
                align-items:center;
                flex-wrap:wrap;
                gap:15px;
                margin-bottom:20px;">

        <h3>Estadística de Proyectos Ambientales</h3>

        <div style="display:flex;
                    gap:15px;
                    align-items:center;
                    flex-wrap:wrap;">

            <div>
                <label style="font-weight:600;">
                    Desde:
                </label>

                <input type="month"
                       id="fechaInicio"
                       value="2025-01"
                       style="padding:8px 12px;
                              border:1px solid #ddd;
                              border-radius:8px;">
            </div>

            <div>
                <label style="font-weight:600;">
                    Hasta:
                </label>

                <input type="month"
                       id="fechaFin"
                       value="2025-12"
                       style="padding:8px 12px;
                              border:1px solid #ddd;
                              border-radius:8px;">
            </div>

            <button id="btnFiltrar"
                    style="padding:10px 18px;
                           border:none;
                           border-radius:10px;
                           background:#5c9d7b;
                           color:white;
                           cursor:pointer;
                           font-weight:600;">

                Filtrar

            </button>

        </div>

    </div>

    <div class="chart-wrapper">
        <canvas id="barChart"></canvas>
    </div>

</div>

            <div class="panel estado-panel">

                <h3>Estado de Actividades Ambientales</h3>

                <div class="donut-box">
                    <canvas id="pieChart"></canvas>
                </div>

                <div class="stats">

                    <div>
                        <span>Completadas</span>
                        <strong>38</strong>
                    </div>

                    <div>
                        <span>En Curso</span>
                        <strong>12</strong>
                    </div>

                    <div>
                        <span>Pendientes</span>
                        <strong>4</strong>
                    </div>

                    <div>
                        <span>Total Actividades</span>
                        <strong>54</strong>
                    </div>

                </div>

            </div>

        </div>

        <div class="row row-three">

            <div class="panel">

                <h3>Proyectos Ambientales</h3>

                <div class="project">
                    <h4>Restauración de Humedales</h4>
                    <div class="progress">
                        <div class="progress-bar bg-green" style="width:75%"></div>
                    </div>
                    <div class="percent">75%</div>
                </div>

                <div class="project">
                    <h4>Programa de Reforestación</h4>
                    <div class="progress">
                        <div class="progress-bar bg-blue" style="width:60%"></div>
                    </div>
                    <div class="percent">60%</div>
                </div>

                <div class="project">
                    <h4>Monitoreo de Calidad del Agua</h4>
                    <div class="progress">
                        <div class="progress-bar bg-orange" style="width:90%"></div>
                    </div>
                    <div class="percent">90%</div>
                </div>

                <div class="project">
                    <h4>Reducción de Residuos</h4>
                    <div class="progress">
                        <div class="progress-bar bg-purple" style="width:45%"></div>
                    </div>
                    <div class="percent">45%</div>
                </div>

            </div>

            <div class="panel">

                <h3>Proyectos Recientes</h3>

                <div class="stats">
                    <div><span>Restauración de Humedales</span><strong>75%</strong></div>
                    <div><span>Programa de Reforestación</span><strong>60%</strong></div>
                    <div><span>Monitoreo de Calidad del Agua</span><strong>90%</strong></div>
                    <div><span>Reducción de Residuos</span><strong>45%</strong></div>
                    <div><span>Actividades Completadas</span><strong>38</strong></div>
                    <div><span>Pendientes</span><strong>12</strong></div>
                </div>

            </div>

        </div>

    </main>

</div>

<script>

const meses = [
    'Ene','Feb','Mar','Abr',
    'May','Jun','Jul','Ago',
    'Sep','Oct','Nov','Dic'
];

const proyectos = [
    30,40,35,50,
    45,60,70,65,
    75,80,90,85
];

const meta = [
    25,35,38,48,
    55,70,80,90,
    95,92,94,90
];

let graficoBarra;

/* =========================
   GRAFICO BARRAS + LINEA
========================= */

function crearGrafico(inicio,fin){

    const labels = meses.slice(inicio,fin + 1);

    const datosBarras =
    proyectos.slice(inicio,fin + 1);

    const datosLinea =
    meta.slice(inicio,fin + 1);

    if(graficoBarra){
        graficoBarra.destroy();
    }

    graficoBarra = new Chart(
        document.getElementById('barChart'),
        {

            data:{

                labels:labels,

                datasets:[

                    {
                        type:'bar',

                        label:'Proyectos Ejecutados',

                        data:datosBarras,

                        backgroundColor:'#5c9d7b',

                        borderRadius:10,

                        maxBarThickness:45
                    },

                    {
                        type:'line',

                        label:'Meta Mensual',

                        data:datosLinea,

                        borderColor:'#3498db',

                        backgroundColor:'#3498db',

                        pointBackgroundColor:'#3498db',

                        pointBorderColor:'#ffffff',

                        pointBorderWidth:3,

                        pointRadius:7,

                        pointHoverRadius:10,

                        borderWidth:4,

                        tension:0.4,

                        fill:false
                    }

                ]

            },

            options:{

                responsive:true,

                maintainAspectRatio:false,

                interaction:{
                    mode:'index',
                    intersect:false
                },

                plugins:{

                    legend:{
                        position:'top'
                    },

                    tooltip:{
                        enabled:true
                    }

                },

                scales:{

                    y:{
                        beginAtZero:true,
                        max:100,

                        ticks:{
                            stepSize:10
                        }
                    }

                }

            }

        }

    );

}

/* =========================
   GRAFICO DONUT
========================= */

new Chart(
    document.getElementById('pieChart'),
    {

        type:'doughnut',

        data:{

            labels:[
                'Completadas',
                'En Curso',
                'Pendientes'
            ],

            datasets:[{

                data:[
                    38,
                    12,
                    4
                ],

                backgroundColor:[
                    '#2ecc71',
                    '#3498db',
                    '#f39c12'
                ],

                borderWidth:0

            }]

        },

        options:{

            responsive:true,

            maintainAspectRatio:false,

            cutout:'65%',

            plugins:{

                legend:{
                    position:'bottom'
                }

            }

        }

    }

);

/* =========================
   CARGA INICIAL
========================= */

crearGrafico(0,11);

/* =========================
   FILTRO POR FECHAS
========================= */

document
.getElementById('btnFiltrar')
.addEventListener('click',()=>{

    const fechaInicio =
    document.getElementById('fechaInicio').value;

    const fechaFin =
    document.getElementById('fechaFin').value;

    if(!fechaInicio || !fechaFin){

        alert('Seleccione ambas fechas');
        return;

    }

    const inicio =
    parseInt(fechaInicio.split('-')[1]) - 1;

    const fin =
    parseInt(fechaFin.split('-')[1]) - 1;

    if(fin < inicio){

        alert('La fecha final debe ser mayor que la inicial');
        return;

    }

    crearGrafico(inicio,fin);

});

</script>

</body>
</html>