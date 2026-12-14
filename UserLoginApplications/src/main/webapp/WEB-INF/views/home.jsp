
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ page isELIgnored="false"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>VinoVault | Corporate Home</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	min-height: 100vh;
	font-family: 'Segoe UI', Arial, sans-serif;
	color: white;
	background: linear-gradient(120deg, rgba(4, 22, 48, 0.65),
		rgba(15, 65, 110, 0.30), rgba(3, 18, 40, 0.70)),
		url("https://images.unsplash.com/photo-1486406146926-c627a92ad1ab?auto=format&fit=crop&w=2200&q=90");
	background-size: cover;
	background-position: center;
	background-repeat: no-repeat;
	background-attachment: fixed;
	display: flex;
	justify-content: center;
	align-items: center;
	padding: 25px;
}

/* Blue glass overlay */
.overlay {
	position: fixed;
	inset: 0;
	background: linear-gradient(135deg, rgba(0, 35, 75, 0.25), transparent,
		rgba(0, 15, 40, 0.35));
	pointer-events: none;
}

/* 3D Glass Card */
.home-container {
	position: relative;
	z-index: 1;
	width: 100%;
	max-width: 850px;
	padding: 60px 45px;
	text-align: center;
	background: rgba(12, 45, 80, 0.48);
	border: 1px solid rgba(210, 235, 255, 0.45);
	border-radius: 28px;
	backdrop-filter: blur(20px);
	-webkit-backdrop-filter: blur(20px);
	box-shadow: 0 35px 80px rgba(0, 0, 0, 0.55), 0 0 35px
		rgba(75, 165, 235, 0.22), inset 0 1px 3px rgba(255, 255, 255, 0.35);
	transform-style: preserve-3d;
	animation: popup 1.1s ease both;
	transition: 0.4s ease;
}

.home-container:hover {
	transform: perspective(1200px) rotateX(2deg) rotateY(-2deg)
		translateY(-5px);
}

/* Brand */
.logo {
	font-size: 17px;
	letter-spacing: 5px;
	font-weight: 700;
	color: #b9e4ff;
	margin-bottom: 35px;
}

/* Icon */
.welcome-icon {
	font-size: 75px;
	margin-bottom: 20px;
	display: inline-block;
	filter: drop-shadow(0 10px 20px rgba(80, 180, 255, 0.5));
	animation: float 3s ease-in-out infinite;
}

/* Welcome Heading */
h1 {
	font-size: clamp(38px, 6vw, 62px);
	font-weight: 800;
	margin-bottom: 18px;
	color: #ffffff;
	text-shadow: 0 8px 25px rgba(0, 0, 0, 0.55);
}

h1 span {
	color: #8ed4ff;
	text-shadow: 0 0 25px rgba(100, 190, 255, 0.6);
}

.description {
	font-size: 17px;
	line-height: 1.8;
	color: #e0efff;
	margin-bottom: 35px;
}

/* User ID Glass Box */
.user-box {
	display: inline-block;
	min-width: 300px;
	padding: 22px 35px;
	margin-bottom: 35px;
	background: rgba(210, 235, 255, 0.12);
	border: 1px solid rgba(220, 240, 255, 0.4);
	border-radius: 18px;
	box-shadow: 0 15px 30px rgba(0, 0, 0, 0.25);
	transition: 0.4s ease;
}

.user-box:hover {
	transform: translateY(-8px);
	background: rgba(210, 235, 255, 0.22);
}

.user-label {
	display: block;
	font-size: 12px;
	color: #a8dcff;
	letter-spacing: 2px;
	margin-bottom: 10px;
}

.user-id {
	font-size: 23px;
	font-weight: bold;
	color: white;
}

/* Logout Button */
.logout-btn {
	display: inline-block;
	padding: 15px 48px;
	color: #ffffff;
	text-decoration: none;
	font-weight: bold;
	background: linear-gradient(135deg, #1265a5, #46b5ed);
	border: 1px solid rgba(255, 255, 255, 0.5);
	border-radius: 35px;
	box-shadow: 0 12px 30px rgba(20, 120, 200, 0.4);
	transition: 0.4s ease;
}

.logout-btn:hover {
	transform: translateY(-6px) scale(1.07);
	background: linear-gradient(135deg, #2186cc, #79d0ff);
	box-shadow: 0 20px 40px rgba(50, 160, 240, 0.55);
}

.footer {
	margin-top: 40px;
	font-size: 12px;
	letter-spacing: 1px;
	color: #d4eaff;
}

/* 3D Popup */
@
keyframes popup { 0% {
	opacity: 0;
	transform: perspective(1200px) translateY(100px) rotateX(20deg)
		scale(0.75);
}

70
%
{
opacity
:
1;
transform
:
perspective(
1200px
)
translateY(
-10px
)
rotateX(
-3deg
)
scale(
1.02
);
}
100
%
{
opacity
:
1;
transform
:
perspective(
1200px
)
translateY(
0
)
rotateX(
0
)
scale(
1
);
}
}
@
keyframes float { 0%, 100% {
	transform: translateY(0) rotate(-5deg);
}

50
%
{
transform
:
translateY(
-15px
)
rotate(
5deg
);
}
}

/* Mobile */
@media ( max-width : 600px) {
	body {
		background-attachment: scroll;
	}
	.home-container {
		padding: 40px 20px;
	}
	.welcome-icon {
		font-size: 60px;
	}
	.description {
		font-size: 15px;
	}
	.user-box {
		min-width: 100%;
	}
}

@media ( prefers-reduced-motion : reduce) {
	*, *::before, *::after {
		animation-duration: 0.01ms !important;
		transition-duration: 0.01ms !important;
	}
}
</style>
</head>

<body>

	<div class="overlay"></div>

	<div class="home-container">

		<div class="logo">VINOVAULT CORPORATE PORTAL</div>

		<div class="welcome-icon">🏢</div>

		<h1>
			Welcome <span>Back!</span>
		</h1>

		<p class="description">
			You have successfully logged in.<br> Welcome to your
			professional workspace.
		</p>

		<div class="user-box">
			<span class="user-label"> LOGGED-IN USER ID </span> <span
				class="user-id"> ${sessionScope.loggedInUserId} </span>
		</div>

		<br> <a href="${pageContext.request.contextPath}/logout"
			class="logout-btn"> Logout </a>

		<div class="footer">© 2026 VinoVault | Corporate User Experience
		</div>

	</div>

</body>
</html>
