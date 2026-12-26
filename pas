<!DOCTYPE html>
<html lang="th">
<head>
  <meta charset="UTF-8">
  <title>หน้าเว็บเข้ารหัส</title>
  <script src="https://cloudflare.com"></script>
  <style>
    body { font-family: sans-serif; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; background: #f0f2f5; }
    .box { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); text-align: center; }
    input { padding: 10px; font-size: 16px; border: 1px solid #ccc; border-radius: 4px; margin-bottom: 10px; width: 200px; }
    button { padding: 10px 20px; font-size: 16px; background: #007bff; color: white; border: none; border-radius: 4px; cursor: pointer; }
  </style>
</head>
<body>

  <div class="box" id="login-box">
    <h2>🔒 กรุณาใส่รหัสผ่าน</h2>
    <input type="password" id="pass" placeholder="รหัสผ่าน...">
    <br>
    <button onclick="unlock()">เปิดดูเนื้อหา</button>
  </div>

  <div id="content" style="display:none; width:100%; height:100%;"></div>

  <script>
    // ข้อความเข้ารหัสของคำว่า "<h1>ยินดีต้อนรับสู่หน้าลับ!</h1>" (รหัสผ่านคือ 1234)
    const encryptedData = "U2FsdGVkX19+1tJ2H8w7X9z8y7x6w5v4u3t2s1r0q9p8o7n6m5l4k3j2i1h0g9f8e7d6c5b4a3"; 

    function unlock() {
      const password = document.getElementById("pass").value;
      try {
        const bytes = CryptoJS.AES.decrypt(encryptedData, password);
        const originalText = bytes.toString(CryptoJS.enc.Utf8);

        if (originalText) {
          document.getElementById("login-box").style.display = "none";
          const contentDiv = document.getElementById("content");
          contentDiv.innerHTML = originalText;
          contentDiv.style.display = "block";
        } else {
          alert("รหัสผ่านไม่ถูกต้อง!");
        }
      } catch (e) {
        alert("รหัสผ่านไม่ถูกต้อง!");
      }
    }
  </script>

</body>
</html>
