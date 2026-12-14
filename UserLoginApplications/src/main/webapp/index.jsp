
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page isELIgnored="false" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title> Welcome | User-Login</title>

<meta name="viewport" content="width=device-width, initial-scale=1.0">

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

    background:
        linear-gradient(
            110deg,
            rgba(5, 12, 25, 0.78),
            rgba(5, 12, 25, 0.42),
            rgba(5, 12, 25, 0.82)
        ),
        url("https://images.unsplash.com/photo-1497366754035-f200968a6e72?auto=format&fit=crop&w=2000&q=85");

    background-size: cover;
    background-position: center;
    background-repeat: no-repeat;
    background-attachment: fixed;

    display: flex;
    justify-content: center;
    align-items: center;
    overflow-x: hidden;
    padding: 30px;
}

/* Main 3D Container */
.welcome-container {
    width: 100%;
    max-width: 1100px;
    min-height: 550px;

    display: flex;
    align-items: center;
    justify-content: space-between;

    padding: 55px;
    gap: 35px;

    background: rgba(255, 255, 255, 0.10);
    border: 1px solid rgba(255, 255, 255, 0.30);
    border-radius: 28px;

    backdrop-filter: blur(15px);

    box-shadow:
        0 30px 70px rgba(0, 0, 0, 0.55),
        inset 0 1px 2px rgba(255, 255, 255, 0.30);

    transform: perspective(1200px) rotateX(2deg);
    animation: cardAppear 1.2s ease;
}

/* Welcome Content */
.welcome-content {
    flex: 1;
    animation: slideLeft 1.2s ease;
}

.logo {
    font-size: 25px;
    font-weight: bold;
    letter-spacing: 3px;
    color: #ffd6dc;
    margin-bottom: 35px;
}

.welcome-content h1 {
    font-size: clamp(42px, 6vw, 65px);
    font-weight: 800;
    line-height: 1.15;

    text-shadow:
        3px 4px 0 rgba(0, 0, 0, 0.35),
        0 10px 25px rgba(0, 0, 0, 0.5);
}

.welcome-content h1 span {
    display: block;
    color: #ffb7c5;
    text-shadow:
        2px 3px 0 #792b42,
        0 8px 20px rgba(255, 100, 140, 0.45);
}

.welcome-content p {
    margin-top: 22px;
    margin-bottom: 32px;
    max-width: 480px;

    font-size: 17px;
    line-height: 1.8;
    color: #eeeeee;
}

/* Buttons */
.button-group {
    display: flex;
    gap: 18px;
    flex-wrap: wrap;
}

.btn {
    display: inline-block;
    padding: 14px 32px;
    border-radius: 30px;

    text-decoration: none;
    font-weight: bold;
    font-size: 15px;

    transition: 0.35s ease;
}

.login-btn {
    color: white;
    background: linear-gradient(135deg, #a51e46, #f05b7d);
    box-shadow: 0 8px 20px rgba(240, 91, 125, 0.4);
}

.register-btn {
    color: white;
    border: 1px solid white;
    background: rgba(255, 255, 255, 0.08);
}

.btn:hover {
    transform: translateY(-6px) scale(1.05);
    box-shadow: 0 15px 30px rgba(0, 0, 0, 0.4);
}

/* Rose Section */
.rose-section {
    flex: 0 0 40%;
    display: flex;
    justify-content: center;
    align-items: center;

    perspective: 1000px;
    animation: roseAppear 1.5s ease;
}

.rose-frame {
    width: 100%;
    max-width: 360px;
    height: 390px;

    border-radius: 25px;
    overflow: hidden;

    border: 2px solid rgba(255, 255, 255, 0.45);

    box-shadow:
        0 25px 55px rgba(0, 0, 0, 0.6),
        15px 15px 0 rgba(255, 255, 255, 0.08);

    transform: rotateY(-10deg) rotateX(5deg);
    transition: 0.5s ease;
}

.rose-frame:hover {
    transform: rotateY(0deg) rotateX(0deg) scale(1.04);
}

.rose-frame img {
    width: 100%;
    height: 100%;
    object-fit: cover;
}

/* Bottom Text */
.footer-text {
    position: fixed;
    bottom: 18px;
    left: 0;
    width: 100%;
    text-align: center;
    color: #eeeeee;
    font-size: 12px;
    letter-spacing: 1px;
}

/* Animations */
@keyframes cardAppear {
    from {
        opacity: 0;
        transform: perspective(1200px) translateY(50px) rotateX(10deg);
    }
    to {
        opacity: 1;
        transform: perspective(1200px) translateY(0) rotateX(2deg);
    }
}

@keyframes slideLeft {
    from {
        opacity: 0;
        transform: translateX(-50px);
    }
    to {
        opacity: 1;
        transform: translateX(0);
    }
}

@keyframes roseAppear {
    from {
        opacity: 0;
        transform: translateX(50px) scale(0.8);
    }
    to {
        opacity: 1;
        transform: translateX(0) scale(1);
    }
}

/* Mobile Responsive */
@media (max-width: 768px) {

    body {
        padding: 15px;
        background-attachment: scroll;
    }

    .welcome-container {
        flex-direction: column;
        padding: 30px 22px;
        text-align: center;
        transform: none;
    }

    .welcome-content h1 {
        font-size: 42px;
    }

    .welcome-content p {
        font-size: 15px;
    }

    .button-group {
        justify-content: center;
    }

    .rose-section {
        width: 100%;
        flex: auto;
    }

    .rose-frame {
        height: 280px;
        max-width: 280px;
        transform: none;
    }

    .footer-text {
        position: static;
        margin-top: 20px;
    }
}
</style>
</head>

<body>

<div class="welcome-container">

    <!-- Left Side: Welcome Content -->
    <div class="welcome-content">

        <div class="logo">
            User-Login
        </div>

        <h1>
            Welcome
            <span>To Our World 🌹</span>
        </h1>

        <p>
            A beautiful beginning starts with a warm welcome.
            Experience a secure and elegant user portal where
            your journey matters to us.
        </p>

        <div class="button-group">

            <a href="${pageContext.request.contextPath}/login"
               class="btn login-btn">
                Login
            </a>

            <a href="${pageContext.request.contextPath}/register"
               class="btn register-btn">
                Register
            </a>

        </div>

    </div>

    <!-- Right Side: Rose Image -->
    <div class="rose-section">

        <div class="rose-frame">

            <img
                src="https://images.unsplash.com/photo-1490750967868-88aa4486c946?auto=format&fit=crop&w=900&q=90"
                alt="Beautiful red rose">

        </div>

    </div>

</div>

<div class="footer-text">
    © 2026  | Welcome to a Beautiful Experience
</div>

</body>
</html>
