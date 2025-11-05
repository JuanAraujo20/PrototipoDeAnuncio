<?php
session_start();
require 'includes/db.php';

if (!isset($_SESSION['user_id'])) {
    header('Location: index.php');
    exit;
}

// Obtener anuncios
$result = $conn->query('SELECT * FROM ads');
?>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Prototipo de Anuncios</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="./assets/dashboard.css">
</head>
<body class="fullscreen-body">
<nav class="fullscreen-nav">
    <div class="nav-content">
        <span class="brand-title">Prototipo de Anuncios</span>
        <div class="nav-controls">
            <a href="logout.php" class="logout-link">Cerrar Sesión</a>
        </div>
    </div>
</nav>

<div class="fullscreen-container">
    <div class="ad-carousel">
        <?php 
        $counter = 0;
        while($ad = $result->fetch_assoc()): 
            $counter++;
        ?>
            <div class="ad-slide <?php echo $counter === 1 ? 'active' : ''; ?>" data-index="<?php echo $counter; ?>">
                <div class="ad-fullscreen">
                    <div class="ad-image-container">
                        <img src="assets/<?= $ad['imagen'] ?>" class="ad-full-image" alt="<?= $ad['titulo'] ?>">
                    </div>
                    <div class="ad-content-full">
                        <h1 class="ad-full-title"><?= $ad['titulo'] ?></h1>
                        <a href="click.php?id=<?= $ad['id'] ?>" class="fullscreen-btn" target="_blank" onclick="event.stopPropagation()">Ver Oferta Completa</a>
                    </div>
                </div>
            </div>
        <?php endwhile; ?>
    </div>
    
    <!-- Controles de navegación -->
    <button class="nav-arrow prev-arrow" id="prevAd">
        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <path d="M15 18l-6-6 6-6"/>
        </svg>
    </button>
    <button class="nav-arrow next-arrow" id="nextAd">
        <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <path d="M9 18l6-6-6-6"/>
        </svg>
    </button>
    
    <!-- Indicadores de anuncios -->
    <div class="ad-indicators">
        <?php 
        // Reiniciar el contador para los indicadores
        $result->data_seek(0);
        $indicator_count = 0;
        while($ad = $result->fetch_assoc()): 
            $indicator_count++;
        ?>
            <button class="indicator <?php echo $indicator_count === 1 ? 'active' : ''; ?>" data-index="<?php echo $indicator_count; ?>"></button>
        <?php endwhile; ?>
    </div>
</div>

<script>
document.addEventListener('DOMContentLoaded', function() {
    const slides = document.querySelectorAll('.ad-slide');
    const indicators = document.querySelectorAll('.indicator');
    const prevBtn = document.getElementById('prevAd');
    const nextBtn = document.getElementById('nextAd');
    let currentIndex = 0;
    const totalAds = slides.length;
    let isAnimating = false;
    
    function showSlide(index) {
        if (isAnimating) return;
        
        isAnimating = true;
        
        // Ocultar todos los slides
        slides.forEach(slide => slide.classList.remove('active'));
        indicators.forEach(indicator => indicator.classList.remove('active'));
        
        // Mostrar slide actual
        slides[index].classList.add('active');
        indicators[index].classList.add('active');
        
        currentIndex = index;
        
        // Permitir nueva animación después de un breve tiempo
        setTimeout(() => {
            isAnimating = false;
        }, 500);
    }
    
    // Navegación anterior
    prevBtn.addEventListener('click', function() {
        let newIndex = currentIndex - 1;
        if (newIndex < 0) newIndex = totalAds - 1;
        showSlide(newIndex);
    });
    
    // Navegación siguiente
    nextBtn.addEventListener('click', function() {
        let newIndex = currentIndex + 1;
        if (newIndex >= totalAds) newIndex = 0;
        showSlide(newIndex);
    });
    
    // Navegación por indicadores
    indicators.forEach(indicator => {
        indicator.addEventListener('click', function() {
            const index = parseInt(this.getAttribute('data-index')) - 1;
            if (index !== currentIndex) {
                showSlide(index);
            }
        });
    });
    
    // Navegación por teclado
    document.addEventListener('keydown', function(e) {
        if (e.key === 'ArrowLeft') {
            prevBtn.click();
        } else if (e.key === 'ArrowRight') {
            nextBtn.click();
        }
    });
    
    // Eliminamos completamente el evento de clic en los slides
    // para evitar conflictos con los enlaces
});
</script>
</body>
</html>