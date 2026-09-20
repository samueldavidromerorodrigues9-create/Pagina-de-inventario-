<%-- 
    Document   : catalogo
    Created on : 19/09/2026, 3:55:19 p. m.
    Author     : kenny
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Catálogo | Lagos H</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;700&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    <!-- FontAwesome para iconos -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Enlace a tu archivo CSS separado -->
    <link rel="stylesheet" href="Css/Inventario.css">
</head>
<body>

    <!-- Panel Lateral -->
    <aside>
        <div>
            <div class="logo-area">
                <i class="fa-solid fa-moon"></i>
                <h1>Lagos H</h1>
            </div>
            <ul class="nav-links">
                <li><a href="Inventario.jsp"><i class="fa-solid fa-boxes-stacked"></i> Inventario</a></li>
                <li class="active"><a href="Catalogo.jsp"><i class="fa-solid fa-wand-magic-sparkles"></i> Categorías</a></li>
                <li><a href="proveedores.jsp"><i class="fa-solid fa-truck-field"></i> Proveedores</a></li>
                <li><a href="ventas.jsp"><i class="fa-solid fa-scroll"></i> Ventas</a></li>
            </ul>
        </div>
        <div class="sidebar-footer">
            <a href="index.jsp"><i class="fa-solid fa-right-from-bracket"></i> Cerrar Sesión</a>
        </div>
    </aside>

    <!-- Contenido Principal -->
    <main>
        <header>
            <div class="header-title">
                <h2>Catálogo Místico</h2>
                <p>Explora y filtra los artefactos y esencias disponibles</p>
            </div>
            <div class="user-profile">
                <img src="https://images.unsplash.com/photo-1534528741775-53994a69daeb?w=100&auto=format&fit=crop&q=80" alt="Avatar">
                <span>Maestra Bruja</span>
            </div>
        </header>

        <!-- Filtros Rápidos de Categoría -->
        <div class="table-actions" style="margin-bottom: 2rem;">
            <div class="search-box">
                <i class="fa-solid fa-magnifying-glass"></i>
                <input type="text" id="catalogSearch" placeholder="Buscar en el catálogo...">
            </div>
            <div style="display: flex; gap: 0.5rem; flex-wrap: wrap;">
                <button class="btn-secondary" style="border-color: var(--border-gold); color: var(--border-gold);">Todos</button>
                <button class="btn-secondary">Velas</button>
                <button class="btn-secondary">Esencias</button>
                <button class="btn-secondary">Feng Shui</button>
            </div>
        </div>

        <!-- Tarjetas de Productos (Catálogo) -->
        <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: 1.5rem;">
            
            <!-- Producto 1 -->
            <div class="card-container" style="padding: 1.5rem; display: flex; flex-direction: column; justify-content: space-between;">
                <div>
                    <div style="height: 140px; background: var(--bg-deep); border-radius: 8px; display: flex; align-items: center; justify-content: center; margin-bottom: 1rem; border: 1px solid #332d42;">
                        <i class="fa-solid fa-fire-flame-curved" style="font-size: 3rem; color: var(--border-gold);"></i>
                    </div>
                    <span style="font-size: 0.75rem; color: var(--border-gold); text-transform: uppercase; letter-spacing: 0.5px;">Velas y Veladoras</span>
                    <h3 style="font-family: 'Cinzel', serif; font-size: 1.1rem; margin: 0.5rem 0; color: var(--text-primary);">Velón Abrecaminos Preparado</h3>
                    <p style="font-size: 0.9rem; color: var(--text-secondary); margin-bottom: 1rem;">Preparado con esencias astrales para abrir caminos y limpiar energías densas.</p>
                </div>
                <div style="display: flex; justify-content: space-between; align-items: center; border-top: 1px solid #1f1a29; pt: 1rem; margin-top: 1rem; padding-top: 1rem;">
                    <span style="font-size: 1.25rem; font-weight: 700; color: var(--text-primary);">$12.000 COP</span>
                    <span class="badge badge-stock">18 Stock</span>
                </div>
            </div>

            <!-- Producto 2 -->
            <div class="card-container" style="padding: 1.5rem; display: flex; flex-direction: column; justify-content: space-between;">
                <div>
                    <div style="height: 140px; background: var(--bg-deep); border-radius: 8px; display: flex; align-items: center; justify-content: center; margin-bottom: 1rem; border: 1px solid #332d42;">
                        <i class="fa-solid fa-seedling" style="font-size: 3rem; color: var(--border-gold);"></i>
                    </div>
                    <span style="font-size: 0.75rem; color: var(--border-gold); text-transform: uppercase; letter-spacing: 0.5px;">Especias</span>
                    <h3 style="font-family: 'Cinzel', serif; font-size: 1.1rem; margin: 0.5rem 0; color: var(--text-primary);">Canela en Rama Sagrada</h3>
                    <p style="font-size: 0.9rem; color: var(--text-secondary); margin-bottom: 1rem;">Ideal para rituales de abundancia, prosperidad y atracción de buenas vibras.</p>
                </div>
                <div style="display: flex; justify-content: space-between; align-items: center; border-top: 1px solid #1f1a29; margin-top: 1rem; padding-top: 1rem;">
                    <span style="font-size: 1.25rem; font-weight: 700; color: var(--text-primary);">$8.500 COP</span>
                    <span class="badge badge-stock">25 Stock</span>
                </div>
            </div>

            <!-- Producto 3 -->
            <div class="card-container" style="padding: 1.5rem; display: flex; flex-direction: column; justify-content: space-between;">
                <div>
                    <div style="height: 140px; background: var(--bg-deep); border-radius: 8px; display: flex; align-items: center; justify-content: center; margin-bottom: 1rem; border: 1px solid #332d42;">
                        <i class="fa-solid fa-droplet" style="font-size: 3rem; color: var(--border-gold);"></i>
                    </div>
                    <span style="font-size: 0.75rem; color: var(--border-gold); text-transform: uppercase; letter-spacing: 0.5px;">Esencias</span>
                    <h3 style="font-family: 'Cinzel', serif; font-size: 1.1rem; margin: 0.5rem 0; color: var(--text-primary);">Esencia de Sándalo Místico</h3>
                    <p style="font-size: 0.9rem; color: var(--text-secondary); margin-bottom: 1rem;">Aroma concentrado para sahumerios, altares y meditación profunda.</p>
                </div>
                <div style="display: flex; justify-content: space-between; align-items: center; border-top: 1px solid #1f1a29; margin-top: 1rem; padding-top: 1rem;">
                    <span style="font-size: 1.25rem; font-weight: 700; color: var(--text-primary);">$15.000 COP</span>
                    <span class="badge badge-low">3 Stock</span>
                </div>
            </div>

            <!-- Producto 4 -->
            <div class="card-container" style="padding: 1.5rem; display: flex; flex-direction: column; justify-content: space-between;">
                <div>
                    <div style="height: 140px; background: var(--bg-deep); border-radius: 8px; display: flex; align-items: center; justify-content: center; margin-bottom: 1rem; border: 1px solid #332d42;">
                        <i class="fa-solid fa-coins" style="font-size: 3rem; color: var(--border-gold);"></i>
                    </div>
                    <span style="font-size: 0.75rem; color: var(--border-gold); text-transform: uppercase; letter-spacing: 0.5px;">Feng Shui</span>
                    <h3 style="font-family: 'Cinzel', serif; font-size: 1.1rem; margin: 0.5rem 0; color: var(--text-primary);">Monedas Chinas de la Abundancia</h3>
                    <p style="font-size: 0.9rem; color: var(--text-secondary); margin-bottom: 1rem;">Atadas con cinta roja para activar la energía de la riqueza en tu hogar o negocio.</p>
                </div>
                <div style="display: flex; justify-content: space-between; align-items: center; border-top: 1px solid #1f1a29; margin-top: 1rem; padding-top: 1rem;">
                    <span style="font-size: 1.25rem; font-weight: 700; color: var(--text-primary);">$20.000 COP</span>
                    <span class="badge badge-stock">20 Stock</span>
                </div>
            </div>

        </div>
    </main>

    <!-- Script de búsqueda simple -->
    <script>
        const catalogSearch = document.getElementById('catalogSearch');
        catalogSearch.addEventListener('keyup', (e) => {
            const term = e.target.value.toLowerCase();
            const cards = document.querySelectorAll('.card-container');
            // Omitimos la primera tarjeta si es necesario, o filtramos todas las que tengan texto de producto
            cards.forEach(card => {
                const text = card.innerText.toLowerCase();
                if(text.includes('catálogo místico') || text.includes('explora')) return; // ignorar contenedor principal si no aplica
                card.style.display = text.includes(term) ? 'flex' : 'none';
            });
        });
    </script>
</body>
</html>