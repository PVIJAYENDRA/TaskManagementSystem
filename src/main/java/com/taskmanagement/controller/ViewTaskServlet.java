package com.taskmanagement.controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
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

@WebServlet("/tasks")
public class ViewTaskServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private final TaskDAO taskDAO = new TaskDAO();

	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		int userId = (int) session.getAttribute("userId");

		// Generate CSRF token if not available
		if (session.getAttribute("taskToken") == null) {

			session.setAttribute("taskToken", UUID.randomUUID().toString());
		}

		try {

			// Retrieve filter parameters
			String priorityFilter = request.getParameter("priority");

			String statusFilter = request.getParameter("status");

			priorityFilter = priorityFilter == null ? "" : priorityFilter;

			statusFilter = statusFilter == null ? "" : statusFilter;

			// Validate filter values
			if (!Set.of("", "LOW", "MEDIUM", "HIGH").contains(priorityFilter) ||

					!Set.of("", "PENDING", "IN_PROGRESS", "COMPLETED").contains(statusFilter)) {

				response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid filter value.");

				return;
			}

			// Retrieve all tasks belonging to logged-in user
			List<Task> allTasks = taskDAO.getTasksByUserId(userId);

			// Create list for filtered tasks
			List<Task> tasks = new ArrayList<>();

			for (Task task : allTasks) {

				boolean priorityMatch = priorityFilter.isEmpty() || priorityFilter.equals(task.getPriority());

				boolean statusMatch = statusFilter.isEmpty() || statusFilter.equals(task.getStatus());

				if (priorityMatch && statusMatch) {

					tasks.add(task);
				}
			}

			// Send filtered task list to JSP
			request.setAttribute("tasks", tasks);

			request.setAttribute("priorityFilter", priorityFilter);

			request.setAttribute("statusFilter", statusFilter);

			// Retrieve update or deletion success message
			Object successMessage = session.getAttribute("taskDeleteSuccess");

			if (successMessage == null) {

				successMessage = session.getAttribute("taskUpdateSuccess");
			}

			request.setAttribute("successMessage", successMessage);

			// Remove temporary messages
			session.removeAttribute("taskDeleteSuccess");

			session.removeAttribute("taskUpdateSuccess");

			// Forward to JSP
			request.getRequestDispatcher("/WEB-INF/views/tasks/view-tasks.jsp").forward(request, response);

		} catch (SQLException e) {

			log("Unable to retrieve tasks", e);

			response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Unable to retrieve tasks.");
		}
	}
}