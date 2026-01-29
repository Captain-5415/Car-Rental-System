<%@ page import="java.util.*, com.carrental.model.*, com.carrental.dao.*"%>
<%
    User provider = (User) session.getAttribute("user");
    if(provider == null || !"PROVIDER".equals(provider.getRole())){
        response.sendRedirect("../login.jsp");
        return;
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>Bookings for My Cars</title>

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
            background: url('https://www.kingrent.com/.imaging/mte/kingrent/1328x631/dam/kingrent/services/Luxury-Car-Hire/jcr:content/victor-furtuna-0mchrVHAYzg-unsplash%20(1).jpg') no-repeat center center fixed;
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

        a.action-link {
            text-decoration: none;
            padding: 5px 10px;
            border-radius: 6px;
            font-weight: 500;
            transition: 0.3s;
        }
        a.approve { background: #4CAF50; color: white; }
        a.approve:hover { background: #388E3C; }
        a.reject { background: #f44336; color: white; }
        a.reject:hover { background: #d32f2f; }

        .status-msg {
            text-align: center;
            margin: 10px 0;
            font-weight: 600;
        }
        .status-msg.success { color: #4CAF50; }
        .status-msg.error { color: #f44336; }
    </style>
</head>

<body>

<a href="<%=request.getContextPath()%>/logout" class="logout">Logout</a>

<div class="header">
    <h2>Bookings for My Cars</h2>
    <p>Provider Panel</p>
</div>

<!-- Back to Dashboard -->
<a href="dashboard.jsp" class="back-btn">Back to Dashboard</a>

<div class="card">

<%
    BookingDAO bookingDao = new BookingDAO();
    List<Booking> bookings = bookingDao.getBookingsByProvider(provider.getUserId());

    if(bookings.isEmpty()){
%>
<p class="status-msg">No bookings yet.</p>
<%
    } else {

    CarDAO carDao = new CarDAO();
    UserDAO userDao = new UserDAO();
%>

<table>
<tr>
    <th>Booking ID</th>
    <th>Car</th>
    <th>Consumer</th>
    <th>Start Date</th>
    <th>End Date</th>
    <th>Total Price</th>
    <th>Status</th>
    <th>Action</th>
</tr>

<%
    for(Booking b : bookings){
        Car car = carDao.getCarById(b.getCarId());
        User consumer = userDao.getUserById(b.getConsumerId());
%>
<tr>
    <td><%=b.getBookingId()%></td>
    <td><%=car.getBrand()%> - <%=car.getModel()%></td>
    <td><%=consumer.getName()%></td>
    <td><%=b.getStartDate()%></td>
    <td><%=b.getEndDate()%></td>
    <td>Rs. <%=b.getTotalPrice()%></td>
    <td><%=b.getStatus()%></td>
    <td>
        <% if("PENDING".equals(b.getStatus())){ %>
            <a href="<%=request.getContextPath()%>/ApproveBookingServlet?id=<%=b.getBookingId()%>" class="action-link approve">Approve</a> |
            <a href="<%=request.getContextPath()%>/provider/RejectBookingServlet?bookingId=<%=b.getBookingId()%>&carId=<%=b.getCarId()%>" class="action-link reject">Reject</a>
        <% } else { %>
            N/A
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
