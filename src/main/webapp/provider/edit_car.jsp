<%@ page import="com.carrental.model.Car" %>
<%
    Car car = (Car) request.getAttribute("car");
    if (car == null) {
        response.sendRedirect(request.getContextPath() + "/provider/view_cars.jsp");
        return;
    }
%>

<html>
<head>
    <title>Edit Car</title>
</head>
<body>
<h2>Edit Car</h2>

<form action="<%=request.getContextPath()%>/EditCarServlet" method="post">
    <input type="hidden" name="carId" value="<%=car.getCarId()%>">
    Brand: <input type="text" name="brand" value="<%=car.getBrand()%>" required><br><br>
    Model: <input type="text" name="model" value="<%=car.getModel()%>" required><br><br>
    Price Per Day: <input type="number" step="0.01" name="price" value="<%=car.getPricePerDay()%>" required><br><br>
    Availability:
    <select name="availability">
        <option value="AVAILABLE" <%= "AVAILABLE".equals(car.getAvailability()) ? "selected" : "" %>>AVAILABLE</option>
        <option value="BOOKED" <%= "BOOKED".equals(car.getAvailability()) ? "selected" : "" %>>BOOKED</option>
    </select><br><br>
    <input type="submit" value="Update Car">
</form>

<a href="<%=request.getContextPath()%>/provider/view_cars.jsp">Back</a>
</body>
</html>
