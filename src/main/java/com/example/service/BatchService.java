package com.example.service;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.example.entity.Batch;
import com.example.util.DbUtil;

public class BatchService {
	
	/* INSERT logic */
	public void addBatch(Batch batch) throws ClassNotFoundException, SQLException {
		String sql = "INSERT INTO batch (batch_name, schedule, trainer_name) VALUES (?, ?, ?)";
		try (Connection conn = DbUtil.getdbConn(); PreparedStatement ps = conn.prepareStatement(sql)) {
			ps.setString(1, batch.getBatchName());
			ps.setString(2, batch.getSchedule());
			ps.setString(3, batch.getTrainerName());
			ps.executeUpdate();
		} catch (SQLException e) {
			e.printStackTrace();
		}

	}

	/* UPDATE logic */ 
	public boolean updateBatch(Batch batch) throws ClassNotFoundException {
		String sql = "UPDATE batch SET batch_name = ?, schedule = ?, trainer_name = ? WHERE batch_id = ?";
	    try (Connection conn = DbUtil.getdbConn();
	         PreparedStatement ps = conn.prepareStatement(sql)) {
	        ps.setString(1, batch.getBatchName());
	        ps.setString(2, batch.getSchedule());
	        ps.setString(3, batch.getTrainerName());
	        ps.setInt(4, batch.getBatchId());
	        return ps.executeUpdate() > 0;
	    } catch (SQLException e) {
	        e.printStackTrace();
	        return false;
	    }
	
	}
	/* Delete logic */ 
	public boolean deleteBatch(int batchId) throws ClassNotFoundException {
	    String sql = "DELETE FROM batch WHERE batch_id = ?";
	    try (Connection conn = DbUtil.getdbConn();
	         PreparedStatement ps = conn.prepareStatement(sql)) {
	        ps.setInt(1, batchId);
	        return ps.executeUpdate() > 0;
	    } catch (SQLException e) {
	        e.printStackTrace();
	        return false;
	    }
 }

	/* Retrive Batch Details logic */
	public List<Batch> getAllBatches() throws ClassNotFoundException , SQLException{
	    List<Batch> batchList = new ArrayList<>();
	    String sql = "SELECT * FROM batch";

	    try (Connection conn = DbUtil.getdbConn();
	         PreparedStatement ps = conn.prepareStatement(sql);
	         ResultSet rs = ps.executeQuery()) {

	        while (rs.next()) {
	            Batch b = new Batch();
	            b.setBatchId(rs.getInt("batch_id"));
	            b.setBatchName(rs.getString("batch_name"));
	            b.setSchedule(rs.getString("schedule"));
	            b.setTrainerName(rs.getString("trainer_name"));
	            batchList.add(b);
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return batchList; // Never return null
	}
	
	/*Get Batch by ID*/
	public Batch getBatchById(int batchId) throws ClassNotFoundException {
	    Batch batch = null;
	    String sql = "SELECT * FROM batch WHERE batch_id = ?";
	    try (Connection conn = DbUtil.getdbConn();
	         PreparedStatement ps = conn.prepareStatement(sql)) {
	        ps.setInt(1, batchId);
	        ResultSet rs = ps.executeQuery();
	        if (rs.next()) {
	            batch = new Batch();
	            batch.setBatchId(rs.getInt("batch_id"));
	            batch.setBatchName(rs.getString("batch_name"));
	            batch.setSchedule(rs.getString("schedule"));
	            batch.setTrainerName(rs.getString("trainer_name"));
	        }
	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	    return batch;
	}



}
