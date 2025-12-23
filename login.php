<form action="login_process.php" method="POST">
    <label>Kullanıcı Adı:</label>
    <input type="text" name="username"><br>

    <label>Şifre:</label>
    <input type="password" name="password"><br>

    <button type="submit">Giriş Yap</button>
</form>
<html>
<head>
<style>
  body {
    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
    margin: 0;
    background: #f2f2f2;
  }

  form {
    display: flex;
    flex-direction: column;
    padding: 20px;
    background: white;
    border-radius: 10px;
    box-shadow: 0 0 10px rgba(0,0,0,0.15);
    width: 300px;
  }

  input, button {
    margin-top: 10px;
    padding: 10px;
    font-size: 16px;
  }
</style>
</head>
<body>

<form action="register_process.php" method="POST">
  <h2>Kayıt Ol</h2>
  <input type="text" name="username" placeholder="Kullanıcı Adı" required>
  <input type="email" name="email" placeholder="E-mail" required>
  <input type="password" name="password" placeholder="Şifre" required>
  <button type="submit">Kaydet</button>
</form>

</body>
</html>
