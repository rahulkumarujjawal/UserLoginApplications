# 🚀 UserLoginApplications

# 👤 User Registration & 🔐 Password Reset Application

## 📌 Project Overview

**UserLoginApplications** is a Java-based web application developed using **Spring MVC**.

This application provides 👇

- 📝 User Registration
- 🆔 Automatic User ID Generation
- 🔑 Automatic Password Generation
- 🔐 Secure Password Storage
- ♻️ Forgot Password & Password Reset Functionality

🏗️ The application follows a **Layered Architecture** to separate Controller, Service, Repository, Model, and Generator responsibilities.

---

## 🎯 Project Objectives

- 👤 Develop a service/application for user registration.
- 🆔 Automatically generate a unique User ID.
- 🔑 Generate an initial password for registered users.
- 🔐 Implement secure password storage.
- ♻️ Develop forgot password and password reset functionality.
- 🗄️ Manage user credentials using database operations.

---

## 🛠️ Technologies Used

| 🧰 Technology | 🎯 Purpose |
|---|---|
| ☕ Java | Backend Programming |
| 🌱 Spring MVC | Web Application Framework |
| 💉 Spring Core | Dependency Injection |
| 📦 Maven | Project & Dependency Management |
| 🎨 JSP | Frontend Development |
| 🐬 MySQL | Database Management |
| 🔌 JDBC / Spring Data Integration | Database Operations |
| 📋 Log4j2 | Application Logging |
| 🐱 Apache Tomcat 10.1 | Application Server |
| 🔒 PasswordEncoder | Password Encoding |

---

## 📂 Project Structure
## 📂 Project Structure

```text
UserLoginApplications/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/kodewala/user/
│       │       ├── controller/
│       │       │   ├── LoginController.java
│       │       │   ├── PasswordController.java
│       │       │   └── RegistrationController.java
│       │       │
│       │       ├── generator/
│       │       │   └── UserCredentialGenerator.java
│       │       │
│       │       ├── model/
│       │       │   ├── PasswordResetToken.java
│       │       │   └── User.java
│       │       │
│       │       ├── repository/
│       │       │   ├── PasswordResetRepository.java
│       │       │   └── UserRepository.java
│       │       │
│       │       └── service/
│       │           ├── PasswordService.java
│       │           └── UserService.java
│       │
│       ├── resources/
│       │   └── application.properties
│       │
│       └── webapp/
│           └── WEB-INF/
│               └── views/
│                   ├── register.jsp
│                   ├── registration-success.jsp
│                   ├── forgot-password.jsp
│                   ├── reset-password.jsp
│                   └── home.jsp
│
├── pom.xml
└── README.md
```
## 🧩 Package & Class Explanation

### 1️⃣ 🎮 Controller Layer

📦 **Package:** `com.kodewala.user.controller`

🎯 The Controller layer handles incoming HTTP requests and connects the frontend with the Service layer.

🔹 **LoginController.java**
- 🔑 Handles user login requests.
- 👤 Manages login-related operations.
- 🚪 Processes successful login and logout workflows.

🔹 **RegistrationController.java**
- 📝 Handles new user registration.
- 📥 Accepts registration details from the frontend.
- 🔄 Calls UserService to register users.
- ✅ Returns registration success response.

🔹 **PasswordController.java**
- 🔐 Handles forgot password requests.
- ♻️ Manages password reset requests.
- 🔗 Connects the frontend with PasswordService.

### 2️⃣ ⚙️ Generator Layer

📦 **Package:** `com.kodewala.user.generator`

🔹 **UserCredentialGenerator.java**

🎯 Responsible for generating user credentials.

- 🆔 Generates a unique User ID.
- 🔑 Generates an initial password.
- 📤 Provides generated credentials to the Service layer.

### 3️⃣ 📋 Model Layer

📦 **Package:** `com.kodewala.user.model`

🎯 Contains Java model classes that represent application data.

🔹 **User.java**
- 👤 Stores user information.
- 🆔 Contains User ID.
- 📧 Maintains email information.
- 🔐 Stores encoded password.

🔹 **PasswordResetToken.java**
- 🎟️ Represents password reset token information.
- 👤 Maintains associated user information.
- ⏳ Supports reset token validity.
- 🔍 Helps validate password reset requests.

### 4️⃣ 🗄️ Repository Layer

📦 **Package:** `com.kodewala.user.repository`

🎯 Responsible for database communication and data access operations.

🔹 **UserRepository.java**
- 📥 Supports saving user details.
- 🔍 Retrieves user information.
- 📧 Checks whether an email already exists.
- 🆔 Supports User ID lookup.

🔹 **PasswordResetRepository.java**
- 🎟️ Saves password reset token information.
- 🔍 Retrieves reset token details.
- ✅ Supports token validation and management.

### 5️⃣ 🧠 Service Layer

