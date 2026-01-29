package com.carrental.controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.carrental.dao.UserDAO;

@WebServlet("/ApproveProviderServlet")
public class ApproveProviderServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        UserDAO dao = new UserDAO();
        dao.updateProviderStatus(id, "ACTIVE");
        response.sendRedirect("admin/pending_providers.jsp");
    }
}
