<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
if (session != null) {
    try {
        session.invalidate();
    } catch (IllegalStateException e) {
        // Session invalidated
    }
	}    // Redirect back to the login page
    response.sendRedirect("userLogin.jsp");
%>