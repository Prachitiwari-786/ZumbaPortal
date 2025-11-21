<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="java.util.*, com.example.service.MemberService, com.example.entity.Member"%>
<%
String adminUser = (String) session.getAttribute("adminUser");
String memberUser = (String) session.getAttribute("memberUser");
String dashboardPage = "index.jsp"; // default fallback
List<Member> members = null;

if (adminUser != null) {
	dashboardPage = "manageMembers.jsp";
	MemberService memberService = new MemberService();
    members = memberService.getAllMembers();
} else if (memberUser != null) {
	dashboardPage = "userDashboard.jsp";
}
%>
<%
    String message = (String) session.getAttribute("message");
    if(message != null) {
%>
    <div class="<%= message.contains("✅") ? "success-message" : "error-message" %>">
        <%= message %>
    </div>
<%
        session.removeAttribute("message");
    }
%>


<html>
<head>
<title>Manage Members</title>
</head>
<link rel="stylesheet" type="text/css" href="css/managemember.css">
<body>
	<div class="container">
		<form action="adminDashboard.jsp" method="get">
			<input type="submit" value="← Back to Dashboard"
				class="action-btn back-btn" />
		</form>


		<h2>Manage Members</h2>

		<form action="addMemberForm.jsp">
			<input type="submit" value="Add Member">
		</form>

		<table>
			<tr>
				<th>ID</th>
				<th>Name</th>
				<th>Email</th>
				<th>Phone</th>
				<th>Gender</th>
				<th>DOB</th>
				<th>Batch</th>
				<th>Actions</th>
			</tr>
			<%
			if (members != null && !members.isEmpty()) {
				for (Member m : members) {
			%>
			<tr>
				<td><%=m.getMemberId()%></td>
				<td><%=m.getName()%></td>
				<td><%=m.getEmail()%></td>
				<td><%=m.getPhone()%></td>
				<td><%=m.getGender()%></td>
				<td><%=m.getDob()%></td>
				<td><%=m.getBatchId()%></td>
				<td>
					<form action="editMember.jsp" method="post"
						style="display: inline;">
						<input type="hidden" name="memberId"
							value="<%=m.getMemberId()%>" /> <input type="submit"
							value="Edit" class="action-btn edit-btn" />
					</form>
					<form action="deleteMember.jsp" method="post"
						style="display: inline;">
						<input type="hidden" name="memberId"
							value="<%=m.getMemberId()%>" /> <input type="submit"
							value="Delete" class="action-btn delete-btn" />
					</form>
				</td>
			</tr>
			<%
			}
			} else {
			%>
			<tr>
				<td colspan="9">No members found.</td>
			</tr>
			<%
			}
			%>
		</table>
	</div>
</body>
</html>