<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="java.util.*"%>
<%
    String adminUser = (String) session.getAttribute("adminUser");
    if (adminUser == null) {
        response.sendRedirect("adminLogin.jsp");
        return;
    }
%>
<html>
<head>
<title>Zumba Admin Portal</title>
<link rel="stylesheet" type="text/css" href="css/admindashboard.css">
</head>
<body>
	<div class="container">
		<div class="tabs">
			<a href="manageBatches.jsp">Batches</a> 
			<a href="manageMembers.jsp">Members</a>
			<a href="logout.jsp" style="background-color: #dc3545;">Logout</a>
		</div>

		<div class="welcome">
			Welcome to Zumba Admin Portal<br /> <strong><%= adminUser %></strong>
		</div>
	</div>

</body>
</html>