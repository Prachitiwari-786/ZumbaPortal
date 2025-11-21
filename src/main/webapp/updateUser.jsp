<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="com.example.service.MemberService, com.example.entity.Member" %>
<%@ page import="java.time.LocalDate" %>

<%
    int memberId = Integer.parseInt(request.getParameter("memberId"));
    String name = request.getParameter("name");
    String email = request.getParameter("email");
    String phone = request.getParameter("phone");
    String dobStr = request.getParameter("dob");
    int batchId = Integer.parseInt(request.getParameter("batchId"));
    
    //Convert to LocalDate 
    LocalDate dob = null;
    if (dobStr != null && !dobStr.isEmpty()) {
        dob = LocalDate.parse(dobStr); // expects yyyy-MM-dd format
    }

    MemberService service = new MemberService();
    Member member = new Member();
    member.setMemberId(memberId);
    member.setName(name);
    member.setEmail(email);
    member.setPhone(phone);
    member.setDob(dob); 
    member.setBatchId(batchId);

    boolean updated = service.updateMember(member);

    if (updated) {
        session.setAttribute("message", "Profile updated successfully!");
    } else {
        session.setAttribute("message", "Failed to update profile.");
    }

    response.sendRedirect("userDashboard.jsp");
%>