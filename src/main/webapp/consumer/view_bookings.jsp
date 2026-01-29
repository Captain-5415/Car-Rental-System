<%@ page import="java.util.*, com.carrental.model.*, com.carrental.dao.*" %>
<%
    // Get logged-in consumer
    User consumer = (User) session.getAttribute("user");
    if (consumer == null || !"CONSUMER".equals(consumer.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }

    BookingDAO bookingDao = new BookingDAO();
    CarDAO carDao = new CarDAO();
    List<Booking> bookings = bookingDao.getBookingsByConsumer(consumer.getUserId());
%>

<!DOCTYPE html>
<html>
<head>
    <title>My Bookings</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Poppins', sans-serif; }
        body {
            min-height: 100vh;
            background: url('https://t3.ftcdn.net/jpg/02/59/45/68/360_F_259456862_TiWJAwIu8OHRVVD1SVTJOpTUsYbmuzrE.jpg') no-repeat center center fixed;
            background-size: cover;
            color: white;
            padding: 30px;
        }

        h2 { text-align: center; margin-bottom: 20px; font-size: 32px; }

        /* Logout button top-right */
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
            transition: 0.3s;
        }
        .logout:hover { background: #c62828; }

        /* Centered buttons */
        .buttons {
            text-align: center;
            margin-bottom: 25px;
        }
        .buttons a {
            display: inline-block;
            background: rgba(255,255,255,0.15);
            color: white;
            padding: 10px 18px;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 600;
            margin: 0 10px;
            transition: 0.3s;
        }
        .buttons a:hover {
            background: #ffcc00;
            color: black;
            transform: translateY(-2px);
        }

        /* Glass card for table */
        .card {
            max-width: 1000px;
            margin: auto;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(10px);
            padding: 25px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            color: white;
            margin-top: 10px;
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

        td a {
            color: #ffcc00;
            text-decoration: none;
        }
        td a:hover { text-decoration: underline; }

        .empty { text-align: center; padding: 20px; font-size: 16px; opacity: 0.9; }
    </style>
</head>
<body>

<!-- Logout button -->
<a href="<%=request.getContextPath()%>/logout" class="logout">Logout</a>

<br></br><br></br>
<h2>My Bookings</h2>

<div class="buttons">
    <a href="<%=request.getContextPath()%>/consumer/dashboard.jsp">Back to Dashboard</a>
    <a href="<%=request.getContextPath()%>/consumer/search_cars.jsp">Search Cars</a>
</div>

<div class="card">
<%
    if (bookings.isEmpty()) {
%>
    <p class="empty">You have no bookings yet.</p>
<%
    } else {
%>
    <table>
        <tr>
            <th>Booking ID</th>
            <th>Car</th>
            <th>Start Date</th>
            <th>End Date</th>
            <th>Total Price</th>
            <th>Status</th>
            <th>Action</th>
        </tr>
<%
        for (Booking b : bookings) {
            Car car = carDao.getCarById(b.getCarId());
%>
        <tr>
            <td><%=b.getBookingId()%></td>
            <td><%=car.getBrand()%> - <%=car.getModel()%></td>
            <td><%=b.getStartDate()%></td>
            <td><%=b.getEndDate()%></td>
            <td>Rs. <%=b.getTotalPrice()%></td>
            <td><%=b.getStatus()%></td>
            <td>
                <% if ("APPROVED".equals(b.getStatus())) { %>
                    <a href="<%=request.getContextPath()%>/consumer/ReturnCarServlet?bookingId=<%=b.getBookingId()%>&carId=<%=b.getCarId()%>"
                       onclick="return confirm('Are you sure you want to return this car?');">
                       Return Car
                    </a>
                <% } else { %>
                    -
                <% } %>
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
