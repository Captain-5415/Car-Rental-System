package com.carrental.controller;

import com.carrental.dao.BookingDAO;
import com.carrental.dao.CarDAO;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/consumer/ReturnCarServlet")
public class ReturnCarServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        int bookingId = Integer.parseInt(request.getParameter("bookingId"));
        int carId = Integer.parseInt(request.getParameter("carId"));

        BookingDAO bookingDao = new BookingDAO();
        CarDAO carDao = new CarDAO();

        // 1. Update booking status
        bookingDao.updateBookingStatus(bookingId, "RETURNED");

        // 2. Make car available again
        carDao.updateCarAvailability(carId, "AVAILABLE");

        // 3. Redirect back to bookings page
        response.sendRedirect(request.getContextPath() + "/consumer/view_bookings.jsp");
    }
}
