<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!doctype html>
<html lang="es">
<head>
    <meta charset="utf-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <title>GTE</title>
</head>
<body class="m-0 p-0 overflow-x-hidden">
<div class="row vh-100 g-0">
    <div style="background-color: #1E5B4F" class="col-md-5 brand-section p-5 d-flex flex-column justify-content-between text-white">
        <h5>Gobierno del estado de Morelos</h5>

        <div>
            <h4 style="color: #D3C2A3">PODER JUDICIAL DEL ESTADO</h4>
            <h2>Gestión de Tocas en Demandas</h2>
            <p>Plataforma para la gestión de tocas</p>
        </div>
        <div></div>
    </div>

    <div style="background-color: #F4F3EF" class="col-md-7 p-5 d-flex flex-column justify-content-center ">
        <div class="w-75 mx-auto">
            <h1>Inicio de sesión</h1>
            <p style="color: #161A1D">Ingrese sus credenciales para entrar al sistema</p>
            <form action="/usuario">
                <div class="mb-3">
                    <label class="form-label fw-bold">Correo Institucional:</label>
                    <input class="form-control" type="email" name="Correo" placeholder="Ingresa tu correo" required>
                </div>
                <div class="mb-3">
                    <label class="form-label fw-bold">Contraseña:</label>
                    <input class="form-control" type="password" name="contra" placeholder="Ingresa tu contrasena" required>
                </div>
                <button class="btn text-white fw-bold w-100" type="submit" style="background-color: #1E5B4F">Ingresar</button>
            </form>
        </div>
    </div>
</div>
</body>
</html>