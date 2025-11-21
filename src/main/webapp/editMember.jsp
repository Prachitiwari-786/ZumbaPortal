<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.service.MemberService, com.example.entity.Member,
                 com.example.service.BatchService, com.example.entity.Batch,
                 java.util.List" %>

<%
    int memberId = Integer.parseInt(request.getParameter("memberId"));
    MemberService memberService = new MemberService();
    Member member = memberService.getMemberById(memberId);

    BatchService batchService = new BatchService();
    List<Batch> batchList = batchService.getAllBatches();
%>

<html>
<head>
    <title>Edit Member</title>
    <link rel="stylesheet" type="text/css" href="css/editmember.css">
</head>
<body>
    <div class="container">
         <div style="margin-bottom: 20px;">
			<a href="manageMembers.jsp"
				style="text-decoration: none; padding: 10px 20px; background-color: #6c757d; color: white; border-radius: 5px;">←
				Back to Manage Members
			</a>
		</div>
        <h2>Edit Member</h2>

        <div class="form">
            <form action="updateMember.jsp" method="post">
                <input type="hidden" name="memberId" value="<%= member.getMemberId() %>" />

                <label for="name">Name:</label>
                <input type="text" id="name" name="name" value="<%= member.getName() %>" required />

                <label for="email">Email:</label>
                <input type="email" id="email" name="email" value="<%= member.getEmail() %>" required />

                <label for="phone">Phone:</label>
                <input type="text" id="phone" name="phone" value="<%= member.getPhone() %>" required />

                <label for="gender">Gender:</label>
                <input type="text" id="gender" name="gender" value="<%= member.getGender() %>" required />

                <label for="dob">DOB:</label>
                <input type="date" id="dob" name="dob" value="<%= member.getDob() %>" required />

                <label for="batchId">Batch:</label>
                <select name="batchId" id="batchId" required>
                    <% for(Batch b : batchList) { %>
                        <option value="<%= b.getBatchId() %>" <%= (b.getBatchId() == member.getBatchId()) ? "selected" : "" %>>
                            <%= b.getBatchName() %> - <%= b.getSchedule() %>
                        </option>
                    <% } %>
                </select>

                <input type="submit" value="Update Member" class="action-btn edit-btn" />
            </form>
        </div>
    </div>
</body>
</html>