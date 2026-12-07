# 🎓 Campus Lost & Found Portal

A web-based application that helps college students report, search and manage lost and found items within the campus.

## 📌 About the Project

The Campus Lost & Found Portal provides a centralised platform where students can report belongings they have lost or items they have found.

Traditionally, students depend on friends, WhatsApp groups or college security offices to locate missing belongings. This process can be unorganised and time-consuming.

Our application makes this process easier by allowing students to submit reports, search for items and manage their own reports online.

## 🎯 Project Objectives

- Provide an online platform for lost and found reports.
- Allow students to report lost and found belongings.
- Enable users to search for reported items.
- Support image uploads for item identification.
- Provide secure student registration and login.
- Allow students to manage their own reports.
- Display dashboard statistics for Lost, Found and Resolved items.

## 🚀 Features

### 1. Student Registration
Students can create an account using their name, email and password.

### 2. Student Login
Registered students can log in securely using their credentials.

### 3. Report Lost Items
Students can report missing belongings by entering:
- Item name
- Description
- Category
- Location
- Item image (optional)

### 4. Report Found Items
Students can submit details of items they have found on campus.

### 5. Search and Filter
Users can search for reported items using available search and filter options.

### 6. My Reports
Students can view and manage their submitted reports.

### 7. Dashboard Statistics
The homepage displays:
- Total Lost Items
- Total Found Items
- Total Resolved Items

### 8. Status Management
Reports can have the following statuses:
- OPEN
- RESOLVED

## 🛠️ Technologies Used

| Technology | Purpose |
|---|---|
| Java 17 | Backend programming |
| Spring Boot 3.5.16 | Application framework |
| Spring MVC | Request handling |
| JSP | Dynamic web pages |
| HTML5 | Page structure |
| CSS3 | Website styling |
| JavaScript | Frontend interactions |
| JPA | Database persistence |
| Hibernate | ORM framework |
| MySQL 8 | Database |
| Maven | Build and dependency management |
| Embedded Tomcat | Application server |
| IntelliJ IDEA | Development environment |

## 🏗️ Project Architecture

The project follows the Model-View-Controller (MVC) architecture.

- **Model:** User.java and Item.java
- **View:** JSP pages
- **Controller:** AuthController.java and HomeController.java
- **Service:** UserService.java and ItemService.java
- **Repository:** UserRepository.java and ItemRepository.java

## 📂 Project Structure

```text
CampusLostFound/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/campus/lostfound/
│       │       ├── CampusLostFoundApplication.java
│       │       ├── config/
│       │       ├── controller/
│       │       ├── entity/
│       │       ├── repository/
│       │       └── service/
│       │
│       ├── resources/
│       │   └── application.properties
│       │
│       └── webapp/
│           └── WEB-INF/
│               └── views/
│                   ├── home.jsp
│                   ├── login.jsp
│                   ├── register.jsp
│                   ├── report-lost.jsp
│                   ├── report-found.jsp
│                   ├── my-reports.jsp
│                   └── edit-item.jsp
│
├── uploads/
├── pom.xml
└── README.md
```

## 🗄️ Database Configuration

Database: `campus_lost_found`

Create the database in MySQL:

```sql
CREATE DATABASE campus_lost_found;
```

Configure the database connection in `application.properties`:

```properties
spring.datasource.url=jdbc:mysql://localhost:3306/campus_lost_found
spring.datasource.username=root
spring.datasource.password=${DB_PASSWORD}
```

Set your database password using an environment variable.

For Windows PowerShell:

```powershell
$env:DB_PASSWORD="YOUR_MYSQL_PASSWORD"
```

Hibernate manages the database tables using the configured JPA settings.

## ⚙️ Installation and Setup

### Prerequisites

- Java JDK 17
- IntelliJ IDEA
- MySQL 8
- Git
- Maven

### Step 1: Clone the
