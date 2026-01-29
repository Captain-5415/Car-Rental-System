package com.carrental.controller;

import com.carrental.dao.UserDAO;
import com.carrental.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/ProviderRegisterServlet")
public class ProviderRegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User user = new User();
        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);
        user.setRole("PROVIDER");
        user.setStatus("PENDING");

        UserDAO dao = new UserDAO();
        boolean result = dao.registerUser(user);

        if(result){
            response.sendRedirect("provider/register.jsp?msg=success");
        } else {
            response.sendRedirect("provider/register.jsp?msg=fail");
        }
    }
}
