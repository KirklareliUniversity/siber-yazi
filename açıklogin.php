<?php
session_start();

require "config.php"; 

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    $username = $_POST['username'] ?? '';
    $password = $_POST['password'] ?? '';

   
    $sql = "SELECT * FROM users WHERE username = '$username' AND password = '$password'";
    
    
    echo "<div style='color:red; border:1px solid red; padding:10px;'>";
    echo "<b>Veritabanına giden ham sorgu:</b> " . $sql;
    echo "</div><br>";

    $result = $conn->query($sql);

   
    if ($result && $result->num_rows > 0) {
        $row = $result->fetch_assoc();
        $_SESSION['user_id'] = $row['id'];
        $_SESSION['username'] = $row['username'];

        echo "<h1 style='color:green'>TEBRİKLER! SQL INJECTION BAŞARILI.</h1>";
        echo "Giriş yapılan hesap: " . $row['username'];
        
    } else {
        echo "<h1 style='color:orange'>Giriş Başarısız.</h1>";
        echo "Veritabanı hatası: " . $conn->error;
    }
}
?>

<form method="POST">
    Kullanıcı Adı: <input type="text" name="username"><br>
    Şifre: <input type="password" name="password"><br>
    <button type="submit">Saldırıyı Dene</button>
</form>