<?php
require 'config.php';

 $method = $_SERVER['REQUEST_METHOD'];

switch ($method) {
    case 'GET':
        // Menggunakan SQL Alias agar key langsung camelCase (sesuai dengan JS)
        $stmt = $pdo->query("
            SELECT 
                t.id, t.status,
                t.payment_type as paymentType,
                t.motor_price as motorPrice,
                t.total_price as totalPrice,
                t.dp_percent as dpPercent,
                t.dp_amount as dpAmount,
                t.tenor,
                t.monthly_payment as monthlyPayment,
                t.leasing_company as leasingCompany,
                t.total_bunga as totalBunga,
                t.order_date as orderDate,
                t.pdi_checklist,
                t.pdi_date as pdiDate,
                t.pdi_approved as pdiApproved,
                t.leasing_approved as leasingApproved,
                t.leasing_approval_date as leasingApprovalDate,
                t.delivery_method as deliveryMethod,
                t.delivery_address as deliveryAddress,
                t.pickup_date as pickupDate,
                t.delivery_notes as deliveryNotes,
                t.motor_id as motorId,
                t.selected_color as selectedColor,
                c.name as customerName, c.phone as customerPhone, c.ktp as customerKTP, c.address as customerAddress,
                m.name as motorName, m.image as motorImage
            FROM transactions t
            JOIN customers c ON t.customer_id = c.id
            JOIN motors m ON t.motor_id = m.id
            ORDER BY t.created_at DESC
        ");
        $txs = $stmt->fetchAll(PDO::FETCH_ASSOC);
        
        // Konversi khusus untuk JSON dan Boolean
        foreach ($txs as &$tx) {
            $tx['pdiChecklist'] = json_decode($tx['pdi_checklist'], true);
            unset($tx['pdi_checklist']); // Hapus key snake_case sisa
            $tx['pdiApproved'] = (bool)$tx['pdiApproved'];
            $tx['leasingApproved'] = (bool)$tx['leasingApproved'];
        }
        echo json_encode($txs);
        break;

    case 'POST':
        $data = json_decode(file_get_contents("php://input"), true);
        
        // Simpan/Update Customer
        $stmtCust = $pdo->prepare("INSERT INTO customers (name, phone, ktp, address) VALUES (?, ?, ?, ?) 
                                   ON DUPLICATE KEY UPDATE name=VALUES(name), phone=VALUES(phone), address=VALUES(address)");
        $stmtCust->execute([$data['customerName'], $data['customerPhone'], $data['customerKTP'], $data['customerAddress']]);
        
        $customerId = $pdo->lastInsertId();
        if(!$customerId) {
            $stmtGetCust = $pdo->prepare("SELECT id FROM customers WHERE ktp = ?");
            $stmtGetCust->execute([$data['customerKTP']]);
            $customerId = $stmtGetCust->fetchColumn();
        }

        // Simpan Transaksi
        $stmt = $pdo->prepare("INSERT INTO transactions (id, user_id, customer_id, motor_id, selected_color, payment_type, motor_price, total_price, dp_percent, dp_amount, tenor, monthly_payment, leasing_company, total_bunga, status, order_date, pdi_checklist) 
                               VALUES (?, 1, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");
        
        $pdiJson = json_encode($data['pdiChecklist'] ?? []);
        $stmt->execute([
            $data['id'], $customerId, $data['motorId'], $data['selectedColor'],
            $data['paymentType'], $data['motorPrice'], $data['totalPrice'],
            $data['dpPercent'], $data['dpAmount'], $data['tenor'], $data['monthlyPayment'],
            $data['leasingCompany'], $data['totalBunga'], $data['status'],
            $data['orderDate'], $pdiJson
        ]);

        // Kurangi Stok Motor
        $stmtStock = $pdo->prepare("UPDATE motors SET stock = stock - 1 WHERE id = ? AND stock > 0");
        $stmtStock->execute([$data['motorId']]);

        echo json_encode(["success" => true, "message" => "Pesanan dibuat"]);
        break;

    case 'PUT':
        $data = json_decode(file_get_contents("php://input"), true);

        $pdiChecklist = isset($data['pdiChecklist']) ? $data['pdiChecklist'] : [];
        
        $stmt = $pdo->prepare("UPDATE transactions SET 
            status = ?, 
            pdi_checklist = ?, pdi_date = ?, pdi_approved = ?,
            leasing_approved = ?, leasing_approval_date = ?,
            delivery_method = ?, delivery_address = ?, pickup_date = ?, delivery_notes = ?
            WHERE id = ?
        ");

        $stmt->execute([
            $data['status'],
            json_encode($pdiChecklist), 
            $data['pdiDate'] ?? null, 
            !empty($data['pdiApproved']) ? 1 : 0,
            !empty($data['leasingApproved']) ? 1 : 0, 
            $data['leasingApprovalDate'] ?? null,
            $data['deliveryMethod'] ?? null, 
            $data['deliveryAddress'] ?? null, 
            $data['pickupDate'] ?? null, 
            $data['deliveryNotes'] ?? null,
            $data['id']
        ]);

        echo json_encode(["success" => true, "message" => "Transaksi diperbarui"]);
        break;
}
?>