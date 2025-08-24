<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Sign Up - EventReg</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <style>
        body {
            background: #f5f8fc;
            font-family: 'Segoe UI', sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .signup-box {
            background: white;
            padding: 40px;
            border-radius: 12px;
            box-shadow: 0 0 15px rgba(0,0,0,0.1);
            width: 100%;
            max-width: 450px;
        }
        .signup-box h2 {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
        }
        .signup-box input {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-family: inherit;
        }
        .signup-box button {
            width: 100%;
            padding: 12px;
            background-color: #28a745;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
        }
        .signup-box button:hover {
            background-color: #218838;
        }
        .signup-box .extra {
            text-align: center;
            margin-top: 15px;
        }
        .signup-box .extra a {
            color: #28a745;
            text-decoration: none;
        }
    </style>
    <script>
        function validateSignupForm() {
            const form = document.forms["signupForm"];
            const name = form["name"].value.trim();
            const email = form["email"].value.trim();
            const password = form["password"].value;
            const confirm = form["confirm"].value;

            if (!name || !email || !password || !confirm) {
                alert("All fields are required.");
                return false;
            }

            if (password !== confirm) {
                alert("Passwords do not match.");
                return false;
            }

            return true;
        }
    </script>
</head>
<body>
    <div class="signup-box">
        <h2>Create Account</h2>
        <form action="signup" method="post">
            <input type="text" name="name" placeholder="Full Name">
            <input type="email" name="email" placeholder="Email Address" >
            <input type="password" name="password" placeholder="Password" >
            <button type="submit">Sign Up</button>
        </form>
   
        <div class="extra">
            Already have an account? <a href="login.jsp">Login</a>
        </div>
    </div>
</body>
</html>
