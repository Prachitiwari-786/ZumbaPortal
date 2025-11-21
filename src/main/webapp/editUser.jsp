<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.service.MemberService, com.example.entity.Member,
                 com.example.service.BatchService, com.example.entity.Batch" %>

<%
    int memberId = Integer.parseInt(request.getParameter("memberId"));
    MemberService service = new MemberService();
    Member member = service.getMemberById(memberId);

    BatchService batchService = new BatchService();
    Batch batch = batchService.getBatchById(member.getBatchId());
%>

<html>
<head>
    <title>Edit Profile</title>
    <link rel="stylesheet" type="text/css" href="css/user.css">
</head>
<body>
    <div class="container">
        <h2>Edit Your Profile</h2>
        <form action="updateUser.jsp" method="post">
            <input type="hidden" name="memberId" value="<%= member.getMemberId() %>" />

            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<%= member.getName() %>" required />

            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<%= member.getEmail() %>" required />

            <label for="phone">Phone:</label>
            <input type="text" id="phone" name="phone" value="<%= member.getPhone() %>" required />

            <label for="dob">DOB:</label>
            <input type="date" id="dob" name="dob" value="<%= member.getDob() %>" required />

            <!-- ✅ Show batch but make it read-only -->
            <label for="batch">Batch:</label>
            <input type="text" id="batch" value="<%= batch.getBatchName() %> - <%= batch.getSchedule() %>" readonly />

            <!-- Hidden field to preserve batchId for update -->
            <input type="hidden" name="batchId" value="<%= member.getBatchId() %>" />

            <input type="submit" value="Update Profile" class="action-btn edit-btn" />
        </form>
    </div>
</body>
</html>