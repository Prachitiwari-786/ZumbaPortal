<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.time.LocalDate, com.example.entity.Member, com.example.service.MemberService" %>
<%
    int memberId = Integer.parseInt(request.getParameter("memberId"));
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String gender = request.getParameter("gender");
    LocalDate dob = LocalDate.parse(request.getParameter("dob"));
    int batchId = Integer.parseInt(request.getParameter("batchId"));
    String zumbaId = request.getParameter("zumbaId");

    Member member = new Member(memberId, name, email, phone, gender, dob, batchId);
    MemberService service = new MemberService();
    boolean updated = service.updateMember(member);

    if (updated) {
    	session.setAttribute("message", "Member updated successfully!");
		} else {
    session.setAttribute("message", "Failed to update member. Please try again.");
}
        response.sendRedirect("manageMembers.jsp");
%>
<link rel="stylesheet" type="text/css" href="style.css">