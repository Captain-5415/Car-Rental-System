package com.carrental.controller;

import com.carrental.dao.BookingDAO;
import com.carrental.dao.CarDAO;
import com.carrental.model.Booking;
import com.carrental.model.Car;
import com.carrental.model.User;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

@WebServlet("/ConfirmBookingServlet")
public class ConfirmBookingServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {

        User consumer = (User) request.getSession().getAttribute("user");
        if (consumer == null || !"CONSUMER".equals(consumer.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int carId = Integer.parseInt(request.getParameter("carId"));
        LocalDate startDate = LocalDate.parse(request.getParameter("startDate"));
        LocalDate endDate = LocalDate.parse(request.getParameter("endDate"));

        long days = ChronoUnit.DAYS.between(startDate, endDate) + 1;

        CarDAO carDao = new CarDAO();
        Car car = carDao.getCarById(carId);

        double totalCost = car.getPricePerDay() * days;

        Booking booking = new Booking();
        booking.setCarId(carId);
        booking.setConsumerId(consumer.getUserId());
        booking.setStartDate(startDate.toString());
        booking.setEndDate(endDate.toString());
        booking.setTotalPrice(totalCost);
        booking.setStatus("PENDING");

        BookingDAO bookingDao = new BookingDAO();
        boolean result = bookingDao.addBooking(booking);

        if(result){
            // Mark car as BOOKED
            carDao.updateAvailability(carId, "BOOKED");
            response.sendRedirect(request.getContextPath() + "/consumer/view_bookings.jsp?msg=success");
        } else {
            response.sendRedirect(request.getContextPath() + "/consumer/search_cars.jsp?msg=fail");
        }
    }
}
