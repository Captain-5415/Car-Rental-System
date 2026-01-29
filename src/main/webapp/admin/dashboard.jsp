<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.*,com.carrental.dao.*,com.carrental.model.*" %>

<%
    User admin = (User) session.getAttribute("user");
    if (admin == null || !"ADMIN".equals(admin.getRole())) {
        response.sendRedirect("../login.jsp");
        return;
    }

    UserDAO userDao = new UserDAO();
    CarDAO carDao = new CarDAO();
    BookingDAO bookingDao = new BookingDAO();
%>

<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>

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

        /* 🎥 Video Background */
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
            font-size: 32px;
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
            grid-template-columns: repeat(5, 1fr);
            gap: 15px;
        }

        .card {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(8px);
            padding: 20px;
            border-radius: 14px;
            text-align: center;
            transition: all 0.3s ease;
        }

        .card:hover {
            transform: translateY(-6px);
            box-shadow: 0 12px 30px rgba(0,0,0,0.4);
        }

        .card h3 {
            font-size: 15px;
            margin-bottom: 8px;
        }

        .card p {
            font-size: 14px;
            margin-bottom: 10px;
        }

        .card a {
            color: #ffcc00;
            font-size: 13px;
            text-decoration: none;
        }

        .card a:hover {
            text-decoration: underline;
        }

        /* Responsive */
        @media (max-width: 1100px) {
            .summary {
                grid-template-columns: repeat(2, 1fr);
            }
        }
    </style>
</head>

<body>

<!-- 🎥 Video Background -->
<video autoplay muted loop id="bg-video">
    <source src="<%=request.getContextPath()%>/assets/videos/video2.mp4" type="video/mp4">
</video>

<a href="<%= request.getContextPath() %>/logout" class="logout">Logout</a>

<div class="header">
    <h2>🛡️ Admin Dashboard</h2>
    <p>System Overview & Management</p>
</div>

<!-- 🔽 Bottom Fixed Cards -->
<div class="bottom-bar">
    <div class="summary">

        <div class="card">
            <h3>👤 Providers</h3>
            <p><b><%= userDao.countProviders() %></b></p>
            <a href="providers.jsp">View Providers</a>
        </div>

        <div class="card">
            <h3>👥 Consumers</h3>
            <p><b><%= userDao.countConsumers() %></b></p>
            <a href="consumers.jsp">View Consumers</a>
        </div>

        <div class="card">
            <h3>🚗 Cars</h3>
            <p><b><%= carDao.countCars() %></b></p>
            <a href="cars.jsp">View Cars</a>
        </div>

        <div class="card">
            <h3>📄 Bookings</h3>
            <p><b><%= bookingDao.countBookings() %></b></p>
            <a href="bookings.jsp">View Bookings</a>
        </div>

        <div class="card">
            <h3>⏳ Pending</h3>
            <p><b><%= userDao.countPendingProviders() %></b></p>
            <a href="pending_providers.jsp">Approve</a>
        </div>

    </div>
</div>

</body>
</html>
