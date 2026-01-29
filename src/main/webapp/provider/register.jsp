<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Provider Registration</title>

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Poppins', sans-serif;
        }

        body {
            height: 100vh;
            background: linear-gradient(135deg, #1e3c72, #2a5298);
            display: flex;
            justify-content: center;
            align-items: center;
            color: white;
        }

        .container {
            background: rgba(255, 255, 255, 0.1);
            padding: 35px;
            border-radius: 15px;
            width: 90%;
            max-width: 420px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            animation: fadeIn 0.9s ease-in-out;
        }

        h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        label {
            font-size: 14px;
        }

        input {
            width: 100%;
            padding: 10px;
            margin: 6px 0 15px;
            border-radius: 6px;
            border: none;
            outline: none;
        }

        input[type="submit"] {
            background: white;
            color: #2a5298;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        input[type="submit"]:hover {
            background: #ffcc00;
            color: black;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }

        .msg {
            text-align: center;
            margin-bottom: 15px;
            font-size: 14px;
        }

        .links {
            text-align: center;
            margin-top: 15px;
        }

        .links a {
            color: #ffcc00;
            text-decoration: none;
            font-size: 14px;
            display: block;
            margin-top: 8px;
        }

        .links a:hover {
            text-decoration: underline;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
        #bg-video {
	    position: fixed;
	    top: 0;
	    left: 0;
	    width: 100%;
	    height: 100%;
	    object-fit: cover;
	    z-index: -1;
	    filter: brightness(0.5);
		}
    </style>
</head>

<body>

<video autoplay muted loop id="bg-video">
    <source src="<%=request.getContextPath()%>/assets/videos/video4.mp4" type="video/mp4">
</video>

<div class="container">
    <h2>🛠️ Provider Registration</h2>

    <!-- Message -->
    <%
        String msg = request.getParameter("msg");
        if ("success".equals(msg)) {
    %>
        <p class="msg" style="color:#00ff9c;">
            Registered successfully. Wait for admin approval.
        </p>
    <%
        } else if ("fail".equals(msg)) {
    %>
        <p class="msg" style="color:#ff6b6b;">
            Registration failed! Please try again.
        </p>
    <%
        }
    %>

    <form action="<%=request.getContextPath()%>/ProviderRegisterServlet" method="post">
    <label>Name</label>
    <input type="text" name="name" placeholder="Enter your full name" required>

    <label>Email</label>
    <input type="email" name="email" placeholder="Enter your email address" required>

    <label>Password</label>
    <input type="password" name="password" placeholder="Create a password" required>

    <input type="submit" value="Register">
</form>


    <div class="links">
        <a href="<%=request.getContextPath()%>/login.jsp">Already registered? Login</a>
        <a href="<%=request.getContextPath()%>/index.jsp">← Back to Home</a>
    </div>
</div>

</body>
</html>
