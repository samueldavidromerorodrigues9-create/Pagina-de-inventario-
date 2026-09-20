<%@page import="java.util.List"%>
<%@page import="Modelos.InventarioVO"%>
<%@page import="Modelos.InventarioDAO"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Catálogo Místico | Lagos H</title>
    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@500;700&family=Inter:wght@300;400;500;600&display=swap" rel="stylesheet">
    <!-- FontAwesome para iconos -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Enlace a tu archivo CSS -->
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
                <li class="active"><a href="catalogo.jsp"><i class="fa-solid fa-wand-magic-sparkles"></i> Categorías</a></li>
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

        <!-- Barra de Acciones y Filtros -->
        <div class="card-container" style="background: transparent; border: none; box-shadow: none; padding: 0;">
            <div class="table-actions" style="margin-bottom: 2rem;">
                <div class="search-box">
                    <i class="fa-solid fa-magnifying-glass"></i>
                    <input type="text" id="searchInput" placeholder="Buscar en el catálogo...">
                </div>
                
                <!-- Botones de Filtro por Categoría (Opcional interactivo) -->
                <div class="filter-buttons" style="display: flex; gap: 0.5rem; flex-wrap: wrap;">
                    <button class="btn-primary filter-btn active-filter" data-filter="all" style="padding: 0.5rem 1rem; font-size: 0.85rem;">Todos</button>
                    <button class="btn-secondary filter-btn" data-filter="1" style="padding: 0.5rem 1rem; font-size: 0.85rem;">Velas</button>
                    <button class="btn-secondary filter-btn" data-filter="2" style="padding: 0.5rem 1rem; font-size: 0.85rem;">Esencias</button>
                    <button class="btn-secondary filter-btn" data-filter="3" style="padding: 0.5rem 1rem; font-size: 0.85rem;">Feng Shui</button>
                </div>
            </div>

            <!-- Grilla de Tarjetas del Catálogo -->
            <%
                InventarioDAO dao = new InventarioDAO();
                List<InventarioVO> listaProductos = dao.listarProductos();
            %>
            <div class="catalog-grid" id="catalogGrid" style="display: grid; grid-template-columns: repeat(auto-fill, minmax(260px, 1fr)); gap: 1.5rem;">
                <%
                    if (listaProductos != null && !listaProductos.isEmpty()) {
                        for (InventarioVO prod : listaProductos) {
                %>
                <div class="catalog-card" data-category="<%= prod.getCategoria_id() %>" style="background-color: var(--bg-card); border: 1px solid var(--border-gold); border-radius: 16px; padding: 1.5rem; display: flex; flex-direction: column; justify-content: space-between; position: relative; box-shadow: 0 4px 20px rgba(0,0,0,0.3); transition: transform 0.3s;">
                    <div>
                        <div class="catalog-icon" style="text-align: center; font-size: 2.5rem; color: var(--border-gold); margin-bottom: 1rem;">
                            <i class="fa-solid fa-gem"></i>
                        </div>
                        <div style="font-size: 0.75rem; color: var(--text-secondary); text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 0.25rem;">
                            Categoría ID: <%= prod.getCategoria_id() %>
                        </div>
                        <h3 style="font-family: 'Cinzel', serif; font-size: 1rem; color: var(--text-primary); margin-bottom: 0.5rem;">
                            <%= prod.getNombre() %>
                        </h3>
                        <p style="font-size: 0.85rem; color: var(--text-secondary); margin-bottom: 1.5rem; line-height: 1.4;">
                            SKU: <%= prod.getCodigo_sku() %> - Artefacto místico disponible en el inventario general de Lagos H.
                        </p>
                    </div>
                    <div style="display: flex; justify-content: space-between; align-items: center; border-top: 1px solid #1f1a29; pt: 1rem; margin-top: auto; padding-top: 1rem;">
                        <span style="font-size: 1.15rem; font-weight: 700; color: var(--border-gold);">
                            $<%= String.format("%,.0f", prod.getPrecio_venta()) %> COP
                        </span>
                        <span class="badge <%= prod.getStock() <= prod.getStock_minimo() ? "badge-low" : "badge-stock" %>">
                            <%= prod.getStock() %> STOCK
                        </span>
                    </div>
                </div>
                <% 
                        }
                    } else { 
                %>
                <div style="grid-column: 1 / -1; text-align: center; color: var(--text-secondary); padding: 3rem;">
                    No hay artefactos disponibles en el catálogo por el momento.
                </div>
                <% } %>
            </div>
        </div>
    </main>

    <!-- Script para Buscador y Filtros Dinámicos -->
    <script>
        const searchInput = document.getElementById('searchInput');
        const cards = document.querySelectorAll('.catalog-card');
        const filterButtons = document.querySelectorAll('.filter-btn');

        // Búsqueda en tiempo real
        searchInput.addEventListener('keyup', (e) => {
            const term = e.target.value.toLowerCase();
            cards.forEach(card => {
                const text = card.innerText.toLowerCase();
                card.style.display = text.includes(term) ? 'flex' : 'none';
            });
        });

        // Filtrado por categoría
        filterButtons.forEach(btn => {
            btn.addEventListener('click', () => {
                filterButtons.forEach(b => b.classList.remove('active-filter'));
                btn.classList.add('active-filter');
                
                const filter = btn.getAttribute('data-filter');
                cards.forEach(card => {
                    const category = card.getAttribute('data-category');
                    if (filter === 'all' || category === filter) {
                        card.style.display = 'flex';
                    } else {
                        card.style.display = 'none';
                    }
                });
            });
        });
    </script>
</body>
</html>