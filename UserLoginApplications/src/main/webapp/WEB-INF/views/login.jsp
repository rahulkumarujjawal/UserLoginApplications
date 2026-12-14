
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>VinoVault | Login</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	min-height: 100vh;
	/* Full Screen Friendship Background Image */
	background: linear-gradient(rgba(10, 5, 20, 0.55), rgba(10, 5, 20, 0.78)),
		url("https://images.unsplash.com/photo-1529156069898-49953e39b3ac?auto=format&fit=crop&w=2000&q=85");
	background-size: cover;
	background-position: center;
	background-repeat: no-repeat;
	background-attachment: fixed;
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 25px;
}

/* Login Glass Card */
.login-container {
	width: 100%;
	max-width: 430px;
	padding: 40px;
	background: rgba(20, 15, 30, 0.72);
	backdrop-filter: blur(15px);
	-webkit-backdrop-filter: blur(15px);
	border: 1px solid rgba(255, 255, 255, 0.25);
	border-radius: 22px;
	box-shadow: 0 20px 60px rgba(0, 0, 0, 0.55);
}

.logo {
	text-align: center;
	font-size: 45px;
	margin-bottom: 15px;
}

h1 {
	color: white;
	text-align: center;
	margin-bottom: 10px;
	font-size: 30px;
}

.subtitle {
	color: #ddd6e8;
	text-align: center;
	margin-bottom: 30px;
	font-size: 14px;
}

/* Form */
.form-group {
	margin-bottom: 20px;
}

label {
	display: block;
	color: #f4f0fa;
	margin-bottom: 9px;
	font-size: 14px;
}

input {
	width: 100%;
	padding: 15px;
	background: rgba(0, 0, 0, 0.35);
	border: 1px solid rgba(255, 255, 255, 0.3);
	border-radius: 10px;
	color: white;
	outline: none;
	font-size: 15px;
}

input::placeholder {
	color: #c4bccc;
}

input:focus {
	border-color: #c084fc;
	box-shadow: 0 0 10px rgba(192, 132, 252, 0.35);
}

/* Login Button */
button {
	width: 100%;
	padding: 15px;
	margin-top: 10px;
	background: linear-gradient(90deg, #9333ea, #4f46e5);
	border: none;
	border-radius: 10px;
	color: white;
	font-size: 16px;
	font-weight: bold;
	cursor: pointer;
	transition: 0.3s;
}

button:hover {
	transform: translateY(-3px);
	box-shadow: 0 8px 20px rgba(147, 51, 234, 0.4);
}

/* Messages */
.error {
	color: #fca5a5;
	text-align: center;
	margin-bottom: 15px;
}

.message {
	color: #86efac;
	text-align: center;
	margin-bottom: 15px;
}

/* Links */
.links {
	text-align: center;
	margin-top: 25px;
	font-size: 14px;
	line-height: 2.2;
	color: #e4ddec;
}

.links a {
	color: #d8b4fe;
	text-decoration: none;
	font-weight: bold;
}

.links a:hover {
	color: white;
	text-decoration: underline;
}

/* Mobile Responsive */
@media ( max-width : 480px) {
	body {
		padding: 15px;
		background-position: center;
	}
	.login-container {
		padding: 30px 22px;
	}
	h1 {
		font-size: 25px;
	}
}
</style>

</head>

<body>

	<div class="login-container">

		<div class="logo">🔐</div>

		<h1>Welcome Back</h1>

		<p class="subtitle">Your journey starts with a secure login.</p>

		<p class="error">${error}</p>

		<p class="message">${message}</p>

		<form action="${pageContext.request.contextPath}/login" method="post">

			<div class="form-group">

				<label for="userId">User ID</label> <input type="text" id="userId"
					name="userId" placeholder="Enter your User ID"
					autocomplete="username" required>

			</div>

			<div class="form-group">

				<label for="password">Password</label> <input type="password"
					id="password" name="password" placeholder="Enter your password"
					autocomplete="current-password" required>

			</div>

			<button type="submit">Login →</button>

		</form>

		<div class="links">

			<a href="${pageContext.request.contextPath}/forgot-password">
				Forgot Password? </a> <br> Don't have an account? <a
				href="${pageContext.request.contextPath}/register"> Register </a>

		</div>

	</div>

</body>
</html>
