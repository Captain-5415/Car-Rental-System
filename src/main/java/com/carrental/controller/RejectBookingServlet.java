package com.carrental.controller;

import java.io.IOException;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.carrental.dao.BookingDAO;
import com.carrental.dao.CarDAO;

@WebServlet("/provider/RejectBookingServlet")
public class RejectBookingServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        int bookingId = Integer.parseInt(request.getParameter("bookingId"));
        int carId = Integer.parseInt(request.getParameter("carId"));

        BookingDAO dao = new BookingDAO();
        dao.rejectBooking(bookingId, carId);

        response.sendRedirect(request.getContextPath() + "/provider/view_bookings.jsp");
    }
}
