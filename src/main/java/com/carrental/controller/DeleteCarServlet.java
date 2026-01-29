package com.carrental.controller;

import com.carrental.dao.CarDAO;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/DeleteCarServlet")
public class DeleteCarServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        int carId = Integer.parseInt(request.getParameter("id"));

        CarDAO dao = new CarDAO();
        boolean deleted = dao.deleteCar(carId);

        if (!deleted) {
            response.sendRedirect(request.getContextPath() +
                "/provider/view_cars.jsp?error=CarCannotBeDeleted");
        } else {
            response.sendRedirect(request.getContextPath() +
                "/provider/view_cars.jsp?success=CarDeleted");
        }
    }
}

