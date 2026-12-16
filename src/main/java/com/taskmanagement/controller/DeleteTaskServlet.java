package com.taskmanagement.controller;

import java.io.IOException;
import java.sql.SQLException;

import com.taskmanagement.dao.TaskDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/tasks/delete")
public class DeleteTaskServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final TaskDAO taskDAO = new TaskDAO();

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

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

        try {

            // Retrieve selected task ID
            int taskId = Integer.parseInt(
                    request.getParameter("taskId"));

            if (taskId <= 0) {

                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Invalid task ID.");

                return;
            }

            // Delete task from database
            boolean result =
                    taskDAO.deleteTask(taskId, userId);

            if (result) {

                session.setAttribute("taskDeleteSuccess",
                        "Task deleted successfully!");

                response.sendRedirect(
                        request.getContextPath() + "/tasks");

            } else {

                response.sendError(
                        HttpServletResponse.SC_NOT_FOUND,
                        "Task not found.");
            }

        } catch (NumberFormatException e) {

            response.sendError(
                    HttpServletResponse.SC_BAD_REQUEST,
                    "Invalid task ID.");

        } catch (SQLException e) {

            log("Task deletion failed", e);

            response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Unable to delete task.");
        }
    }
}