<?php
session_start();
require 'includes/db.php';

$message = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $name = $_POST['name'];
    $email = $_POST['email'];
    $password = password_hash($_POST['password'], PASSWORD_DEFAULT);

    $stmt = $conn->prepare('INSERT INTO users (name, email, password) VALUES (?, ?, ?)');
    $stmt->bind_param('sss', $name, $email, $password);
    if ($stmt->execute()) {
        header('Location: index.php');
        exit;
    } else {
        $message = 'Error al registrar.';
    }
}
?>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Registro - Prototipo de Anuncios</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="./assets/registros.css">
</head>
<body class="login-body">
<div class="login-container">
    <div class="login-card">
        <div class="login-header">
            <h2>Registro</h2>
            <p>Crea tu cuenta para acceder a los anuncios</p>
        </div>
        
        <?php if ($message): ?>
            <div class="error-message">
                <span class="error-icon">!</span>
                <span><?= $message ?></span>
            </div>
        <?php endif; ?>
        
        <form method="post" class="login-form">
            <div class="input-group">
                <span class="input-label">Nombre</span>
                <div class="input-wrapper">
                    <input type="text" name="name" required>
                    <i class="input-icon">👤</i>
                </div>
            </div>
            <div class="input-group">
                <span class="input-label">Email</span>
                <div class="input-wrapper">
                    <input type="email" name="email" required>
                    <i class="input-icon">@</i>
                </div>
            </div>
            <div class="input-group">
                <span class="input-label">Contraseña</span>
                <div class="input-wrapper">
                    <input type="password" name="password" required>
                    <i class="input-icon">🔒</i>
                </div>
            </div>
            <div class="form-footer">
                <a href="index.php" class="register-link">¿Ya tienes cuenta? Inicia Sesión</a>
            </div>
            <input type="submit" value="Registrarse" class="submit-btn">
        </form>
    </div>
</div>
</body>
</html>