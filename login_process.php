<?php
session_start();
require "config.php";

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    die('Geçersiz istek.');
}

$username = trim($_POST['username'] ?? '');
$password = $_POST['password'] ?? '';

if ($username === '' || $password === '') {
    die('Alanları doldurun.');
}

$stmt = $conn->prepare("SELECT id, username, password_hash FROM users WHERE username = ?");
$stmt->bind_param("s", $username);
$stmt->execute();
$result = $stmt->get_result();
if ($result && $row = $result->fetch_assoc()) {
    if (password_verify($password, $row['password_hash'])) {
        
        $_SESSION['user_id'] = $row['id'];
        $_SESSION['username'] = $row['username'];
       
        header("Location: dashboard.php");
        exit;
    } else {
        echo "Hatalı şifre.";
    }
} else {
    echo "Kullanıcı bulunamadı.";
}
$stmt->close();
$conn->close();
