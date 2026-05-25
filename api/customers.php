<?php
require 'config.php';

 $method = $_SERVER['REQUEST_METHOD'];

switch ($method) {
    case 'GET':
        // Ambil semua data pelanggan
        $stmt = $pdo->query("SELECT * FROM customers ORDER BY created_at DESC");
        $customers = $stmt->fetchAll(PDO::FETCH_ASSOC);
        echo json_encode($customers);
        break;

    case 'POST':
        // Tambah pelanggan baru
        $data = json_decode(file_get_contents("php://input"), true);
        
        $name = $data['name'] ?? '';
        $phone = $data['phone'] ?? '';
        $ktp = $data['ktp'] ?? '';
        $address = $data['address'] ?? '';

        if (!$name || !$phone || !$ktp || !$address) {
            http_response_code(400);
            echo json_encode(["success" => false, "message" => "Semua field wajib diisi"]);
            break;
        }

        try {
            $stmt = $pdo->prepare("INSERT INTO customers (name, phone, ktp, address) VALUES (?, ?, ?, ?)");
            $stmt->execute([$name, $phone, $ktp, $address]);
            echo json_encode(["success" => true, "message" => "Pelanggan berhasil ditambahkan", "id" => $pdo->lastInsertId()]);
        } catch(PDOException $e) {
            if ($e->getCode() == 23000) { // Error kode Duplicate Entry (KTP sudah ada)
                http_response_code(409);
                echo json_encode(["success" => false, "message" => "No. KTP sudah terdaftar di database"]);
            } else {
                http_response_code(500);
                echo json_encode(["success" => false, "message" => "Terjadi kesalahan server"]);
            }
        }
        break;

    case 'PUT':
        // Edit data pelanggan
        $data = json_decode(file_get_contents("php://input"), true);
        
        $id = $data['id'] ?? '';
        $name = $data['name'] ?? '';
        $phone = $data['phone'] ?? '';
        $ktp = $data['ktp'] ?? '';
        $address = $data['address'] ?? '';

        if (!$id || !$name || !$phone || !$ktp || !$address) {
            http_response_code(400);
            echo json_encode(["success" => false, "message" => "Data tidak lengkap"]);
            break;
        }

        try {
            $stmt = $pdo->prepare("UPDATE customers SET name = ?, phone = ?, ktp = ?, address = ? WHERE id = ?");
            $stmt->execute([$name, $phone, $ktp, $address, $id]);
            echo json_encode(["success" => true, "message" => "Data pelanggan diperbarui"]);
        } catch(PDOException $e) {
             if ($e->getCode() == 23000) {
                http_response_code(409);
                echo json_encode(["success" => false, "message" => "No. KTP sudah digunakan pelanggan lain"]);
            } else {
                http_response_code(500);
                echo json_encode(["success" => false, "message" => "Terjadi kesalahan server"]);
            }
        }
        break;

    case 'DELETE':
        // Hapus pelanggan
        $data = json_decode(file_get_contents("php://input"), true);
        $id = $data['id'] ?? '';

        if (!$id) {
            http_response_code(400);
            echo json_encode(["success" => false, "message" => "ID Pelanggan tidak ditemukan"]);
            break;
        }

        try {
            $stmt = $pdo->prepare("DELETE FROM customers WHERE id = ?");
            $stmt->execute([$id]);
            
            if ($stmt->rowCount() > 0) {
                echo json_encode(["success" => true, "message" => "Pelanggan berhasil dihapus"]);
            } else {
                http_response_code(404);
                echo json_encode(["success" => false, "message" => "Pelanggan tidak ditemukan"]);
            }
        } catch(PDOException $e) {
            // Jika pelanggan memiliki riwayat transaksi, database akan menolak penghapusan (Foreign Key Constraint)
            http_response_code(409);
            echo json_encode(["success" => false, "message" => "Gagal menghapus: Pelanggan ini memiliki riwayat transaksi"]);
        }
        break;

    default:
        http_response_code(405);
        echo json_encode(["success" => false, "message" => "Method tidak diizinkan"]);
        break;
}
?>