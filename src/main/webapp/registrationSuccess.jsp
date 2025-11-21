<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Registration Success</title>
</head>
<link rel="stylesheet" type="text/css" href="style.css">
<body>
    <h2>Successfully registered!</h2>
    <p>This is your Zumba ID as acknowledgment:</p>
    <h3><%= request.getAttribute("zumbaId") %></h3>
</body>
</html>