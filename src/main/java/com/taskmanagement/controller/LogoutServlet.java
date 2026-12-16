package com.taskmanagement.controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Retrieve logout token
        String token = request.getParameter("csrfToken");

        // Validate CSRF token
        if (session == null || token == null ||
                !token.equals(session.getAttribute("logoutToken"))) {

            response.sendError(
                    HttpServletResponse.SC_FORBIDDEN);

            return;
        }

        // Destroy existing user session
        session.invalidate();

        // Redirect to login page
        response.sendRedirect(
                request.getContextPath() +
                "/login?logout=success");
    }
}