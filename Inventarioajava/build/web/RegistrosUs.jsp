<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lagos H - Registro de Iniciado</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,400;0,600;0,700;1,400&family=Cinzel:wght@400;600;700&display=swap" rel="stylesheet">
 
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="Css/Web.css">
</head>
<body class="mystical-bg">
    <div class="stars-overlay"></div>
    <div class="moon-glow"></div>

    <main class="container">
        <div class="auth-card">
            <div class="card-header">
                <i class="fa-solid fa-book-skull mystical-icon"></i>
                <h1>Lagos H</h1>
                <p>Inscribe tu nombre en el Gran Libro del Senda Nocturna</p>
            </div>

            <!-- CORRECCIÓN: Usar ruta absoluta con el contexto de la app para evitar errores 404 -->
            <form action="<%=request.getContextPath()%>/RegistroServlet" method="POST" class="auth-form">
                <div class="input-group">
                    <label for="nombre"><i class="fa-solid fa-hat-wizard"></i> Nombre</label>
                    <input type="text" id="nombre" name="nombre" required placeholder="Morgana la Oscura">
                </div>

                <div class="input-group">
                    <label for="email"><i class="fa-solid fa-feather"></i> Correo</label>
                    <input type="email" id="email" name="email" required placeholder="bruja@moonlitpath.com">
                </div>

                <div class="input-group">
                    <label for="password"><i class="fa-solid fa-key"></i> Nueva Contraseña</label>
                    <input type="password" id="password" name="password" required placeholder="••••••••••••">
                </div>

                <button type="submit" class="mystical-btn">
                    <span>Registrarse</span>
                </button>
            </form>

            <div class="card-footer">
                <p>¿Ya posees una cuenta activa? <a href="index.jsp">Inicia sesión aquí</a></p>
            </div>
        </div>
    </main>

    <script>
        function showNotification(message) {
            const existing = document.querySelector('.notification-box');
            if (existing) existing.remove();

            const box = document.createElement('div');
            box.className = 'notification-box';
            box.innerHTML = `<i class="fa-solid fa-wand-magic-sparkles"></i> <span>${message}</span>`;
            document.body.appendChild(box);

            setTimeout(() => {
                box.classList.add('show');
            }, 100);

            setTimeout(() => {
                box.classList.remove('show');
                setTimeout(() => box.remove(), 500);
            }, 4000);
        }
    </script>
</body>
</html>