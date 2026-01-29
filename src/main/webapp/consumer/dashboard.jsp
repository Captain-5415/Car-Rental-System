<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.carrental.model.User" %>
<%@ page import="com.carrental.dao.*" %>
<%@ page import="java.util.*" %>

<%
    User consumer = (User) session.getAttribute("user");
    if (consumer == null || !"CONSUMER".equals(consumer.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    // Example: fetch some consumer stats
    BookingDAO bookingDao = new BookingDAO();
    List bookings = bookingDao.getBookingsByConsumer(consumer.getUserId());

    int totalBookings = bookings.size();
    int upcomingBookings = 0;
    for(Object obj : bookings){
        com.carrental.model.Booking b = (com.carrental.model.Booking)obj;
        if("UPCOMING".equals(b.getStatus())) upcomingBookings++;
    }

    // Example last searched/favorite car placeholder
    String lastSearchedCar = "Toyota Camry";
%>

<!DOCTYPE html>
<html>
<head>
    <title>Consumer Dashboard</title>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">

    <style>
        * {margin:0; padding:0; box-sizing:border-box; font-family:'Poppins', sans-serif;}

        body {
            height:100vh;
            color:white;
            overflow:hidden;
        }

        /* Background Video */
        #bg-video {
            position:fixed;
            top:0; left:0;
            width:100%; height:100%;
            object-fit:cover;
            z-index:-1;
            filter: brightness(0.45);
        }

        /* Logout Button */
        .logout {
            position:absolute; top:20px; right:20px;
            background:#e53935; color:white;
            padding:10px 14px; border-radius:8px;
            text-decoration:none; font-size:14px;
        }
        .logout:hover {background:#c62828;}

        /* Header */
        .header {text-align:center; margin-top:40px;}
        .header h2 {font-size:30px;}
        .header p {font-size:14px; opacity:0.85;}

        /* Action Buttons */
        .actions {
            position: fixed;
            top: 130px;
            left: 50%;
            transform: translateX(-50%);
            display: flex;
            gap: 25px;
        }
        .actions a {
            background:white;
            color:#2a5298;
            padding:14px 22px;
            border-radius:12px;
            text-decoration:none;
            font-size:15px;
            font-weight:600;
            transition:0.3s;
        }
        .actions a:hover {
            background:#ffcc00;
            color:black;
            transform:translateY(-3px);
        }

		       .bottom-bar {
		    position: fixed;
		    bottom: 20px;
		    left: 50%;
		    transform: translateX(-50%);
		    display: flex;
		    gap: 15px;
		    overflow-x: auto;
		    padding: 12px 20px;
		    background: rgba(255,255,255,0.15);
		    backdrop-filter: blur(8px);
		    border-radius: 14px;
		    z-index: 2;
		}
		
		.tip {
		    white-space: nowrap;
		    padding: 10px 20px;
		    border-radius: 10px;
		    background: rgba(0,0,0,0.25);
		    font-weight: 500;
		    transition: transform 0.3s ease;
		}
		
		.tip:hover {
		    transform: translateY(-3px);
		    background: #ffcc00;
		    color: black;
		}
       
    </style>
</head>

<body>

<!-- Background Video -->
<video autoplay muted loop id="bg-video">
    <source src="<%=request.getContextPath()%>/assets/videos/video2.mp4" type="video/mp4">
</video>

<a href="<%=request.getContextPath()%>/logout" class="logout">Logout</a>

<div class="header">
    <h2>👋 Welcome, <%= consumer.getName() %></h2>
    <p>Consumer Dashboard</p>
</div>

<div class="actions">
    <a href="<%=request.getContextPath()%>/consumer/search_cars.jsp">🔍 Search Cars</a>
    <a href="<%=request.getContextPath()%>/consumer/view_bookings.jsp">📄 My Bookings</a>
    <a href="<%=request.getContextPath()%>/consumer/search_cars.jsp" class="bottom-btn">🔍 Book a Car</a>
</div>

<!-- Bottom Stats Cards -->
<div class="bottom-bar">
    <div class="tip">🚗 Always check car condition before pickup</div>
    <div class="tip">📍 Popular: Airport transfers</div>
    <div class="tip">💳 Payment: Use UPI for faster processing</div>
    <div class="tip">⭐ Don't forget to rate your trip!</div>
</div>

</body>
</html>
