package com.carrental.controller;

import java.io.IOException;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.carrental.dao.BookingDAO;
import com.carrental.dao.CarDAO;

@WebServlet("/ApproveBookingServlet")
public class ApproveBookingServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        int bookingId = Integer.parseInt(request.getParameter("id"));

        BookingDAO bookingDao = new BookingDAO();
        int carId = bookingDao.getCarIdByBookingId(bookingId);

        // Approve selected booking
        bookingDao.updateBookingStatus(bookingId, "APPROVED");

        // Reject all other pending bookings for same car
        bookingDao.rejectOtherBookings(carId, bookingId);

        // Mark car NOT AVAILABLE
        CarDAO carDao = new CarDAO();
        carDao.updateCarAvailability(carId, "NOT_AVAILABLE");

        response.sendRedirect("provider/view_bookings.jsp");
    }
}
