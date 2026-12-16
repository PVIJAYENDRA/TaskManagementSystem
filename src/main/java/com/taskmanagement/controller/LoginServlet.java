package com.taskmanagement.controller;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.sql.SQLException;
import java.util.Locale;
import java.util.UUID;

import com.taskmanagement.dao.UserDAO;
import com.taskmanagement.model.User;
import com.taskmanagement.util.PasswordUtil;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private static final String LOGIN_PAGE =
            "/WEB-INF/views/auth/login.jsp";

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        response.setHeader("Cache-Control", "no-store");

        // Check whether user is already logged in
        if (session.getAttribute("userId") != null) {

            response.sendRedirect(
                    request.getContextPath() + "/dashboard");

            return;
        }

        if (session.getAttribute("loginToken") == null) {

            session.setAttribute("loginToken",
                    UUID.randomUUID().toString());
        }

        request.getRequestDispatcher(LOGIN_PAGE)
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        response.setHeader("Cache-Control", "no-store");

        // Validate CSRF token
        HttpSession session = request.getSession(false);

        String token = request.getParameter("csrfToken");

        if (session == null || token == null ||
                !token.equals(session.getAttribute("loginToken"))) {

            response.sendError(
                    HttpServletResponse.SC_FORBIDDEN);

            return;
        }

        // Retrieve form data
        String email = request.getParameter("email");

        String password = request.getParameter("password");

        email = email == null ? "" :
                email.trim().toLowerCase(Locale.ROOT);

        request.setAttribute("email", email);

        // Validate input
        if (email.isEmpty() || email.length() > 150 ||
                password == null || password.isEmpty() ||
                password.getBytes(StandardCharsets.UTF_8).length > 72) {

            request.setAttribute("errorMessage",
                    "Enter a valid email and password.");

            request.getRequestDispatcher(LOGIN_PAGE)
                    .forward(request, response);

            return;
        }

        try {

            // Retrieve registered user
            User user = userDAO.getUserByEmail(email);

            // Verify password
            if (user != null &&
                    PasswordUtil.verifyPassword(
                            password, user.getPasswordHash())) {

                // Regenerate session ID after authentication
                request.changeSessionId();

                // Store authenticated user details
                session.setAttribute("userId",
                        user.getUserId());

                session.setAttribute("fullName",
                        user.getFullName());

                session.setAttribute("email",
                        user.getEmail());

                // Session timeout: 30 minutes
                session.setMaxInactiveInterval(30 * 60);

                session.removeAttribute("loginToken");

                // Redirect after successful login
                response.sendRedirect(
                        request.getContextPath() + "/dashboard");

                return;

            } else {

                request.setAttribute("errorMessage",
                        "Invalid email or password.");
            }

        } catch (SQLException | IllegalArgumentException e) {

            log("Login failed", e);

            request.setAttribute("errorMessage",
                    "Something went wrong. Please try again.");
        }

        request.getRequestDispatcher(LOGIN_PAGE)
                .forward(request, response);
    }
}