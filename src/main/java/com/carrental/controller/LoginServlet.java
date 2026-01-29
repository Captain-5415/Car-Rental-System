package com.carrental.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.carrental.dao.UserDAO;
import com.carrental.model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UserDAO dao = new UserDAO();
        User user = dao.login(email, password);

        if (user == null || !user.getStatus().equals("ACTIVE")) {
            response.sendRedirect("login.jsp?error=invalid");
            return;
        }

        HttpSession session = request.getSession();
        session.setAttribute("user", user);

        switch (user.getRole()) {
            case "ADMIN":
                response.sendRedirect("admin/dashboard.jsp");
                break;

            case "PROVIDER":
                response.sendRedirect("provider/dashboard.jsp");
                break;

            case "CONSUMER":
                response.sendRedirect("consumer/dashboard.jsp");
                break;
        }
    }
}
