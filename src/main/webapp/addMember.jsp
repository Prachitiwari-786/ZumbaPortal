<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.time.LocalDate,com.example.service.BatchService, com.example.entity.Member, com.example.service.MemberService, com.example.entity.Batch,java.util.*" %>
<%
    BatchService batchService = new BatchService();
    List<Batch> batches = batchService.getAllBatches();
%>
	<%
    String adminUser = (String) session.getAttribute("adminUser");
    String memberUser = (String) session.getAttribute("memberUser");
    String role = request.getParameter("role");
   
    String backPage = "index.jsp"; 

    if (adminUser != null) {
        backPage = "manageMembers.jsp";
    } else if (memberUser != null) {
        backPage = "userLogin.jsp";
    }
    else if ("user".equals(role)) {
        backPage = "userLogin.jsp";
    }
	%>	
<%
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String gender = request.getParameter("gender");
    LocalDate dob = LocalDate.parse(request.getParameter("dob"));
    int batchId = Integer.parseInt(request.getParameter("batchId"));
    MemberService service = new MemberService();

    Member member = new Member(name, email, phone, gender, dob, batchId);
    boolean added = service.addMember(member);

    if (added) {
    	int memberId = service.getLastInsertedMemberId();
        String password = service.generateRandomPassword();
        service.createUserLogin(memberId, email, password);
%>
<html>
<head><title>Registration Success</title></head>
<link rel="stylesheet" type="text/css" href="style.css">
<body>
    <h2>Successfully Registered!</h2>
    <p>This is the Zumba ID as the ack: <strong><%= memberId %></strong></p>
    <p>Your login email: <strong><%= email %></strong></p>
    <p>Your auto-generated password: <strong><%= password %></strong></p>
    <form action="<%= backPage %>" method="get">
			<input type="submit" value="← Back to backPage"
				class="action-btn back-btn" />
	</form>
</body>
</html>
<%
    } else {
        out.println("<p style='color:red;'>Failed to register member. Please try again.</p>");
    }
%>
