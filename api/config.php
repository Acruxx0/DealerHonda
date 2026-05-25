<?php
 $host = "localhost";
 $user = "root";
 $pass = ""; // Kosongkan jika di XAMPP tidak ada password
 $dbname = "kelompok1_honda";

try {
    $pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8mb4", $user, $pass);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
} catch(PDOException $e) {
    die("Koneksi database gagal: " . $e->getMessage());
}
?>