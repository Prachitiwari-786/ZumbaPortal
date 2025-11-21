<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.service.MemberService, com.example.entity.Member,
                 com.example.service.BatchService, com.example.entity.Batch" %>

<%
    // Get session values
    String email = (String) session.getAttribute("memberUser");
    Integer memberId = (Integer) session.getAttribute("memberId");

    if (email == null || memberId == null) {
        response.sendRedirect("userLogin.jsp");
        return;
    }

    // Fetch member details
    MemberService memberService = new MemberService();
    Member member = memberService.getMemberById(memberId);

    // Fetch batch details
    BatchService batchService = new BatchService();
    Batch batch = batchService.getBatchById(member.getBatchId());

    String name = member.getName();
    String batchName = batch.getBatchName() + " - " + batch.getSchedule();

    // Get feedback message from session
    String message = (String) session.getAttribute("message");
    if (message != null) {
        session.removeAttribute("message"); // clear after showing
    }
%>

<!DOCTYPE html>
<html>
<head>
    <title>User Dashboard</title>
    <link rel="stylesheet" type="text/css" href="style.css">
    <style>
        .message {
            margin: 15px auto;
            padding: 10px;
            max-width: 500px;
            border-radius: 5px;
            text-align: center;
            font-weight: bold;
        }
        .success { background-color: #d4edda; color: #155724; }
        .error { background-color: #f8d7da; color: #721c24; }
    </style>
</head>
<body>
    <div class="container">
        <h2>Welcome, <%= name %>!</h2>
        <p>Your Member ID: <%= memberId %></p>
        <p>Your Email: <%= email %></p>
        <p>Your Batch: <%= batchName %></p>

        <!-- Show feedback message -->
        <% if (message != null) { %>
            <div class="message <%= message.startsWith("✅") ? "success" : "error" %>">
                <%= message %>
            </div>
        <% } %>

        <hr>
        <a href="userLogout.jsp" style="text-decoration:none; padding:10px 20px; background-color:#dc3545; color:white; border-radius:5px;">Logout</a>
    </div>

    <div style="margin-top: 20px;">
        <a href="editUser.jsp?memberId=<%= memberId %>" class="action-btn edit-btn">Edit Profile</a>
    </div>
</body>
</html>