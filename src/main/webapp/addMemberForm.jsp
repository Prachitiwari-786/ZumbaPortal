<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="java.util.*, com.example.service.MemberService, com.example.entity.Member,com.example.entity.Batch, com.example.service.BatchService"%>
	<%
    String adminUser = (String) session.getAttribute("adminUser");
    String memberUser = (String) session.getAttribute("memberUser");
    String role = request.getParameter("role");
   
    String backPage = "index.jsp"; // fallback

    if (adminUser != null) {
        backPage = "manageMembers.jsp";
    } else if (memberUser != null) {
        backPage = "userLogin.jsp";
    }
    else if ("user".equals(role)) {
        backPage = "userLogin.jsp";
    }
	%>	
<html>
<link rel="stylesheet" type="text/css" href="css/memberform.css">
<head>
<title>Member Registration</title>
</head>
<body>
	<%
    BatchService batchService = new BatchService();
    List<Batch> batches = batchService.getAllBatches();
%>

	<div class="container">
		<h2>Registration</h2>
		<form action="<%= backPage %>" method="get">
			<input type="submit" value="← Back to Dashboard"
				class="action-btn back-btn" />
		</form>
		<form action="addMember.jsp" method="post">
			<label for="name">Name</label> <input type="text" name="name"
				placeholder="Enter name" required /> <label for="email">Email</label>
			<input type="email" name="email" placeholder="Enter email" required />

			<label for="phone">Phone</label> <input type="text" name="phone"
				placeholder="Enter phone number" required /> <label for="gender">Gender</label>
			<select name="gender" required>
				<option value="">--Select Gender--</option>
				<option value="Female">Female</option>
				<option value="Male">Male</option>
				<option value="Other">Other</option>
			</select> 
			<label for="dob">Date of Birth</label> 
			<input type="date" name="dob" required /> 
				<label for="batchId">Select Batch</label> 
				<select
				name="batchId" required>
				<option value="">--Select Batch--</option>
				<% for (Batch b : batches) { %>
				<option value="<%= b.getBatchId() %>"><%= b.getBatchName() %>
					-
					<%= b.getSchedule() %></option>
				<% } %>
			</select>
			 <input type="submit" value="Register" />
		</form>

	</div>
</body>
<style>
label {
    display: block;
    margin-top: 10px;
    font-weight: bold;
}

select {
    width: 100%;
    padding: 10px;
    margin: 10px 0;
    border: 1px solid #ccc;
    border-radius: 5px;
}

</style>
</html>