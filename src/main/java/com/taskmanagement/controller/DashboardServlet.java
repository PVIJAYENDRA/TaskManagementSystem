package com.taskmanagement.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.Map;

import com.taskmanagement.dao.TaskDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final TaskDAO taskDAO = new TaskDAO();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        int userId = (int) session.getAttribute("userId");

        try {

            Map<String, Integer> taskCounts =
                    taskDAO.getTaskCounts(userId);

            request.setAttribute("taskCounts", taskCounts);
            request.setAttribute("successMessage",
                    session.getAttribute("taskSuccess"));

            session.removeAttribute("taskSuccess");

            request.getRequestDispatcher(
                    "/WEB-INF/views/dashboard.jsp")
                    .forward(request, response);

        } catch (SQLException e) {

            log("Unable to retrieve dashboard details", e);

            response.sendError(
                    HttpServletResponse.SC_INTERNAL_SERVER_ERROR,
                    "Unable to load dashboard.");
        }
    }
}