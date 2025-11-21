package com.example.entity;

public class Batch {
	
	
	public Batch() {
		super();
	}

	public int getBatchId() {
		return batchId;
	}

	public void setBatchId(int batchId) {
		this.batchId = batchId;
	}

	public String getBatchName() {
		return batchName;
	}

	public void setBatchName(String batchName) {
		this.batchName = batchName;
	}

	public String getSchedule() {
		return schedule;
	}

	public void setSchedule(String schedule) {
		this.schedule = schedule;
	}

	public String getTrainerName() {
		return trainerName;
	}

	public void setTrainerName(String trainerName) {
		this.trainerName = trainerName;
	}

	public Batch(int batchId, String batchName, String schedule, String trainerName) {
		super();
		this.batchId = batchId;
		this.batchName = batchName;
		this.schedule = schedule;
		this.trainerName = trainerName;
	}

	private int batchId;
	private String batchName;
	private String schedule;
	private String trainerName;
	// Getters and setters

}
