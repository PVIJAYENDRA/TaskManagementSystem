package com.taskmanagement.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Map;
import java.sql.Date;
import java.sql.Types;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.taskmanagement.model.Task;

import com.taskmanagement.util.DBConnection;

public class TaskDAO {

	public Map<String, Integer> getTaskCounts(int userId) throws SQLException {

		String sql = """
				SELECT COUNT(*) AS total,
				    COUNT(CASE WHEN status = 'PENDING'
				          THEN 1 END) AS pending,
				    COUNT(CASE WHEN status = 'IN_PROGRESS'
				          THEN 1 END) AS in_progress,
				    COUNT(CASE WHEN status = 'COMPLETED'
				          THEN 1 END) AS completed
				FROM tasks
				WHERE user_id = ?
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, userId);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					return Map.of("total", rs.getInt("total"), "pending", rs.getInt("pending"), "inProgress",
							rs.getInt("in_progress"), "completed", rs.getInt("completed"));
				}
			}
		}

		return Map.of("total", 0, "pending", 0, "inProgress", 0, "completed", 0);
	}

	public boolean createTask(Task task) throws SQLException {

		String sql = """
				INSERT INTO tasks
				(user_id, title, description, priority, due_date)
				VALUES (?, ?, ?, ?, ?)
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, task.getUserId());

			ps.setString(2, task.getTitle());

			ps.setString(3, task.getDescription());

			ps.setString(4, task.getPriority());

			if (task.getDueDate() != null) {

				ps.setDate(5, Date.valueOf(task.getDueDate()));

			} else {

				ps.setNull(5, Types.DATE);
			}

			int rows = ps.executeUpdate();

			return rows > 0;
		}
	}

	public List<Task> getTasksByUserId(int userId) throws SQLException {

		List<Task> tasks = new ArrayList<>();

		String sql = """
				SELECT task_id, user_id, title, description,
				       priority, status, due_date,
				       created_at, updated_at
				FROM tasks
				WHERE user_id = ?
				ORDER BY task_id DESC
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, userId);

			try (ResultSet rs = ps.executeQuery()) {

				while (rs.next()) {

					Task task = new Task();

					task.setTaskId(rs.getInt("task_id"));

					task.setUserId(rs.getInt("user_id"));

					task.setTitle(rs.getString("title"));

					task.setDescription(rs.getString("description"));

					task.setPriority(rs.getString("priority"));

					task.setStatus(rs.getString("status"));

					Date dueDate = rs.getDate("due_date");

					if (dueDate != null) {

						task.setDueDate(dueDate.toLocalDate());
					}

					Timestamp createdAt = rs.getTimestamp("created_at");

					if (createdAt != null) {

						task.setCreatedAt(createdAt.toLocalDateTime());
					}

					Timestamp updatedAt = rs.getTimestamp("updated_at");

					if (updatedAt != null) {

						task.setUpdatedAt(updatedAt.toLocalDateTime());
					}

					tasks.add(task);
				}
			}
		}

		return tasks;
	}

	public Task getTaskById(int taskId, int userId) throws SQLException {

		String sql = """
				SELECT task_id, user_id, title, description,
				       priority, status, due_date,
				       created_at, updated_at
				FROM tasks
				WHERE task_id = ? AND user_id = ?
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, taskId);
			ps.setInt(2, userId);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					Task task = new Task();

					task.setTaskId(rs.getInt("task_id"));
					task.setUserId(rs.getInt("user_id"));
					task.setTitle(rs.getString("title"));
					task.setDescription(rs.getString("description"));
					task.setPriority(rs.getString("priority"));
					task.setStatus(rs.getString("status"));

					Date dueDate = rs.getDate("due_date");

					if (dueDate != null) {
						task.setDueDate(dueDate.toLocalDate());
					}

					Timestamp createdAt = rs.getTimestamp("created_at");

					if (createdAt != null) {
						task.setCreatedAt(createdAt.toLocalDateTime());
					}

					Timestamp updatedAt = rs.getTimestamp("updated_at");

					if (updatedAt != null) {
						task.setUpdatedAt(updatedAt.toLocalDateTime());
					}

					return task;
				}
			}
		}

		return null;
	}

	public boolean updateTask(Task task) throws SQLException {

		String sql = """
				UPDATE tasks
				SET title = ?,
				    description = ?,
				    priority = ?,
				    status = ?,
				    due_date = ?
				WHERE task_id = ? AND user_id = ?
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, task.getTitle());

			ps.setString(2, task.getDescription());

			ps.setString(3, task.getPriority());

			ps.setString(4, task.getStatus());

			if (task.getDueDate() != null) {

				ps.setDate(5, Date.valueOf(task.getDueDate()));

			} else {

				ps.setNull(5, Types.DATE);
			}

			ps.setInt(6, task.getTaskId());

			ps.setInt(7, task.getUserId());

			return ps.executeUpdate() > 0;
		}
	}

	public boolean deleteTask(int taskId, int userId) throws SQLException {

		String sql = """
				DELETE FROM tasks
				WHERE task_id = ? AND user_id = ?
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setInt(1, taskId);

			ps.setInt(2, userId);

			int rows = ps.executeUpdate();

			return rows > 0;
		}
	}
}