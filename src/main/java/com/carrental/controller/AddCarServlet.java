package com.carrental.controller;

import com.carrental.dao.CarDAO;
import com.carrental.model.Car;
import com.carrental.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/AddCarServlet")
public class AddCarServlet extends HttpServlet {

	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
	        throws ServletException, IOException {


        User provider = (User) request.getSession().getAttribute("user");

        if (provider == null) {
        	response.sendRedirect(request.getContextPath() + "/login.jsp");

            return;
        }

        Car car = new Car();
        car.setProviderId(provider.getUserId());
        car.setBrand(request.getParameter("brand"));
        car.setModel(request.getParameter("model"));
        car.setPricePerDay(
            Double.parseDouble(request.getParameter("price"))
        );

        CarDAO dao = new CarDAO();
        boolean result = dao.addCar(car);

        if (result) {
        	response.sendRedirect(request.getContextPath() + "/provider/view_cars.jsp");
        } else {
            response.sendRedirect("provider/add_car.jsp?error=fail");
        }
    }
}
