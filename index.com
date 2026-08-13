<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chúc Ngày Mới Vui Vẻ! ❤️</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 99%, #fecfef 100%);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            text-align: center;
            padding: 20px;
        }

        .card {
            background-color: rgba(255, 255, 255, 0.95);
            padding: 40px 30px;
            border-radius: 20px;
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
            max-width: 400px;
            width: 100%;
        }

        .heart {
            font-size: 60px;
            color: #ff4d4d;
            display: inline-block;
            animation: heartbeat 1s infinite;
            margin-bottom: 20px;
        }

        @keyframes heartbeat {
            0% { transform: scale(1); }
            20% { transform: scale(1.2); }
            40% { transform: scale(1); }
            60% { transform: scale(1.2); }
            100% { transform: scale(1); }
        }

        h1 {
            color: #d63031;
            font-size: 28px;
            margin-bottom: 15px;
        }

        p {
            color: #636e72;
            font-size: 16px;
            line-height: 1.6;
            margin-bottom: 25px;
        }

        .btn {
            background-color: #ff7675;
            color: white;
            border: none;
            padding: 12px 25px;
            font-size: 16px;
            font-weight: bold;
            border-radius: 30px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(255, 118, 117, 0.4);
        }

        .btn:hover {
            background-color: #d63031;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(214, 48, 49, 0.4);
        }

        #surpriseMessage {
            display: none;
            margin-top: 25px;
            padding: 15px;
            background-color: #fff0f0;
            border-left: 5px solid #ff7675;
            border-radius: 5px;
            color: #d63031;
            font-weight: bold;
            font-style: italic;
            animation: fadeIn 0.8s ease-in;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
</head>
<body>

    <div class="card">
        <div class="heart">❤️</div>
        <h1>Chào ngày mới, Tình yêu!</h1>
        <p>Chúc người yêu của anh một ngày thật nhiều niềm vui, làm việc hiệu quả và lúc nào cũng nở nụ cười trên môi nhé. Đừng quên ăn uống đầy đủ đó!</p>
        
        <button class="btn" onclick="revealMessage()">Nhấn vào đây để xem bí mật</button>
        
        <div id="surpriseMessage">
            Yêu em nhiều lắm! Chiều nay mình đi ăn món em thích nhé! 🥰
        </div>
    </div>

    <script>
        function revealMessage() {
            var message = document.getElementById("surpriseMessage");
            var button = document.querySelector(".btn");
            
            message.style.display = "block";
            button.style.display = "none"; // Ẩn nút sau khi đã nhấn
        }
    </script>

</body>
</html>