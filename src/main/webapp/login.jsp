<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>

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
            max-width: 400px;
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
            margin-bottom: 10px;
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
    <source src="<%=request.getContextPath()%>/assets/videos/video5.mp4" type="video/mp4">
</video>

<div class="container">
    <h2>🔐 Login</h2>

    <form action="<%=request.getContextPath()%>/login" method="post">
    <label>Email</label>
    <input type="email" name="email" placeholder="Enter your email" required>

    <label>Password</label>
    <input type="password" name="password" placeholder="Enter your password" required>

    <input type="submit" value="Login">
</form>


    <% if(request.getParameter("error") != null){ %>
        <p class="msg" style="color:#ff6b6b;">Invalid email or password</p>
    <% } %>

    <div class="links">
        <a href="<%=request.getContextPath()%>/index.jsp">← Back to Home</a>
    </div>
</div>

</body>
</html>
