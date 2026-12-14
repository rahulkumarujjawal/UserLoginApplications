
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Forgot Password</title>

<style>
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
	width: 380px;
	padding: 35px;
	background: white;
	border-radius: 12px;
	text-align: center;
	box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
}

h2 {
	color: #243b55;
}

p {
	color: #666;
	line-height: 1.5;
}

input {
	width: 100%;
	padding: 12px;
	margin: 15px 0;
	box-sizing: border-box;
	border: 1px solid #ccc;
	border-radius: 6px;
	outline: none;
}

input:focus {
	border-color: #243b55;
}

button {
	width: 100%;
	padding: 12px;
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

a {
	display: block;
	margin-top: 20px;
	color: #243b55;
	text-decoration: none;
}

a:hover {
	text-decoration: underline;
}

.message {
	color: green;
	font-size: 14px;
}

.error {
	color: red;
	font-size: 14px;
}

.reset-link {
	display: inline-block;
	margin-top: 12px;
	padding: 10px 15px;
	background: #e8f0fe;
	border-radius: 6px;
	color: #243b55;
}
</style>
</head>

<body>

	<div class="container">

		<h2>Forgot Password?</h2>

		<p>Enter your registered email address to reset your password.</p>

		<form action="${pageContext.request.contextPath}/forgot-password"
			method="post">

			<input type="email" name="email" placeholder="Enter Registered Email"
				required>

			<button type="submit">Reset Password</button>

		</form>

		<%-- Success message --%>
		<p class="message">${message}</p>

		<%-- Error message --%>
		<p class="error">${error}</p>

		<%-- Local testing reset link --%>
		<c:if test="${not empty resetLink}">
			<a class="reset-link"
				href="${pageContext.request.contextPath}${resetLink}"> Open
				Reset Password Page </a>
		</c:if>

		<a href="${pageContext.request.contextPath}/login"> Back to Login
		</a>

	</div>

</body>
</html>
