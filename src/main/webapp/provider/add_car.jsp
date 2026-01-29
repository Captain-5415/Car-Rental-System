<%@ page import="com.carrental.model.User" %>
<%
    User provider = (User) session.getAttribute("user");
    if (provider == null || !"PROVIDER".equals(provider.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Add Car</title>

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">

    <style>
        * { margin:0; padding:0; box-sizing:border-box; font-family:'Poppins', sans-serif; }

        html, body {
            height: 100%;
            width: 100%;
            overflow: hidden;
        }

        body {
            background: url('https://static.wixstatic.com/media/9cab28_8c916201140644308c43558d9ac24ee4~mv2.jpeg/v1/fill/w_980,h_980,al_c,q_85,usm_0.66_1.00_0.01,enc_avif,quality_auto/9cab28_8c916201140644308c43558d9ac24ee4~mv2.jpeg') no-repeat center center fixed;
            background-size: cover;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            color: white;
        }

        /* Logout Button */
        .logout {
            position: absolute;
            top: 20px;
            right: 20px;
            background: #e53935;
            color: white;
            padding: 10px 14px;
            border-radius: 8px;
            text-decoration: none;
            font-size: 14px;
        }
        .logout:hover { background: #c62828; }

        /* Header */
        .header {
            text-align: center;
            margin-bottom: 20px;
        }
        .header h2 { font-size: 28px; }
        .header p { font-size: 14px; opacity: 0.85; }

        /* Back Button (Centered) */
        .back-btn {
            background: #ffcc00;
            color: black;
            padding: 10px 16px;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 600;
            margin-bottom: 25px;
            display: inline-block;
        }
        .back-btn:hover { background: white; }

        /* Form Card */
        .card {
            width: 350px;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(10px);
            padding: 25px 30px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .card h2 {
            text-align: center;
            margin-bottom: 20px;
            font-size: 22px;
        }

        form label {
            display: block;
            margin-bottom: 6px;
            font-weight: 500;
            font-size: 14px;
        }

        form input[type="text"],
        form input[type="number"] {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border-radius: 10px;
            border: none;
            outline: none;
        }

        form input[type="text"]::placeholder,
        form input[type="number"]::placeholder {
            color: rgba(0,0,0,0.6);
        }

        form input[type="submit"] {
            width: 100%;
            padding: 12px 0;
            border-radius: 12px;
            border: none;
            background: #2a5298;
            color: white;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        form input[type="submit"]:hover {
            background: #ffcc00;
            color: black;
        }
    </style>
</head>

<body>

<a href="<%=request.getContextPath()%>/logout" class="logout">Logout</a>

<div class="header">
    <h2>Add a New Car</h2>
    <p>Provider Panel</p>
</div>

<!-- Back to Dashboard (Centered) -->
<a href="<%=request.getContextPath()%>/provider/dashboard.jsp" class="back-btn">Back to Dashboard</a>

<div class="card">
    <form action="<%=request.getContextPath()%>/AddCarServlet" method="post">
        <label>Brand:</label>
        <input type="text" name="brand" placeholder="Enter car brand e.g., Toyota" required>

        <label>Model:</label>
        <input type="text" name="model" placeholder="Enter car model e.g., Camry" required>

        <label>Price Per Day:</label>
        <input type="number" name="price" placeholder="Enter price per day in .Rs" required>

        <input type="submit" value="Add Car">
    </form>
</div>

</body>
</html>
