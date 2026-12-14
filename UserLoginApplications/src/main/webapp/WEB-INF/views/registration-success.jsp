
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Registration Successful | VinoVault</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	min-height: 100vh;
	/* Full Screen Background Image */
	background: linear-gradient(90deg, rgba(8, 5, 15, 0.05) 0%,
		rgba(8, 5, 15, 0.15) 35%, rgba(8, 5, 15, 0.85) 58%,
		rgba(8, 5, 15, 0.95) 100%),
		url("https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=2000&q=85");
	background-size: cover;
	background-position: left center;
	background-repeat: no-repeat;
	display: flex;
	justify-content: flex-end;
	align-items: center;
	padding: 40px 9%;
	color: white;
}

/* Success Card */
.success-container {
	width: 100%;
	max-width: 490px;
	padding: 42px;
	background: rgba(15, 12, 25, 0.86);
	backdrop-filter: blur(18px);
	-webkit-backdrop-filter: blur(18px);
	border: 1px solid rgba(255, 255, 255, 0.22);
	border-radius: 24px;
	box-shadow: 0 25px 70px rgba(0, 0, 0, 0.65);
	text-align: center;
}

/* Success Icon */
.success-icon {
	width: 85px;
	height: 85px;
	margin: 0 auto 22px;
	display: flex;
	justify-content: center;
	align-items: center;
	background: rgba(34, 197, 94, 0.15);
	border: 2px solid #4ade80;
	border-radius: 50%;
	color: #4ade80;
	font-size: 45px;
	font-weight: bold;
	box-shadow: 0 0 25px rgba(74, 222, 128, 0.15);
}

/* Heading */
h1 {
	font-size: 30px;
	margin-bottom: 12px;
	color: #ffffff;
}

.subtitle {
	color: #c4bccc;
	font-size: 14px;
	line-height: 1.8;
	margin-bottom: 30px;
}

/* User Details */
.details {
	text-align: left;
	padding: 23px;
	background: rgba(255, 255, 255, 0.07);
	border: 1px solid rgba(255, 255, 255, 0.13);
	border-radius: 14px;
	margin-bottom: 25px;
}

.detail-row {
	margin-bottom: 20px;
}

.detail-row:last-child {
	margin-bottom: 0;
}

.detail-label {
	display: block;
	color: #b9a9ca;
	font-size: 13px;
	margin-bottom: 8px;
}

.detail-value {
	display: block;
	color: #f5d0fe;
	font-size: 17px;
	font-weight: bold;
	word-break: break-word;
}

/* Login Button */
.login-btn {
	display: block;
	width: 100%;
	padding: 15px;
	background: linear-gradient(90deg, #9333ea, #4f46e5);
	color: white;
	border-radius: 11px;
	text-decoration: none;
	font-size: 16px;
	font-weight: bold;
	transition: 0.3s;
}

.login-btn:hover {
	transform: translateY(-3px);
	box-shadow: 0 8px 25px rgba(147, 51, 234, 0.4);
}

/* Footer */
.footer-text {
	margin-top: 22px;
	color: #aaa1b5;
	font-size: 12px;
	line-height: 1.6;
}

/* Mobile Responsive */
@media ( max-width : 700px) {
	body {
		justify-content: center;
		padding: 20px;
		background-position: 25% center;
		background-image: linear-gradient(rgba(8, 5, 15, 0.55),
			rgba(8, 5, 15, 0.82)),
			url("https://images.unsplash.com/photo-1524504388940-b1c1722653e1?auto=format&fit=crop&w=1200&q=85");
	}
	.success-container {
		padding: 30px 22px;
	}
	h1 {
		font-size: 25px;
	}
	.success-icon {
		width: 72px;
		height: 72px;
		font-size: 38px;
	}
}
</style>

</head>

<body>

	<div class="success-container">

		<div class="success-icon">✓</div>

		<h1>Registration Successful!</h1>

		<p class="subtitle">Welcome ! Your account has been
			successfully created. We are happy to have you here.</p>

		<!-- User Account Details -->

		<div class="details">

			<div class="detail-row">

				<span class="detail-label"> Your User ID </span> <span
					class="detail-value"> ${userId} </span>

			</div>

			<div class="detail-row">

				<span class="detail-label"> Temporary Password </span> <span
					class="detail-value"> ${temporaryPassword} </span>

			</div>

		</div>

		<!-- Login Navigation -->

		<a class="login-btn" href="${pageContext.request.contextPath}/login">

			Continue to Login → </a>

		<p class="footer-text">
			Your account is ready. Keep your credentials secure. <br> © 2026
			
		</p>

	</div>

</body>
</html>
