<?php
// Conexión a la base de datos MySQL
$servername = 'localhost';
$username = 'root';
$password = '';
$dbname = 'prototipo_anuncios';

$conn = new mysqli($servername, $username, $password, $dbname);
if ($conn->connect_error) {
    die('Conexión fallida: ' . $conn->connect_error);
}
?>