<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.example.service.BatchService, com.example.entity.Batch" %>
<%
    int batchId = Integer.parseInt(request.getParameter("batchId"));
    String batchName = request.getParameter("batchName");
    String schedule = request.getParameter("schedule");
    String trainerName = request.getParameter("trainerName");

    Batch batch = new Batch(batchId, batchName, schedule, trainerName);
    BatchService service = new BatchService();
    boolean updated = service.updateBatch(batch);

    if (updated) {
    	session.setAttribute("message", "Batch updated successfully!");
    } else {
    	session.setAttribute("message", "Failed to update batch. Please try again.");
    }
	response.sendRedirect("manageBatches.jsp");
%>
<link rel="stylesheet" type="text/css" href="style.css">