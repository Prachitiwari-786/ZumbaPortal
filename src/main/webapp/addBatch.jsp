<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="com.example.entity.Batch, com.example.service.BatchService"%>
<%
    String batchName = request.getParameter("batchName");
    String schedule = request.getParameter("schedule");
    String trainerName = request.getParameter("trainerName");
    if(batchName != null && schedule != null && trainerName != null) {
    Batch batch = new Batch();
    batch.setBatchName(batchName);
    batch.setSchedule(schedule);
    batch.setTrainerName(trainerName);

    BatchService batchservice = new BatchService();
    batchservice.addBatch(batch);

	 // Store success message in session
    session.setAttribute("message", "Batch successfully added!");

    // Redirect back to manageBatches.jsp
    response.sendRedirect("manageBatches.jsp");
    return; 
   }

%>
<link rel="stylesheet" type="text/css" href="css/addbatch.css">
<div style="margin-bottom: 20px;">
	<a href="manageBatches.jsp"
		style="text-decoration: none; padding: 10px 20px; background-color: #6c757d; color: white; border-radius: 5px;">←
		Back to Manage Batches</a>
</div>
<div class="form-section">
	<form action="addBatch.jsp" method="post">
		<input type="text" name="batchName" placeholder="Batch Name" required />
		<input type="text" name="schedule"
			placeholder="Schedule (e.g., Mon-Wed 6PM)" required /> <input
			type="text" name="trainerName" placeholder="Trainer Name" required />
		<input type="submit" value="Add Batch" />
	</form>
</div>

