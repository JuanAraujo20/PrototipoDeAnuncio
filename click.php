<?php
session_start();
require 'includes/db.php';

if (isset($_GET['id']) && isset($_SESSION['user_id'])) {
    $ad_id = $_GET['id'];
    $user_id = $_SESSION['user_id'];
    $stmt = $conn->prepare('INSERT INTO clicks (user_id, ad_id, click_time) VALUES (?, ?, NOW())');
    $stmt->bind_param('ii', $user_id, $ad_id);
    $stmt->execute();

    // Redirigir al anuncio real
    $stmt = $conn->prepare('SELECT url_destino FROM ads WHERE id = ?');
    $stmt->bind_param('i', $ad_id);
    $stmt->execute();
    $stmt->bind_result($url);
    $stmt->fetch();
    header('Location: ' . $url);
    exit;
}
header('Location: dashboard.php');
exit;
?>