<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>

<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>User Registration</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: Arial, sans-serif;
	min-height: 100vh;
	background: #080810;
	display: flex;
	justify-content: center;
	align-items: center;
	overflow-x: hidden;
	padding: 30px;
}

.background-circle {
	position: fixed;
	width: 350px;
	height: 350px;
	border-radius: 50%;
	filter: blur(100px);
	opacity: 0.7;
	z-index: 0;
	pointer-events: none;
}

.circle-one {
	background: #6d28d9;
	top: -100px;
	left: -100px;
}

.circle-two {
	background: #2563eb;
	bottom: -100px;
	right: -100px;
}

.container {
	position: relative;
	z-index: 1;
	width: 100%;
	max-width: 480px;
	padding: 40px;
	background: rgba(255, 255, 255, 0.06);
	border: 1px solid rgba(255, 255, 255, 0.15);
	border-radius: 22px;
	backdrop-filter: blur(20px);
	box-shadow: 0 20px 60px rgba(0, 0, 0, 0.5);
}

.logo {
	text-align: center;
	font-size: 35px;
	margin-bottom: 12px;
}

h1 {
	color: white;
	text-align: center;
	font-size: 28px;
	margin-bottom: 10px;
}

.subtitle {
	color: #a1a1aa;
	text-align: center;
	font-size: 14px;
	margin-bottom: 30px;
}

.form-group {
	margin-bottom: 20px;
}

label {
	display: block;
	color: #e4e4e7;
	margin-bottom: 9px;
	font-size: 14px;
}

input {
	width: 100%;
	padding: 15px;
	background: rgba(0, 0, 0, 0.35);
	border: 1px solid #3f3f52;
	border-radius: 10px;
	color: white;
	font-size: 14px;
	outline: none;
	transition: 0.3s;
}

input::placeholder {
	color: #71717a;
}

input:focus {
	border-color: #8b5cf6;
	box-shadow: 0 0 12px rgba(139, 92, 246, 0.3);
}

button {
	width: 100%;
	padding: 15px;
	margin-top: 10px;
	background: linear-gradient(90deg, #7c3aed, #2563eb);
	border: none;
	border-radius: 10px;
	color: white;
	font-size: 16px;
	font-weight: bold;
	cursor: pointer;
	transition: 0.3s;
}

button:hover {
	transform: translateY(-2px);
	box-shadow: 0 8px 25px rgba(99, 102, 241, 0.4);
}

.error {
	color: #f87171;
	text-align: center;
	margin-bottom: 15px;
	font-size: 14px;
}

.login-link {
	color: #a1a1aa;
	text-align: center;
	margin-top: 25px;
	font-size: 14px;
}

.login-link a {
	color: #a78bfa;
	text-decoration: none;
	font-weight: bold;
}

.login-link a:hover {
	text-decoration: underline;
}

.footer {
	text-align: center;
	color: #71717a;
	margin-top: 25px;
	font-size: 12px;
}

@media ( max-width : 600px) {
	body {
		padding: 15px;
	}
	.container {
		padding: 28px 22px;
	}
	h1 {
		font-size: 24px;
	}
}
</style>
</head>

<body>

	<div class="background-circle circle-one"></div>
	<div class="background-circle circle-two"></div>

	<div class="container">

		<div class="logo">🚀</div>

		<h1>Create Account</h1>

		<p class="subtitle">Join us today! Create your account to get
			started.</p>

		<p class="error">${error}</p>

		<form action="${pageContext.request.contextPath}/register"
			method="post">

			<div class="form-group">
				<label for="fullName">Full Name</label> <input type="text"
					id="fullName" name="fullName" placeholder="Enter your full name"
					maxlength="100" autocomplete="name" required>
			</div>

			<div class="form-group">
				<label for="email">Email Address</label> <input type="email"
					id="email" name="email" placeholder="Enter your email address"
					maxlength="150" autocomplete="email" required>
			</div>

			<div class="form-group">
				<label for="mobile">Mobile Number</label> <input type="tel"
					id="mobile" name="mobile" placeholder="Enter your mobile number"
					maxlength="15" autocomplete="tel">
			</div>

			<button type="submit">Create My Account →</button>

		</form>

		<div class="login-link">
			Already have an account? <a
				href="${pageContext.request.contextPath}/login"> Sign In </a>
		</div>

		<div class="footer">© 2026 User Registration Application</div>

	</div>

</body>
</html>
