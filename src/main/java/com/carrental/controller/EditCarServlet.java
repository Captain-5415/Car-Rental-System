package com.carrental.controller;

import com.carrental.dao.CarDAO;
import com.carrental.model.Car;
import com.carrental.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/EditCarServlet")
public class EditCarServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int carId = Integer.parseInt(request.getParameter("id"));

        CarDAO dao = new CarDAO();
        Car car = dao.getCarById(carId);

        request.setAttribute("car", car);
        request.getRequestDispatcher("/provider/edit_car.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int carId = Integer.parseInt(request.getParameter("carId"));
        String brand = request.getParameter("brand");
        String model = request.getParameter("model");
        double price = Double.parseDouble(request.getParameter("price"));
        String availability = request.getParameter("availability");

        Car car = new Car();
        car.setCarId(carId);
        car.setBrand(brand);
        car.setModel(model);
        car.setPricePerDay(price);
        car.setAvailability(availability);

        CarDAO dao = new CarDAO();
        dao.updateCar(car);

        response.sendRedirect(request.getContextPath() + "/provider/view_cars.jsp");
    }
}
