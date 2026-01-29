<%@ page import="com.carrental.model.Car"%>
<%
    Car car = (Car) request.getAttribute("car");
%>

<!DOCTYPE html>
<html>
<head>
    <title>Book Car</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }

        body {
            min-height: 100vh;
            background: url('https://m.gettywallpapers.com/wp-content/uploads/2022/01/Cars-4k-Wallpaper.jpg') no-repeat center center fixed;
            background-size: cover;
            color: white;
            display: flex;
            justify-content: center;
            align-items: center;
        }

        /* Glass card */
        .card {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            padding: 30px 40px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.4);
            width: 100%;
            max-width: 450px;
            text-align: center;
        }

        h2 {
            margin-bottom: 20px;
            font-size: 26px;
        }

        /* Form styles */
        form {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        input[type="date"], input[type="submit"] {
            padding: 10px 12px;
            border-radius: 8px;
            border: none;
            font-size: 14px;
        }

        input[type="date"] {
            width: 100%;
        }

        input[type="submit"] {
            background: #ffcc00;
            color: black;
            font-weight: 600;
            cursor: pointer;
            transition: 0.3s;
        }

        input[type="submit"]:hover {
            background: white;
        }

        /* Back & logout buttons */
        .buttons {
            margin-top: 15px;
            display: flex;
            justify-content: space-between;
        }

        .buttons a {
            text-decoration: none;
            padding: 8px 14px;
            border-radius: 8px;
            background: rgba(255,255,255,0.2);
            color: white;
            font-weight: 600;
            transition: 0.3s;
        }

        .buttons a:hover {
            background: #ffcc00;
            color: black;
        }

        /* Logout fixed top-right */
        .logout {
            position: absolute;
            top: 20px;
            right: 20px;
            background: #e53935;
            color: white;
            padding: 10px 16px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: 600;
        }

        .logout:hover {
            background: #c62828;
        }
    </style>
</head>
<body>

<a href="<%=request.getContextPath()%>/logout" class="logout">Logout</a>

<div class="card">
    <h2>Book Car: <%=car.getBrand()%> - <%=car.getModel()%></h2>

    <form action="<%=request.getContextPath()%>/ConfirmBookingServlet" method="post">
        <input type="hidden" name="carId" value="<%=car.getCarId()%>">
        <input type="date" name="startDate" placeholder="Start Date" required>
        <input type="date" name="endDate" placeholder="End Date" required>
        <input type="submit" value="Book Now">
    </form>

    <div class="buttons" >
        <a href="<%=request.getContextPath()%>/consumer/search_cars.jsp" >Back</a>
    </div>
</div>

</body>
</html>
