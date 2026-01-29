# Exam Portal (JSP/Servlet + MySQL)

## Prerequisites
- JDK 8+
- Maven 3.6+
- MySQL 8+
- A Servlet container (Tomcat 9/10)

## Setup
1. Create DB and seed data:
   - Update `src/main/resources/db.properties` or `WEB-INF/web.xml` context params for DB credentials.
   - Run the SQL script:
     ```
     mysql -u root -p < sql/schema.sql
     ```
2. Build the project:
   ```
   mvn -f pom.xml clean package
   ```
3. Deploy WAR to Tomcat:
   - Copy `target/exam-portal.war` to Tomcat `webapps/`.
   - Start Tomcat and visit `http://localhost:8080/exam-portal/`.

## Default Admin
- Email: `admin@example.com`
- Password: `admin` (SHA-256 of "admin" is pre-seeded)

## Features
- User registration and login (roles: USER/ADMIN)
- User dashboard: list exams, view results
- Take exam, auto-score (1 point per correct answer)
- Admin dashboard: list exams (simple starter)

## Eclipse Import
1. File -> Import -> Existing Maven Projects
2. Select the `exam-portal` folder.
3. Ensure Project Facets: Dynamic Web Module, Java 1.8.
4. Targeted Runtimes: Add Tomcat 9/10.
5. Run on server.

## Notes
- Change DB credentials in `WEB-INF/web.xml` or `src/main/resources/db.properties`.
- For production, use a connection pool (HikariCP) and better password hashing (BCrypt/Argon2). 