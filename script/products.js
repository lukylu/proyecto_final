document.addEventListener('DOMContentLoaded', () => {

    // --- 1. Marcador de Favoritos ---
    const favoriteBtn = document.getElementById('favorite-btn');
    const iconElement = favoriteBtn.querySelector('i');
    
    favoriteBtn.addEventListener('click', () => {
        // Alternar la clase 'activo' en el botón para el CSS
        favoriteBtn.classList.toggle('activo');

        // Cambiar el ícono de Font Awesome entre vacío (far) y sólido (fas)
        if (favoriteBtn.classList.contains('activo')) {
            // Guardado en favoritos
            iconElement.classList.remove('far', 'fa-bookmark');
            iconElement.classList.add('fas', 'fa-bookmark');
            console.log('Producto guardado en favoritos.');
        } else {
            // Eliminado de favoritos
            iconElement.classList.remove('fas', 'fa-bookmark');
            iconElement.classList.add('far', 'fa-bookmark');
            console.log('Producto eliminado de favoritos.');
        }
    });

    // --- 2. Menús Desplegables (Accordion) ---
    const accordionHeaders = document.querySelectorAll('.cabecera-acordeon');

    accordionHeaders.forEach(header => {
        header.addEventListener('click', () => {
            const content = header.parentElement.querySelector('.contenido-acordeon');
            const isExpanded = header.getAttribute('aria-expanded') === 'true';
            const toggleIcon = header.querySelector('.icono-alternar');

            // Alternar el estado
            if (isExpanded) {
                // Cerrar
                header.setAttribute('aria-expanded', 'false');
                content.classList.remove('abierto');
                toggleIcon.textContent = '+';
            } else {
                // Opcional: Cerrar cualquier otro que esté abierto
                accordionHeaders.forEach(otherHeader => {
                    if (otherHeader !== header) {
                        otherHeader.setAttribute('aria-expanded', 'false');
                        otherHeader.parentElement.querySelector('.contenido-acordeon').classList.remove('abierto');
                        otherHeader.querySelector('.icono-alternar').textContent = '+';
                    }
                });
                
                // Abrir el actual
                header.setAttribute('aria-expanded', 'true');
                content.classList.add('abierto');
                toggleIcon.textContent = '-';
            }
        });
    });

    // --- 3. Selección de Talla (Opcional) ---
    const sizeBtns = document.querySelectorAll('.boton-talla');
    sizeBtns.forEach(btn => {
        btn.addEventListener('click', () => {
            // Remover 'activa' de todos
            sizeBtns.forEach(b => b.classList.remove('activa'));
            // Agregar 'activa' al seleccionado
            btn.classList.add('activa');
        });
    });
});