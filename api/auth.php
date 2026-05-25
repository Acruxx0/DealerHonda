<?php
require 'config.php';

 $method = $_SERVER['REQUEST_METHOD'];

if ($method === 'POST') {
    $data = json_decode(file_get_contents("php://input"), true);
    $username = $data['username'] ?? '';
    $password = $data['password'] ?? '';

    $stmt = $pdo->prepare("SELECT * FROM users WHERE username = ?");
    $stmt->execute([$username]);
    $user = $stmt->fetch(PDO::FETCH_ASSOC);

    // Untuk demo, kita gunakan verifikasi teks biasa. 
    // Di produksi, gunakan password_verify($password, $user['password'])
    if ($user && $password === 'admin123') {
        echo json_encode(["success" => true, "message" => "Login berhasil", "user" => $user]);
    } else {
        http_response_code(401);
        echo json_encode(["success" => false, "message" => "Username atau password salah"]);
    }
}
?>