<?php
require 'config.php';
 $stmt = $pdo->query("SELECT * FROM motors");
 $motors = $stmt->fetchAll(PDO::FETCH_ASSOC);
echo json_encode($motors);
?>