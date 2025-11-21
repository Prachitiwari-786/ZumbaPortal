package com.example.entity;

import java.time.LocalDate;
import java.util.Date;

public class Member {
	
	private int memberId; //Unique identifier
	private String name;
	private String email;
	private String phone;
	private String gender;
	private LocalDate dob;
	private int batchId; 

	public Member(int memberId, String name, String email, String phone, String gender, LocalDate dob, int batchId) {
		this.memberId = memberId;
		this.name = name;
		this.email = email;
		this.phone = phone;
		this.gender = gender;
		this.dob = dob;
		this.batchId = batchId;
	}

	public Member() {
		// Default constructor required for manual field setting
	}

	public Member(String name, String email, String phone, String gender, LocalDate dob, int batchId) {
		this.name = name;
		this.email = email;
		this.phone = phone;
		this.gender = gender;
		this.dob = dob;
		this.batchId = batchId;
	}

	public LocalDate getDob() {
		return dob;
	}

	public void setDob(LocalDate dob) {
		this.dob = dob;
	}

	public String getGender() {
		return gender;
	}

	public void setGender(String gender) {
		this.gender = gender;
	}

	public int getMemberId() {
		return memberId;
	}

	public void setMemberId(int memberId) {
		this.memberId = memberId;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public int getBatchId() {
		return batchId;
	}

	public void setBatchId(int batchId) {
		this.batchId = batchId;
	}

}
