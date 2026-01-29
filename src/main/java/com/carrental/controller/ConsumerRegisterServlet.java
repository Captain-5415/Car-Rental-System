package com.carrental.controller;

import com.carrental.dao.UserDAO;
import com.carrental.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/ConsumerRegisterServlet")
public class ConsumerRegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);
        user.setRole("CONSUMER");
        user.setStatus("ACTIVE");

        UserDAO dao = new UserDAO();
        boolean result = dao.registerUser(user);

        if (result) {
            response.sendRedirect(request.getContextPath() + "/consumer/register.jsp?msg=success");
        } else {
            response.sendRedirect(request.getContextPath() + "/consumer/register.jsp?msg=fail");
        }
    }
}
