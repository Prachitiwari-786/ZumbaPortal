package com.example.service;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;

import javax.servlet.http.HttpSession;

import com.example.entity.Member;
import com.example.util.DbUtil;

public class MemberService {
	
	/* INSERT logic */
	public boolean addMember(Member member) throws ClassNotFoundException {
		String sql = "INSERT INTO member (name, email, phone, gender, dob, batch_id) VALUES (?, ?, ?, ?, ?, ?)";

		try (Connection conn = DbUtil.getdbConn(); PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setString(1, member.getName());
			ps.setString(2, member.getEmail());
			ps.setString(3, member.getPhone());
			ps.setString(4, member.getGender());
			ps.setDate(5, Date.valueOf(member.getDob()));
			ps.setInt(6, member.getBatchId());

			return ps.executeUpdate() > 0;

		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}

	public boolean registerMember(Member member) throws ClassNotFoundException, SQLException {
		boolean isRegistered = false;
		String sql = "INSERT INTO member (name, email, phone, gender, dob, batch_id, zumba_id) VALUES (?, ?, ?, ?, ?, ?, ?)";

		try (Connection conn = DbUtil.getdbConn(); PreparedStatement ps = conn.prepareStatement(sql)) {

			ps.setString(1, member.getName());
			ps.setString(2, member.getEmail());
			ps.setString(3, member.getPhone());
			ps.setString(4, member.getGender());
			ps.setDate(5, java.sql.Date.valueOf(member.getDob())); // dob is LocalDate
			ps.setInt(6, member.getBatchId());

			int rows = ps.executeUpdate();
			if (rows > 0) {
				isRegistered = true;
			}

		} catch (SQLException e) {
			e.printStackTrace(); 
		}

		return isRegistered;
	}

	public Member getMemberById(int memberId) throws ClassNotFoundException {
		Member member = null;
		String sql = "SELECT * FROM member WHERE member_id = ?";
		try (Connection conn = DbUtil.getdbConn(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, memberId);
			ResultSet rs = ps.executeQuery();
			if (rs.next()) {
				member = new Member();
				member.setMemberId(rs.getInt("member_id"));
				member.setName(rs.getString("name"));
				member.setEmail(rs.getString("email"));
				member.setPhone(rs.getString("phone"));
				member.setGender(rs.getString("gender"));
				member.setDob(rs.getDate("dob").toLocalDate());
				member.setBatchId(rs.getInt("batch_id"));
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return member;
	}

	/* UPDATE logic */
	public boolean updateMember(Member member) throws ClassNotFoundException {
		String sql = "UPDATE member SET name=?, email=?, phone=?, gender=?, dob=?, batch_id=? WHERE member_id=?";
		try (Connection conn = DbUtil.getdbConn(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, member.getName());
			ps.setString(2, member.getEmail());
			ps.setString(3, member.getPhone());
			ps.setString(4, member.getGender());
			ps.setDate(5, Date.valueOf(member.getDob()));
			ps.setInt(6, member.getBatchId());
			ps.setInt(7, member.getMemberId());
			return ps.executeUpdate() > 0;
		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}

	/* DELETE logic */
	public boolean deleteMember(int memberId) throws ClassNotFoundException {
		String sql = "DELETE FROM member WHERE member_id = ?";
		try (Connection conn = DbUtil.getdbConn(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setInt(1, memberId);
			return ps.executeUpdate() > 0;
		} catch (SQLException e) {
			e.printStackTrace();
			return false;
		}
	}

	public List<Member> getAllMembers() throws ClassNotFoundException {
		List<Member> memberList = new ArrayList<>();
		String sql = "SELECT * FROM member";

		try (Connection conn = DbUtil.getdbConn();
				PreparedStatement ps = conn.prepareStatement(sql);
				ResultSet rs = ps.executeQuery()) {

			while (rs.next()) {
				Member m = new Member();
				m.setMemberId(rs.getInt("member_id"));
				m.setName(rs.getString("name"));
				m.setEmail(rs.getString("email"));
				m.setPhone(rs.getString("phone"));
				m.setGender(rs.getString("gender"));
				m.setDob(rs.getDate("dob").toLocalDate());
				m.setBatchId(rs.getInt("batch_id"));
				memberList.add(m);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return memberList;
	}
	
	public String generateRandomPassword() {
	    String chars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789@#$";
	    StringBuilder sb = new StringBuilder();
	    Random rand = new Random();
	    for (int i = 0; i < 8; i++) {
	        sb.append(chars.charAt(rand.nextInt(chars.length())));
	    }
	    return sb.toString();
	}
	
	public int getLastInsertedMemberId() throws ClassNotFoundException {
	    String sql = "SELECT MAX(member_id) FROM member";
	    try (Connection conn = DbUtil.getdbConn();
	         PreparedStatement ps = conn.prepareStatement(sql);
	         ResultSet rs = ps.executeQuery()) {
	        if (rs.next()) return rs.getInt(1);
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return -1;
	}
	
	public void createUserLogin(int memberId, String email, String password) throws ClassNotFoundException, SQLException {
	    String sql = "INSERT INTO user_login (member_id, email, password) VALUES (?, ?, ?)";
	    try (Connection conn = DbUtil.getdbConn();
	         PreparedStatement ps = conn.prepareStatement(sql)) {
	        ps.setInt(1, memberId);
	        ps.setString(2, email);
	        ps.setString(3, password);
	        ps.executeUpdate();
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	}
	
	public boolean validateUser(String email, String password,  HttpSession session) throws ClassNotFoundException {
	    String sql = "SELECT * FROM user_login WHERE email = ? AND password = ?";
	    try (Connection conn = DbUtil.getdbConn();
	         PreparedStatement ps = conn.prepareStatement(sql)) {
	        ps.setString(1, email);
	        ps.setString(2, password);
	        ResultSet rs = ps.executeQuery();
	        if (rs.next()) {
	            int memberId = rs.getInt("member_id");
	            // Store user info in session
	            session.setAttribute("memberUser", email);
	            session.setAttribute("memberId", memberId);
	            return true;
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return false;
	}

}
