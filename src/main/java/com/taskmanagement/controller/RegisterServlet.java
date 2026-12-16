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

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private static final String REGISTER_PAGE =
            "/WEB-INF/views/auth/register.jsp";

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();

        if (session.getAttribute("registrationToken") == null) {
            session.setAttribute("registrationToken",
                    UUID.randomUUID().toString());
        }

        request.setAttribute("successMessage",
                session.getAttribute("registrationSuccess"));

        session.removeAttribute("registrationSuccess");

        request.getRequestDispatcher(REGISTER_PAGE)
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // Verify form security token
        HttpSession session = request.getSession(false);

        String token = request.getParameter("csrfToken");

        if (session == null || token == null ||
                !token.equals(session.getAttribute("registrationToken"))) {

            response.sendError(HttpServletResponse.SC_FORBIDDEN);
            return;
        }

        // Retrieve form data
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword =
                request.getParameter("confirmPassword");

        fullName = fullName == null ? "" : fullName.trim();

        email = email == null ? "" :
                email.trim().toLowerCase(Locale.ROOT);

        request.setAttribute("fullName", fullName);
        request.setAttribute("email", email);

        String errorMessage = null;

        // Validate user details
        if (fullName.isEmpty() || fullName.length() > 100) {

            errorMessage = "Enter a valid full name.";

        } else if (email.length() > 150 ||
                !email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {

            errorMessage = "Enter a valid email address.";

        } else if (password == null || password.length() < 8) {

            errorMessage = "Password must contain at least 8 characters.";

        } else if (password.getBytes(StandardCharsets.UTF_8).length > 72) {

            errorMessage = "Password exceeds the supported length.";

        } else if (!password.equals(confirmPassword)) {

            errorMessage = "Passwords do not match.";
        }

        if (errorMessage != null) {

            request.setAttribute("errorMessage", errorMessage);

            request.getRequestDispatcher(REGISTER_PAGE)
                    .forward(request, response);

            return;
        }

        try {

            // Hash the password
            String hashedPassword =
                    PasswordUtil.hashPassword(password);

            // Create User object
            User user = new User(fullName, email, hashedPassword);

            // Insert user into database
            boolean result = userDAO.registerUser(user);

            if (result) {

                session.removeAttribute("registrationToken");

                session.setAttribute("registrationSuccess",
                        "Registration completed successfully!");

                response.sendRedirect(
                        request.getContextPath() + "/register");

                return;

            } else {

                errorMessage = "Registration failed. Please try again.";
            }

        } catch (SQLException e) {

            if (e.getErrorCode() == 1062) {

                errorMessage = "Email address is already registered.";

            } else {

                log("User registration failed", e);

                errorMessage = "Something went wrong. Please try again.";
            }
        }

        request.setAttribute("errorMessage", errorMessage);

        request.getRequestDispatcher(REGISTER_PAGE)
                .forward(request, response);
    }
}