<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<title>User Login</title>
<link rel="stylesheet" type="text/css" href="css/login.css">
</head>
<body>
	<div class="container">
		<h2>User Login</h2>
		<div style="margin-bottom: 20px;">
			<a href="index.jsp"
				style="text-decoration: none; padding: 10px 20px; background-color: #6c757d; color: white; border-radius: 5px;">←Back
				to Zumba Portal</a>
		</div>
		<div class="login-form">
			<form action="login.jsp" method="post">
				<input type="hidden" name="role" value="user" /> <label
					for="username">Username:</label> <input type="text" id="username"
					name="username" required /> <label for="password">Password:</label>
				<input type="password" id="password" name="password" required /> <input
					type="submit" value="Login" class="action-btn login-btn" />
			</form>
			<hr>
		</div>

		<p>
			New user? <a href="addMemberForm.jsp?role=user">Click here to
				register</a>
		</p>
	</div>
</body>
</html>