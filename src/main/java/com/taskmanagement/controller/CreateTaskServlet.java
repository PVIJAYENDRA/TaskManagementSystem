package com.taskmanagement.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.time.LocalDate;
import java.time.format.DateTimeParseException;
import java.util.Set;
import java.util.UUID;

import com.taskmanagement.dao.TaskDAO;
import com.taskmanagement.model.Task;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/tasks/create")
public class CreateTaskServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private static final String CREATE_PAGE =
            "/WEB-INF/views/tasks/create-task.jsp";

    private final TaskDAO taskDAO = new TaskDAO();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session.getAttribute("taskToken") == null) {

            session.setAttribute("taskToken",
                    UUID.randomUUID().toString());
        }

        request.getRequestDispatcher(CREATE_PAGE)
                .forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        // Validate CSRF token
        String token = request.getParameter("csrfToken");

        if (session == null || token == null ||
                !token.equals(session.getAttribute("taskToken"))) {

            response.sendError(
                    HttpServletResponse.SC_FORBIDDEN);

            return;
        }

        // Retrieve logged-in user ID
        int userId = (int) session.getAttribute("userId");

        // Retrieve form data
        String title = request.getParameter("title");

        String description =
                request.getParameter("description");

        String priority = request.getParameter("priority");

        String dueDateValue =
                request.getParameter("dueDate");

        title = title == null ? "" : title.trim();

        description = description == null ?
                "" : description.trim();

        LocalDate dueDate = null;

        String errorMessage = null;

        // Preserve form values
        request.setAttribute("title", title);
        request.setAttribute("description", description);
        request.setAttribute("priority", priority);
        request.setAttribute("dueDate", dueDateValue);

        // Validate task details
        if (title.isEmpty() || title.length() > 150) {

            errorMessage = "Enter a valid task title.";

        } else if (description.isEmpty() ||
                description.length() > 500) {

            errorMessage = "Enter a valid task description.";

        } else if (priority == null ||
                !Set.of("LOW", "MEDIUM", "HIGH")
                    .contains(priority)) {

            errorMessage = "Select a valid priority.";

        } else if (dueDateValue != null &&
                !dueDateValue.isBlank()) {

            try {

                dueDate = LocalDate.parse(dueDateValue);

                if (dueDate.isBefore(LocalDate.now())) {

                    errorMessage =
                            "Due date cannot be in the past.";
                }

            } catch (DateTimeParseException e) {

                errorMessage = "Enter a valid due date.";
            }
        }

        // Display validation errors
        if (errorMessage != null) {

            request.setAttribute("errorMessage", errorMessage);

            request.getRequestDispatcher(CREATE_PAGE)
                    .forward(request, response);

            return;
        }

        // Create Task object
        Task task = new Task(
                userId,
                title,
                description,
                priority,
                dueDate
        );

        try {

            boolean result = taskDAO.createTask(task);

            if (result) {

                session.setAttribute("taskSuccess",
                        "Task created successfully!");

                response.sendRedirect(
                        request.getContextPath() + "/dashboard");

                return;

            } else {

                errorMessage = "Unable to create task.";
            }

        } catch (SQLException e) {

            log("Task creation failed", e);

            errorMessage =
                    "Something went wrong. Please try again.";
        }

        request.setAttribute("errorMessage", errorMessage);

        request.getRequestDispatcher(CREATE_PAGE)
                .forward(request, response);
    }
}