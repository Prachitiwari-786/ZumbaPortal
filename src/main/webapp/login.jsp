<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, com.example.util.DbUtil, com.example.service.AdminService, com.example.service.MemberService" %>
<%
    String role = request.getParameter("role");
    String username = request.getParameter("username");
    String password = request.getParameter("password");

    boolean isValid = false;

    if ("admin".equals(role)) {
    	AdminService service = new AdminService();
        isValid = service.validateAdmin(username, password);
        if (isValid) {
            session.setAttribute("adminUser", username);
            response.sendRedirect("adminDashboard.jsp");
        } else {
            out.println("Invalid Admin Credentials");
        }
    } else if ("user".equals(role)) {
        MemberService memberservice = new MemberService();
        isValid = memberservice.validateUser(username, password, session);
        if (isValid) {
            session.setAttribute("memberUser", username);
            response.sendRedirect("userDashboard.jsp");
        } else {
            out.println("Invalid User Credentials");
        }
    }
%>
<link rel="stylesheet" type="text/css" href="style.css">