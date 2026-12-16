package com.taskmanagement.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.taskmanagement.model.User;
import com.taskmanagement.util.DBConnection;

public class UserDAO {

	public boolean registerUser(User user) throws SQLException {

		String sql = """
				INSERT INTO users
				(full_name, email, password_hash)
				VALUES (?, ?, ?)
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, user.getFullName());
			ps.setString(2, user.getEmail());
			ps.setString(3, user.getPasswordHash());

			int rows = ps.executeUpdate();

			return rows > 0;
		}
	}

	// Retrieve User by Email
	public User getUserByEmail(String email) throws SQLException {

		String sql = """
				SELECT user_id, full_name, email,
				       password_hash, created_at
				FROM users
				WHERE email = ?
				""";

		try (Connection con = DBConnection.getConnection(); PreparedStatement ps = con.prepareStatement(sql)) {

			ps.setString(1, email);

			try (ResultSet rs = ps.executeQuery()) {

				if (rs.next()) {

					User user = new User();

					user.setUserId(rs.getInt("user_id"));

					user.setFullName(rs.getString("full_name"));

					user.setEmail(rs.getString("email"));

					user.setPasswordHash(rs.getString("password_hash"));

					user.setCreatedAt(rs.getTimestamp("created_at").toLocalDateTime());

					return user;
				}
			}
		}

		return null;
	}
}