
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Reset Password</title>

<style>
* {
	box-sizing: border-box;
}

body {
	margin: 0;
	font-family: Arial, sans-serif;
	background: linear-gradient(135deg, #141e30, #243b55);
	min-height: 100vh;
	display: flex;
	justify-content: center;
	align-items: center;
}

.container {
	width: 400px;
	padding: 35px;
	background: white;
	border-radius: 12px;
	text-align: center;
	box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
}

h2 {
	color: #243b55;
	margin-bottom: 10px;
}

p {
	color: #666;
	line-height: 1.5;
}

input {
	width: 100%;
	padding: 13px;
	margin: 12px 0;
	border: 1px solid #ccc;
	border-radius: 6px;
	outline: none;
	font-size: 14px;
}

input:focus {
	border-color: #243b55;
}

button {
	width: 100%;
	padding: 13px;
	margin-top: 12px;
	background: #243b55;
	color: white;
	border: none;
	border-radius: 6px;
	cursor: pointer;
	font-size: 15px;
}

button:hover {
	background: #141e30;
}

.error {
	color: red;
	font-size: 14px;
}

.message {
	color: green;
	font-size: 14px;
}

a {
	display: block;
	margin-top: 20px;
	color: #243b55;
	text-decoration: none;
}

a:hover {
	text-decoration: underline;
}
</style>

</head>

<body>

	<div class="container">

		<h2>Reset Password</h2>

		<p>Enter your new password below. Make sure both passwords match.
		</p>

		<form action="${pageContext.request.contextPath}/reset-password"
			method="post">

			<!-- Reset token received from URL -->
			<input type="hidden" name="token" value="${token}">

			<!-- New Password -->
			<input type="password" name="newPassword"
				placeholder="Enter New Password" minlength="8" required>

			<!-- Confirm Password -->
			<input type="password" name="confirmPassword"
				placeholder="Confirm New Password" minlength="8" required>

			<button type="submit">Update Password</button>

		</form>

		<p class="error">${error}</p>

		<p class="message">${message}</p>

		<a href="${pageContext.request.contextPath}/login"> Back to Login
		</a>

	</div>

</body>
</html>
