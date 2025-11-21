<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.example.service.BatchService, com.example.entity.Batch" %>
<%
    String batchIdStr = request.getParameter("batchId");
    int batchId = Integer.parseInt(batchIdStr);

    BatchService service = new BatchService();
    Batch batch = service.getBatchById(batchId);
%>
<html>
<head><title>Edit Batch</title></head>
<link rel="stylesheet" type="text/css" href="css/editbatch.css">
<body>
    <div class="container">
    
        <div style="margin-bottom: 20px;">
			<a href="manageBatches.jsp"
				style="text-decoration: none; padding: 10px 20px; background-color: #6c757d; color: white; border-radius: 5px;">←
				Back to Manage Batches
			</a>
		</div>

        <h2>Edit Batch</h2>

        <div class="form">
            <form action="updateBatch.jsp" method="post">
                <input type="hidden" name="batchId" value="<%= batch.getBatchId() %>" />

                <label for="batchName">Batch Name:</label>
                <input type="text" id="batchName" name="batchName" value="<%= batch.getBatchName() %>" required />

                <label for="schedule">Schedule:</label>
                <input type="text" id="schedule" name="schedule" value="<%= batch.getSchedule() %>" required />

                <label for="trainerName">Trainer Name:</label>
                <input type="text" id="trainerName" name="trainerName" value="<%= batch.getTrainerName() %>" required />

                <input type="submit" value="Update Batch" class="action-btn edit-btn" />
            </form>
        </div>
    </div>
</body>
</html>