📦 **Package:** `com.kodewala.user.service`

🎯 Contains the business logic of the application.

🔹 **UserService.java**
- 📝 Handles user registration business logic.
- 🔍 Validates existing user information.
- ⚙️ Uses UserCredentialGenerator to generate credentials.
- 🔐 Encodes passwords before saving user details.
- 💾 Saves user information through UserRepository.

🔹 **PasswordService.java**
- 🔐 Handles password reset business logic.
- 🎟️ Generates and validates reset tokens.
- 🔑 Generates or processes new passwords.
- 🔄 Updates encoded passwords in the database.

---

## ⚙️ Application Configuration

📄 **File:** `src/main/resources/application.properties`

🎯 This file is used to configure application-related properties such as database connection, server settings, and logging.

properties
# 🚀 Application Name
spring.application.name=UserLoginApplications

# 🐬 Database Configuration
spring.datasource.url=jdbc:mysql://localhost:3306/user_login_db
spring.datasource.username=root
spring.datasource.password=YOUR_PASSWORD

# 🔌 MySQL Driver
spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

# 📋 Logging Configuration
logging.level.root=INFO
logging.level.com.kodewala.user=DEBUG


⚠️ **Note:** Update database credentials according to your local MySQL configuration. Never upload actual database passwords to GitHub.

---

## 🔄 Application Workflow

### 📝 1. User Registration Workflow

             👤 User
                |
                ▼
         📝 Registration Page
                |
                ▼
       🎮 RegistrationController
                |
                ▼
           🧠 UserService
                |
                ▼
      ⚙️ UserCredentialGenerator
                |
                ▼
      🆔 Generate User ID
      🔑 Generate Password
                |
                ▼
          🔐 PasswordEncoder
                |
                ▼
          🗄️ UserRepository
                |
                ▼
             🐬 MySQL DB
                |
                ▼
       ✅ Registration Success
```

### 🔐 2. Password Reset Workflow

```text
              👤 User
                 |
                 ▼
         🔑 Forgot Password
                 |
                 ▼
        🎮 PasswordController
                 |
                 ▼
          🧠 PasswordService
                 |
                 ▼
         🎟️ Generate Reset Token
                 |
                 ▼
       🗄️ PasswordResetRepository
                 |
                 ▼
         🔍 Validate Reset Token
                 |
                 ▼
        🔑 Generate / Set New Password
                 |
                 ▼
           🔐 PasswordEncoder
                 |
                 ▼
            🗄️ UserRepository
                 |
                 ▼
          🔄 Update Password
                 |
                 ▼
       ✅ Password Reset Success
```

---

## 🔑 Key Features

- 🆔 Automatic User ID Generation.
- 🔑 Automatic Password Generation.
- 📝 User Registration and Validation.
- 🔐 Password Encoding Before Database Storage.
- 🔄 Forgot Password Functionality.
- 🎟️ Password Reset Token Management.
- 🗄️ Database Integration.
- 🏗️ Layered Architecture.
- 📋 Application Logging Using Log4j2.

---

## ▶️ How to Run the Project

### 1️⃣ 📥 Clone the Repository

git clone YOUR_GITHUB_REPOSITORY_URL


### 2️⃣ 💻 Open the Project

Open the project in **Eclipse IDE** or **Spring Tool Suite**.

### 3️⃣ 🐬 Configure MySQL

Configure your MySQL database and update `application.properties`.

### 4️⃣ 🗄️ Create Database

Create the required database and tables.

### 5️⃣ 📦 Build Maven Project
mvn clean install


### 6️⃣ 🐱 Configure Apache Tomcat

Configure Apache Tomcat Server in Eclipse.

### 7️⃣ 🚀 Run the Application

Run the project on the Tomcat Server.

### 8️⃣ 🌐 Open in Browser
http://localhost:8080/UserLoginApplications/register

## 📚 Learning Outcomes

Through this project, I gained practical experience in:

- ☕ Java Backend Development.
- 🌱 Spring MVC Architecture.
- 💉 Dependency Injection.
- 🏗️ Layered Application Development.
- 🐬 MySQL Database Integration.
- 🆔 User Credential Generation.
- 🔐 Password Encoding and Reset Workflows.
- 📦 Maven Project Management.
- 📋 Application Logging.
- 🔄 Real-Time Backend Application Workflow.

---

## 👨‍💻 Author

**Rahul Ujjawal**

💼 Java Backend Developer  
☕ Java | 🌱 Spring MVC | 🐬 MySQL | 📦 Maven

---

## ⭐ Support

⭐ If you find this project useful, feel free to explore the repository and share your feedback!

---

### 🏷️ Tags

#Java #SpringMVC #SpringFramework #MySQL #JavaBackendDevelopment #UserRegistration #PasswordReset #Maven #JSP #Log4j2 #JavaProjects #BackendDevelopment
