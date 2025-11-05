<?php
session_start();
require 'includes/db.php';

$message = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $email = $_POST['email'];
    $password = $_POST['password'];

    $stmt = $conn->prepare('SELECT id, password FROM users WHERE email = ?');
    $stmt->bind_param('s', $email);
    $stmt->execute();
    $stmt->store_result();
    if ($stmt->num_rows === 1) {
        $stmt->bind_result($id, $hash);
        $stmt->fetch();
        if (password_verify($password, $hash)) {
            $_SESSION['user_id'] = $id;
            header('Location: dashboard.php');
            exit;
        }
    }
    $message = 'Credenciales incorrectas.';
}
?>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - Prototipo de Anuncios</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="./assets/inicio.css">
</head>
<body class="login-body">

    <div class="login-container">
        <div class="login-card">
            <div class="login-header">
                <h2>Iniciar Sesión</h2>
                <p>Accede a tu cuenta para ver los anuncios</p>
            </div>
            
            <?php if ($message): ?>
            <div class="error-message">
                <span class="error-icon">!</span>
                <span><?= $message ?></span>
            </div>
            <?php endif; ?>
            
            <form method="post" class="login-form">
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
                    <a href="register.php" class="register-link">¿No tienes cuenta? Regístrate</a>
                </div>
                <input type="submit" value="Entrar" class="submit-btn">
            </form>
        </div>
    </div>
    
</body>
</html>