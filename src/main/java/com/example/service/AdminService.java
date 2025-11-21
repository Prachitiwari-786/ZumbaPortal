package com.example.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import com.example.util.DbUtil;

public class AdminService {

	public boolean validateAdmin(String username, String password) throws ClassNotFoundException, SQLException {
		String sql = "SELECT * FROM admin WHERE username=? AND password=?";
		try (Connection con = DbUtil.getdbConn(); PreparedStatement ps = con.prepareStatement(sql)) {
			ps.setString(1, username);
			ps.setString(2, password);
			ResultSet rs = ps.executeQuery();
			return rs.next();
		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}
}
