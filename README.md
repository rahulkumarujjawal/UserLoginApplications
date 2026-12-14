# UserLoginApplications

# 🚀 UserLoginApplications – User Registration & Password Reset
## 📌 Project Overview

**UserLoginApplications** is a Java-based web application developed using Spring MVC. It provides user registration, automatic User ID and password generation, and password reset functionality.

The application follows a layered architecture to separate Controller, Service, Repository, Model, and Generator responsibilities.

### 🎯 Project Objectives

- Develop a service/application for user registration.
- Automatically generate a unique User ID and password.
- Implement secure password storage.
- Develop forgot password and password reset functionality.
- Manage user credentials using database operations.

---

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Java | Backend programming |
| Spring MVC | Web application framework |
| Spring Core | Dependency Injection |
| Maven | Project and dependency management |
| JSP | Frontend development |
| MySQL | Database management |
| JDBC / Spring Data Integration | Database operations |
| Log4j2 | Application logging |
| Apache Tomcat 10.1 | Application server |
| PasswordEncoder | Password encoding |

---

## 📂 Project Structure

UserLoginApplications
│
├── src/main/java
│   │
│   └── com.kodewala.user
│       │
│       ├── controller
│       │   ├── LoginController.java
│       │   ├── PasswordController.java
│       │   └── RegistrationController.java
│       │
│       ├── generator
│       │   └── UserCredentialGenerator.java
│       │
│       ├── model
│       │   ├── PasswordResetToken.java
│       │   └── User.java
│       │
│       ├── repository
│       │   ├── PasswordResetRepository.java
│       │   └── UserRepository.java
│       │
│       └── service
│           ├── PasswordService.java
│           └── UserService.java
│
├── src/main/resources
│   └── application.properties
│
├── src/main/webapp
│   └── WEB-INF
│       └── views
│           ├── register.jsp
│           ├── registration-success.jsp
│           ├── forgot-password.jsp
│           ├── reset-password.jsp
│           └── home.jsp
│
├── pom.xml
└── README.md

## 🧩 Package & Class Explanation

### 1️⃣ Controller Layer
**Package:** com.kodewala.user.controller`

The Controller layer handles incoming HTTP requests and connects the frontend with the service layer.

- **LoginController.java**
  - Handles user login requests.
  - Manages login-related operations.
  - Processes successful login and logout workflows.

- **RegistrationController.java**
  - Handles new user registration.
  - Accepts registration details from the frontend.
  - Calls UserService to register users.
  - Returns registration success response.

- **PasswordController.java**
  - Handles forgot password requests.
  - Manages password reset requests.
  - Connects the frontend with PasswordService.

### 2️⃣ Generator Layer
**Package:** `com.kodewala.user.generator`

**UserCredentialGenerator.java**

Responsible for generating user credentials.

- Generates a unique User ID.
- Generates an initial password.
- Provides generated credentials to the service layer.

### 3️⃣ Model Layer
**Package:** com.kodewala.user.model

Contains Java model classes that represent application data.

- **User.java**
  - Stores user information.
  - Contains User ID, email, and encoded password fields.

- **PasswordResetToken.java**
  - Represents password reset token information.
  - Maintains token details and associated user information.
  - Supports password reset validation.

### 4️⃣ Repository Layer
**Package:** com.kodewala.user.repository

Responsible for database communication and data access operations.

- **UserRepository.java**
  - Interface for user-related database operations.
  - Supports saving and retrieving user details.
  - Checks whether an email or User ID already exists.

- **PasswordResetRepository.java**
  - Interface for password reset token operations.
  - Saves and retrieves reset token information.
  - Supports token validation and management.

### 5️⃣ Service Layer
**Package:** com.kodewala.user.service

Contains the business logic of the application.

- **UserService.java**
  - Handles user registration business logic.
  - Validates existing user information.
  - Uses UserCredentialGenerator to generate credentials.
  - Encodes passwords before saving user details.

- **PasswordService.java**
  - Handles password reset business logic.
  - Generates and validates reset tokens.
  - Generates or processes new passwords.
  - Updates encoded passwords in the database.

---

## ⚙️ Application Configuration

**File:** src/main/resources/application.properties

This file is used to configure application-related properties such as database connection, server settings, and logging.

Example configuration:

properties
# Application Name
spring.application.name=UserLoginApplications

# Database Configuration
spring.datasource.url=jdbc:mysql://localhost:3306/user_login_db
spring.datasource.username=root
spring.datasource.password=YOUR_PASSWORD

# MySQL Driver
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

# Logging Configuration
logging.level.root=INFO
logging.level.com.kodewala.user=DEBUG

**Note:** Update database credentials according to your local MySQL configuration. Never upload actual database passwords to GitHub.

---

## 🔄 Application Workflow
### 📝 User Registration Flow

       User
        |
        v
 Registration Page
        |
        v
 RegistrationController
        |
        v
    UserService
        |
        v
UserCredentialGenerator
        |
        v
 Generate User ID & Password
        |
        v
 PasswordEncoder
        |
        v
   UserRepository
        |
        v
     MySQL DB
        |
        v
 Registration Success

### 🔐 Password Reset Flow

       User
        |
        v
   Forgot Password
        |
        v
 PasswordController
        |
        v
  PasswordService
        |
        v
 Generate Reset Token
        |
        v
PasswordResetRepository
        |
        v
 Validate Reset Token
        |
        v
 Generate / Set New Password
        |
        v
   PasswordEncoder
        |
        v
    UserRepository
        |
        v
  Update Password
        |
        v
  Password Reset Success

## 🔑 Key Features

- ✅ Automatic User ID generation.
- ✅ Automatic password generation.
- ✅ User registration and validation.
- ✅ Password encoding before database storage.
- ✅ Forgot password functionality.
- ✅ Password reset token management.
- ✅ Database integration.
- ✅ Layered architecture.
- ✅ Application logging using Log4j2.

---

## ▶️ How to Run the Project

**Step 1:** Clone the repository.

git clone YOUR_GITHUB_REPOSITORY_URL

**Step 2:** Open the project in Eclipse or Spring Tool Suite.

**Step 3:** Configure MySQL database and update `application.properties`.

**Step 4:** Create the required database and tables.

**Step 5:** Build the Maven project.

mvn clean install

**Step 6:** Configure Apache Tomcat Server.

**Step 7:** Run the application on the server.

**Step 8:** Open the application in your browser.

http://localhost:8080/UserLoginApplications/register

## 📚 Learning Outcomes

Through this project, I gained practical experience in:

- Java backend development.
- Spring MVC architecture.
- Dependency Injection.
- Layered application development.
- MySQL database integration.
- User credential generation.
- Password encoding and reset workflows.
- Maven project management.
- Application logging.

---
## 👨‍💻Author

**Rahul Ujjawal**

Java Backend Developer | Spring MVC | Java | MySQL


⭐ If you find this project useful, feel free to explore the repository and share your feedback!

#Java #SpringMVC #SpringFramework #MySQL #JavaBackendDevelopment #UserRegistration #PasswordReset #Maven
