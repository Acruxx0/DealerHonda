<?php
require 'config.php';

$method = $_SERVER['REQUEST_METHOD'];

switch ($method) {
    case 'GET':
        // Ambil riwayat laporan
        $stmt = $pdo->query("SELECT * FROM reports ORDER BY created_at DESC");
        $reports = $stmt->fetchAll(PDO::FETCH_ASSOC);
        echo json_encode($reports);
        break;

    case 'POST':
        // Generate laporan baru berdasarkan filter tanggal
        $data = json_decode(file_get_contents("php://input"), true);

        $dateStart = $data['date_start'] ?? date('Y-m-01');
        $dateEnd = $data['date_end'] ?? date('Y-m-d');
        $type = $data['type'] ?? 'penjualan';

        // Ambil data transaksi berdasarkan range tanggal
        $stmt = $pdo->prepare("
            SELECT 
                t.id, t.order_date as tanggal, c.name as pelanggan, m.name as motor, 
                t.payment_type as tipe_bayar, t.total_price as total_harga, t.status
            FROM transactions t
            JOIN customers c ON t.customer_id = c.id
            JOIN motors m ON t.motor_id = m.id
            WHERE t.order_date BETWEEN ? AND ?
            ORDER BY t.order_date DESC
        ");
        $stmt->execute([$dateStart, $dateEnd]);
        $txData = $stmt->fetchAll(PDO::FETCH_ASSOC);

        $totalTx = count($txData);
        $totalRevenue = array_sum(array_column($txData, 'total_harga'));

        // Simpan riwayat laporan ke tabel reports
        $title = "Laporan " . ucfirst($type) . " (" . date('d M Y', strtotime($dateStart)) . " - " . date('d M Y', strtotime($dateEnd)) . ")";
        $stmtLog = $pdo->prepare("INSERT INTO reports (title, type, date_start, date_end, total_transactions, total_revenue) VALUES (?, ?, ?, ?, ?, ?)");
        $stmtLog->execute([$title, $type, $dateStart, $dateEnd, $totalTx, $totalRevenue]);

        echo json_encode([
            "success" => true,
            "summary" => ["total_transactions" => $totalTx, "total_revenue" => $totalRevenue],
            "transactions" => $txData
        ]);
        break;
}
