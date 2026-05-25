<?php
require 'config.php';

 $method = $_SERVER['REQUEST_METHOD'];

switch ($method) {
    case 'GET':
        $stmt = $pdo->query("SELECT * FROM motors ORDER BY created_at DESC");
        $motors = $stmt->fetchAll(PDO::FETCH_ASSOC);
        // Decode JSON warna menjadi array PHP lalu kembali ke JSON untuk frontend
        foreach ($motors as &$m) {
            $m['colors'] = json_decode($m['colors'], true);
        }
        echo json_encode($motors);
        break;

    case 'POST':
        $data = json_decode(file_get_contents("php://input"), true);
        $stmt = $pdo->prepare("INSERT INTO motors (id, name, type, cc, year, price, stock, colors, description, image) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
        $colorsJson = json_encode($data['colors']);
        $stmt->execute([$data['id'], $data['name'], $data['type'], $data['cc'], $data['year'], $data['price'], $data['stock'], $colorsJson, $data['description'], $data['image']]);
        echo json_encode(["success" => true, "message" => "Motor ditambahkan"]);
        break;

    case 'PUT':
        $data = json_decode(file_get_contents("php://input"), true);
        $stmt = $pdo->prepare("UPDATE motors SET name=?, type=?, cc=?, year=?, price=?, stock=?, colors=?, description=?, image=? WHERE id=?");
        $colorsJson = json_encode($data['colors']);
        $stmt->execute([$data['name'], $data['type'], $data['cc'], $data['year'], $data['price'], $data['stock'], $colorsJson, $data['description'], $data['image'], $data['id']]);
        echo json_encode(["success" => true, "message" => "Motor diperbarui"]);
        break;

    case 'DELETE':
        $data = json_decode(file_get_contents("php://input"), true);
        $stmt = $pdo->prepare("DELETE FROM motors WHERE id=?");
        $stmt->execute([$data['id']]);
        echo json_encode(["success" => true, "message" => "Motor dihapus"]);
        break;
}
?>