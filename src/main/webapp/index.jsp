<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Car Rental System</title>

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
            padding: 40px;
            border-radius: 15px;
            text-align: center;
            width: 90%;
            max-width: 450px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            animation: fadeIn 1s ease-in-out;
        }

        h1 {
            margin-bottom: 10px;
            font-size: 28px;
        }

        p {
            margin-bottom: 30px;
            font-size: 14px;
            opacity: 0.9;
        }

        .links a {
            display: block;
            text-decoration: none;
            background: white;
            color: #2a5298;
            padding: 12px;
            margin: 15px 0;
            border-radius: 8px;
            font-weight: 500;
            transition: all 0.3s ease;
        }

        .links a:hover {
            background: #ffcc00;
            color: black;
            transform: translateY(-3px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }

        footer {
            margin-top: 20px;
            font-size: 12px;
            opacity: 0.8;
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
    <source src="<%=request.getContextPath()%>/assets/videos/video3.mp4" type="video/mp4">
</video>


<div class="container">
    <h1>🚗 Car Rental System</h1>
    <p>Book, Manage & Rent Cars Easily</p>

    <div class="links">
        <a href="<%=request.getContextPath()%>/login.jsp">Login</a>
        <a href="<%=request.getContextPath()%>/provider/register.jsp">Service Provider Register</a>
        <a href="<%=request.getContextPath()%>/consumer/register.jsp">Customer Register</a>
    </div>

    <footer>
        © 2026 Car Rental Management System
    </footer>
</div>

<script>
    // Simple welcome message
    console.log("Welcome to Car Rental System!");
</script>

</body>
</html>
