<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="java.util.*, com.example.service.BatchService,com.example.entity.Batch"%>
<%
    String message = (String) session.getAttribute("message");
    if(message != null) {
%>
    <div class="<%= message.contains("✅") ? "success-message" : "error-message" %>">
    <%= message %>
	</div>
<%    
// Clear the message 
        session.removeAttribute("message");
    }
%>

<%
String adminUser = (String) session.getAttribute("adminUser");
if (adminUser == null) {
	response.sendRedirect("adminLogin.jsp");
	return;
}
BatchService batchservice = new BatchService();
List<Batch> batches = batchservice.getAllBatches();
%>
<html>
<head>
<title>Manage Batches</title>
<link rel="stylesheet" type="text/css" href="css/managebatches.css">
</head>
<body>
	<div class="container">
		<div style="margin-bottom: 20px;">
			<a href="adminDashboard.jsp"
				style="text-decoration: none; padding: 10px 20px; background-color: #6c757d; color: white; border-radius: 5px;">←
				Back to Dashboard</a>
		</div>
		<h2>Manage Batches</h2>

		 <form action="addBatch.jsp">
			<input type="submit" value="Add Batch">
		</form>

		<!-- Batch List -->
		<table>
			<tr>
				<th>ID</th>
				<th>Batch Name</th>
				<th>Schedule</th>
				<th>Trainer</th>
				<th>Actions</th>
			</tr>
			<%
			if (batches != null && !batches.isEmpty()) {
				for (Batch b : batches) {
			%>

			<tr>
				<td><%=b.getBatchId()%></td>
				<td><%=b.getBatchName()%></td>
				<td><%=b.getSchedule()%></td>
				<td><%=b.getTrainerName()%></td>
				<td>
					<form action="editBatch.jsp" method="post" style="display: inline;">
						<input type="hidden" name="batchId" value="<%=b.getBatchId()%>" />
						<input type="submit" value="Edit" class="edit-btn" />
					</form>
					<form action="deleteBatch.jsp" method="post"
						style="display: inline;">
						<input type="hidden" name="batchId" value="<%=b.getBatchId()%>" />
						<input type="submit" value="Delete" class="delete-btn" />
					</form>
				</td>
			</tr>
			<%
			}
			} else {
			%>
			<tr>
				<td colspan="5">No batches found.</td>
			</tr>
			<%
			}
			%>
		</table>
	</div>

</body>
</html>