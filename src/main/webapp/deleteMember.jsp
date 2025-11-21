<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@ page import="com.example.service.MemberService" %>
<%
    int memberId = Integer.parseInt(request.getParameter("memberId"));
    MemberService service = new MemberService();
    boolean deleted = service.deleteMember(memberId);

    if (deleted) {
    	session.setAttribute("message", "Member deleted successfully!");
    } else {
        session.setAttribute("message", "Failed to delete member. Please try again.");
    }
    response.sendRedirect("manageMembers.jsp");

%>
<link rel="stylesheet" type="text/css" href="style.css">