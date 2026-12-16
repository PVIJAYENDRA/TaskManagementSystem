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

@WebServlet("/tasks/edit")
public class UpdateTaskServlet extends HttpServlet {

	private static final long serialVersionUID = 1L;

	private static final String UPDATE_PAGE = "/WEB-INF/views/tasks/update-task.jsp";

	private final TaskDAO taskDAO = new TaskDAO();

	// Retrieve existing task details
	@Override
	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		HttpSession session = request.getSession(false);

		int userId = (int) session.getAttribute("userId");

		try {

			int taskId = Integer.parseInt(request.getParameter("taskId"));

			Task task = taskDAO.getTaskById(taskId, userId);

			if (task == null) {

				response.sendError(HttpServletResponse.SC_NOT_FOUND, "Task not found.");

				return;
			}

			// Generate CSRF token if not available
			if (session.getAttribute("taskToken") == null) {

				session.setAttribute("taskToken", UUID.randomUUID().toString());
			}

			request.setAttribute("task", task);

			request.getRequestDispatcher(UPDATE_PAGE).forward(request, response);

		} catch (NumberFormatException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid task ID.");

		} catch (SQLException e) {

			log("Unable to retrieve task", e);

			response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Unable to retrieve task details.");
		}
	}

	// Update selected task
	@Override
	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("UTF-8");

		HttpSession session = request.getSession(false);

		// Validate CSRF token
		String token = request.getParameter("csrfToken");

		if (session == null || token == null || !token.equals(session.getAttribute("taskToken"))) {

			response.sendError(HttpServletResponse.SC_FORBIDDEN);

			return;
		}

		int userId = (int) session.getAttribute("userId");

		int taskId;

		try {

			taskId = Integer.parseInt(request.getParameter("taskId"));

			if (taskId <= 0) {

				response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid task ID.");

				return;
			}

		} catch (NumberFormatException e) {

			response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid task ID.");

			return;
		}

		// Retrieve form data
		String title = request.getParameter("title");

		String description = request.getParameter("description");

		String priority = request.getParameter("priority");

		String status = request.getParameter("status");

		String dueDateValue = request.getParameter("dueDate");

		title = title == null ? "" : title.trim();

		description = description == null ? "" : description.trim();

		LocalDate dueDate = null;

		String errorMessage = null;

		// Validate task details
		if (title.isEmpty() || title.length() > 150) {

			errorMessage = "Enter a valid task title.";

		} else if (description.isEmpty() || description.length() > 500) {

			errorMessage = "Enter a valid task description.";

		} else if (priority == null || !Set.of("LOW", "MEDIUM", "HIGH").contains(priority)) {

			errorMessage = "Select a valid priority.";

		} else if (status == null || !Set.of("PENDING", "IN_PROGRESS", "COMPLETED").contains(status)) {

			errorMessage = "Select a valid status.";
		}

		// Validate optional due date
		if (dueDateValue != null && !dueDateValue.isBlank()) {

			try {

				dueDate = LocalDate.parse(dueDateValue);

				if (dueDate.getYear() < 1000 || dueDate.getYear() > 9999) {

					errorMessage = "Enter a valid due date.";

				} else if (dueDate.isBefore(LocalDate.now())) {

					errorMessage = "Due date cannot be in the past.";
				}

			} catch (DateTimeParseException e) {

				if (errorMessage == null) {
					errorMessage = "Enter a valid due date.";
				}
			}
		}

		// Create Task object with modified details
		Task task = new Task();

		task.setTaskId(taskId);
		task.setUserId(userId);
		task.setTitle(title);
		task.setDescription(description);
		task.setPriority(priority);
		task.setStatus(status);
		task.setDueDate(dueDate);

		if (errorMessage != null) {

			request.setAttribute("errorMessage", errorMessage);

			request.setAttribute("task", task);

			request.getRequestDispatcher(UPDATE_PAGE).forward(request, response);

			return;
		}

		try {

			boolean result = taskDAO.updateTask(task);

			if (result) {

				session.setAttribute("taskUpdateSuccess", "Task updated successfully!");

			} else if (taskDAO.getTaskById(taskId, userId) != null) {

				session.setAttribute("taskUpdateSuccess", "No changes were made.");

			} else {

				response.sendError(HttpServletResponse.SC_NOT_FOUND, "Task not found.");

				return;
			}

			response.sendRedirect(request.getContextPath() + "/tasks");

		} catch (SQLException e) {

			log("Task update failed", e);

			request.setAttribute("errorMessage", "Unable to update task. Please try again.");

			request.setAttribute("task", task);

			request.getRequestDispatcher(UPDATE_PAGE).forward(request, response);
		}
	}
}