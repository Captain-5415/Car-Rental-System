<%@ page import="java.util.*, com.carrental.dao.*, com.carrental.model.*" %>
<%
    User consumer = (User) session.getAttribute("user");
    if (consumer == null || !"CONSUMER".equals(consumer.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Search Cars</title>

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
            background: url('https://images.stockcake.com/public/2/0/5/205a888d-6600-44e4-bd87-9532db124399_large/luxury-cars-lineup-stockcake.jpg') no-repeat center center fixed;
            background-size: cover;
            color: white;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
        }

        /* Logout */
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
        .header { text-align: center; margin-bottom: 20px; }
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

        /* Card Wrapper */
        .card {
            width: 95%;
            max-width: 1000px;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(10px);
            padding: 25px 30px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
            overflow-y: auto;
            max-height: 70vh;
        }

        /* Table */
        table {
            width: 100%;
            border-collapse: collapse;
            color: white;
        }
        th, td {
            padding: 12px;
            text-align: left;
        }
        th {
            background: rgba(255,255,255,0.25);
            font-weight: 600;
        }
        tr {
            border-bottom: 1px solid rgba(255,255,255,0.2);
        }
        tr:hover { background: rgba(255,255,255,0.1); }

        /* Book Now Button */
        a.book-btn {
            text-decoration: none;
            padding: 6px 12px;
            border-radius: 6px;
            font-weight: 500;
            background: #ff9800;
            color: white;
            transition: 0.3s;
        }
        a.book-btn:hover { background: #e68900; }
        
        .status-msg {
            text-align: center;
            margin: 10px 0;
            font-weight: 600;
        }
        .status-msg.error { color: #f44336; }
    </style>
</head>

<body>

<a href="<%=request.getContextPath()%>/logout" class="logout">Logout</a>

<div class="header">
    <h2>Available Cars</h2>
    <p>Consumer Panel</p>
</div>


<!-- Back to Dashboard + My Bookings Buttons -->
<div style="text-align: center; margin-bottom: 25px;">
    <a href="<%=request.getContextPath()%>/consumer/dashboard.jsp" class="back-btn">Back to Dashboard</a>
    <a href="<%=request.getContextPath()%>/consumer/view_bookings.jsp" class="back-btn" style="margin-left: 15px;">My Bookings</a>
</div>

<div class="card">

<%
    CarDAO carDao = new CarDAO();
    List<Car> cars = carDao.getAvailableCars();

    if (cars.isEmpty()) {
%>
<p class="status-msg">No cars available right now.</p>
<%
    } else {
%>

<table>
    <tr>
        <th>Car ID</th>
        <th>Brand</th>
        <th>Model</th>
        <th>Price/Day</th>
        <th>Action</th>
    </tr>
<%
        for (Car car : cars) {
%>
    <tr>
        <td><%=car.getCarId()%></td>
        <td><%=car.getBrand()%></td>
        <td><%=car.getModel()%></td>
        <td>Rs. <%=car.getPricePerDay()%></td>
        <td>
            <a href="<%=request.getContextPath()%>/BookCarServlet?id=<%=car.getCarId()%>" class="book-btn">Book Now</a>
        </td>
    </tr>
<%
        }
%>
</table>

<%
    }
%>

</div>

</body>
</html>
