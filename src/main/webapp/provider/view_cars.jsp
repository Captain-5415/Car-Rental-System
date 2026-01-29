<%@ page import="java.util.*, com.carrental.model.*, com.carrental.dao.*" %>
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
    <title>My Cars</title>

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
            background: url('https://guidingmetrics.com/wp-content/uploads/2022/12/Rental-Car-Industry-3127x1344.jpg') no-repeat center center fixed;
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
            width: 90%;
            max-width: 900px;
            background: rgba(255,255,255,0.15);
            backdrop-filter: blur(10px);
            padding: 25px 30px;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
        }

        /* Table */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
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
        a.edit { background: #4CAF50; color: white; }
        a.edit:hover { background: #388E3C; }
        a.delete { background: #f44336; color: white; }
        a.delete:hover { background: #d32f2f; }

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
    <h2>My Cars</h2>
    <p>Provider Panel</p>
</div>

<!-- Back to Dashboard -->
<a href="<%=request.getContextPath()%>/provider/dashboard.jsp" class="back-btn">Back to Dashboard</a>

<div class="card">

<%
    CarDAO carDao = new CarDAO();
    List<Car> cars = carDao.getCarsByProvider(provider.getUserId());

    if (cars.isEmpty()) {
%>
    <p class="status-msg">No cars added yet.</p>
<%
    } else {

    if ("CarCannotBeDeleted".equals(request.getParameter("error"))) {
%>
    <p class="status-msg error">Car cannot be deleted while booked.</p>
<%
    }
    if ("CarDeleted".equals(request.getParameter("success"))) {
%>
    <p class="status-msg success">Car deleted successfully.</p>
<%
    }
%>

    <table>
        <tr>
            <th>ID</th>
            <th>Brand</th>
            <th>Model</th>
            <th>Price/Day</th>
            <th>Availability</th>
            <th>Actions</th>
        </tr>
<%
        for (Car car : cars) {
%>
        <tr>
            <td><%=car.getCarId()%></td>
            <td><%=car.getBrand()%></td>
            <td><%=car.getModel()%></td>
            <td>₹ <%=car.getPricePerDay()%></td>
            <td><%=car.getAvailability()%></td>
            <td>
                <a href="<%=request.getContextPath()%>/EditCarServlet?id=<%=car.getCarId()%>" class="action-link edit">Edit</a>
                <a href="<%=request.getContextPath()%>/DeleteCarServlet?id=<%=car.getCarId()%>" 
                   onclick="return confirm('Are you sure you want to delete this car?');" class="action-link delete">Delete</a>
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
