<%-- 
    Document   : index
    Created on : 19/09/2026, 2:21:32 p. m.
    Author     : kenny
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lagos H - Inicio de Sesión</title>
    <link rel="stylesheet" href="Css/Web.css">      
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Cormorant+Garamond:ital,wght@0,400;0,600;0,700;1,400&family=Cinzel:wght@400;600;700&display=swap" rel="stylesheet">
    <!-- FontAwesome for mystical icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
</head>
<body class="mystical-bg">
    <div class="stars-overlay"></div>
    <div class="moon-glow"></div>

    <main class="container">
        <div class="auth-card">
            <div class="card-header">
                <i class="fa-solid fa-moon mystical-icon"></i>
                <h1>Lagos H</h1>
                <p>Cruza el umbral de los secretos ancestrales</p>
            </div>

            <!-- MODIFICADO: Apunta al LoginServlet y usa method="POST" con los name necesarios -->
            <form id="loginForm" class="auth-form" action="LoginServlet" method="POST">
                <div class="input-group">
                    <label for="email"><i class="fa-solid fa-feather"></i> Correo </label>
                    <input type="email" id="email" name="email" required placeholder="bruja@moonlitpath.com">
                </div>

                <div class="input-group">
                    <label for="password"><i class="fa-solid fa-key"></i> Contraseña</label>
                    <input type="password" id="password" name="password" required placeholder="••••••••••••">
                </div>

                <div class="form-actions">
                    <a href="#" class="forgot-link">¿Olvidaste tu contraseña?</a>
                </div>

                <button type="submit" class="mystical-btn">
                    <span>Ingresar</span>
                </button>
            </form>

            <div class="card-footer">
                <p>¿No tienes cuenta? <a href="RegistrosUs.jsp">Regístrate aquí</a></p>
            </div>
        </div>
    </main>

    <!-- Caja de notificación flotante -->
    <div class="notification-box" id="notificationBox">
        <i class="fa-solid fa-wand-magic-sparkles"></i>
        <span id="notificationText">Credenciales incorrectas o error de acceso.</span>
    </div>

    <!-- Script para detectar errores enviados por el Servlet -->
    <script>
        // Verificamos si la URL trae un parámetro de error (ej: index.jsp?error=credenciales)
        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.has('error')) {
            const notificationBox = document.getElementById('notificationBox');
            const notificationText = document.getElementById('notificationText');
            
            if(urlParams.get('error') === 'credenciales') {
                notificationText.textContent = "¡Correo o contraseña incorrectos!";
            } else {
                notificationText.textContent = "¡Error en la base de datos!";
            }

            notificationBox.classList.add('show');
            
            // Ocultar la notificación después de 4 segundos
            setTimeout(() => {
                notificationBox.classList.remove('show');
            }, 4000);
        }
    </script>
</body>
</html>