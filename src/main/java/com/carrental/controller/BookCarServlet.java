package com.carrental.controller;

import com.carrental.dao.BookingDAO;
import com.carrental.dao.CarDAO;
import com.carrental.model.Booking;
import com.carrental.model.Car;
import com.carrental.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/BookCarServlet")
public class BookCarServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {

        User consumer = (User) request.getSession().getAttribute("user");
        if (consumer == null || !"CONSUMER".equals(consumer.getRole())) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        // Get car ID from request
        int carId = Integer.parseInt(request.getParameter("id"));
        CarDAO carDao = new CarDAO();
        Car car = carDao.getCarById(carId);

        // Store car info in request and forward to booking JSP
        request.setAttribute("car", car);
        request.getRequestDispatcher("/consumer/book_car.jsp").forward(request, response);
    }
}
