<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Registration Successful</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <style>
        body {
            font-family: 'Segoe UI', sans-serif;
            background: #f0f9ff;
            text-align: center;
            padding: 50px;
        }
        .success-container {
            background: #ffffff;
            padding: 30px;
            border-radius: 12px;
            display: inline-block;
            box-shadow: 0px 4px 20px rgba(0,0,0,0.1);
            animation: fadeIn 0.8s ease-in-out;
        }
        .checkmark {
            font-size: 50px;
            color: #28a745;
            animation: bounce 0.8s ease-in-out;
        }
        @keyframes fadeIn {
            from {opacity: 0; transform: translateY(20px);}
            to {opacity: 1; transform: translateY(0);}
        }
        @keyframes bounce {
            0% { transform: scale(0.5); }
            50% { transform: scale(1.2); }
            100% { transform: scale(1); }
        }
        .btn {
            display: inline-block;
            margin-top: 20px;
            padding: 12px 25px;
            font-size: 16px;
            background: #007bff;
            color: white;
            text-decoration: none;
            border-radius: 6px;
            transition: background 0.3s ease;
        }
        .btn:hover {
            background: #0056b3;
        }
    </style>
</head>
<body>
    <div class="success-container">
        <div class="checkmark">✔</div>
        <h2>Registration Successful!</h2>
        <p>Thank you for registering for the event.</p>
        
        <!-- Button that calls /registerPage instead of directly register.jsp -->
        <a href="${pageContext.request.contextPath}/registerPage" class="btn">Register Another Event</a>
    </div>
</body>
</html>