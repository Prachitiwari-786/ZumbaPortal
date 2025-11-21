<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.example.service.BatchService" %>
<%
    int batchId = Integer.parseInt(request.getParameter("batchId"));
    BatchService service = new BatchService();
    boolean deleted = service.deleteBatch(batchId);

    if (deleted) {
    	session.setAttribute("message", "Batch deleted successfully!");
    } else {
    	session.setAttribute("message", "Failed to delete batch. Please try again.");
    }
    response.sendRedirect("manageBatches.jsp");
%>
<link rel="stylesheet" type="text/css" href="style.css">