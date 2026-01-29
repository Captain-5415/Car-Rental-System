<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.carrental.dao.*, com.carrental.model.*"%>

<%
    User provider = (User) session.getAttribute("user");
    if (provider == null || !"PROVIDER".equals(provider.getRole())) {
        response.sendRedirect("../login.jsp");
        return;
    }

    CarDAO carDao = new CarDAO();
    BookingDAO bookingDao = new BookingDAO();

    int totalCars = carDao.getCarsByProvider(provider.getUserId()).size();
    int totalBookings = bookingDao.getBookingsByProvider(provider.getUserId()).size();

    int pendingBookings = 0;
    for (Booking b : bookingDao.getBookingsByProvider(provider.getUserId())) {
        if ("PENDING".equals(b.getStatus())) pendingBookings++;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Provider Dashboard</title>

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
            color: white;
            overflow: hidden;
        }

        /* 🎥 Background Video */
        #bg-video {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            object-fit: cover;
            z-index: -1;
            filter: brightness(0.45);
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

        .logout:hover {
            background: #c62828;
        }

        /* Header */
        .header {
            text-align: center;
            margin-top: 40px;
        }

        .header h2 {
            font-size: 30px;
        }

        .header p {
            font-size: 14px;
            opacity: 0.85;
        }

        /* 🔽 Bottom Cards Bar */
        .bottom-bar {
            position: fixed;
            bottom: 20px;
            left: 50%;
            transform: translateX(-50%);
            width: 95%;
        }

        .summary {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 18px;
        }

        .card {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(8px);
            padding: 22px;
            border-radius: 14px;
            text-align: center;
            transition: all 0.3s ease;
        }

        .card:hover {
            transform: translateY(-6px);
            box-shadow: 0 12px 30px rgba(0,0,0,0.4);
        }

        .card h3 {
            font-size: 16px;
            margin-bottom: 8px;
        }

        .card p {
            font-size: 22px;
            font-weight: 600;
            margin-bottom: 10px;
        }

        .actions {
            position: fixed;
            top: 120px;
            left: 50%;
            transform: translateX(-50%);
            display: flex;
            gap: 20px;
        }

        .actions a {
            background: white;
            color: #2a5298;
            padding: 12px 20px;
            border-radius: 10px;
            text-decoration: none;
            font-size: 14px;
            font-weight: 600;
            transition: 0.3s;
        }

        .actions a:hover {
            background: #ffcc00;
            color: black;
            transform: translateY(-3px);
        }
    </style>
</head>

<body>

<!-- 🎥 Video Background -->
<video autoplay muted loop id="bg-video">
    <source src="<%=request.getContextPath()%>/assets/videos/video2.mp4" type="video/mp4">
</video>

<a href="<%=request.getContextPath()%>/logout" class="logout">Logout</a>

<div class="header">
    <h2>🚗 Welcome, <%= provider.getName() %></h2>
    <p>Provider Dashboard</p>
</div>

<!-- Action Buttons -->
<div class="actions">
    <a href="add_car.jsp">➕ Add New Car</a>
    <a href="view_cars.jsp">🚘 View My Cars</a>
    <a href="view_bookings.jsp">📄 View Bookings</a>
</div>

<!-- Bottom Summary Cards -->
<div class="bottom-bar">
    <div class="summary">

        <div class="card">
            <h3>Total Cars</h3>
            <p><%= totalCars %></p>
        </div>

        <div class="card">
            <h3>Total Bookings</h3>
            <p><%= totalBookings %></p>
        </div>

        <div class="card">
            <h3>Pending Bookings</h3>
            <p><%= pendingBookings %></p>
        </div>

    </div>
</div>

</body>
</html>
