# CSC584-Individual-Assignment-2

# Student Profile Management System (CSC584)

## Student Information
* **Name:** MUHAMMAD MUARIF WAFIY BIN SARBAYNI
* **Student ID:** 2026118287
* **Course code:** CSC584 – Enterprise Programming
* **Programme:** CS230 - Bachelor of Computer Science
* **Lecturer name:** MUHAMAD RIDHWAN MOHAMAD RAZALI

## Project Overview
A database-driven **Student Profile Management System** built using Java Servlets, JavaBeans (`ProfileBean`), JSP, HTML/CSS, and JDBC connected to an **Apache Derby** database (`StudentProfilesDB`). The system follows the **Model–View–Controller (MVC)** architecture to store, view, search, update, and delete student profile records.

## Project Structure
* **MVC Architecture:** `ProfileBean` (Model), `ProfileServlet` (Controller), and HTML/JSP pages (View).
* **Add Student Profile:** Submit new student profile records (`studentID`, `name`, `programme`, `email`, `hobbies`, `introduction`) into Apache Derby via JDBC.
* **View All Profiles:** Display all stored student records in a structured table layout.
* **View Single Profile (`profile.jsp`):** Click any student profile row to view full profile details.
* **Search Profile:** Search stored profiles by Student ID or Name.
* **Edit Profile (`editProfile.jsp`):** Update existing student profile information in the database.
* **Delete Profile:** Remove selected student profile records from the database.

## Database Setup
* **Database Name:** `StudentProfilesDB` (Apache Derby)
* **SQL Script Location:** `web/database.sql`

## Screenshots of the System
* **Main Page (`index.html`):**  
  <img width="1366" height="722" alt="image" src="https://github.com/user-attachments/assets/575cbe9d-8579-4938-9510-77a9d43bd2c1" />
* **Add Profile Form (`addProfile.html`):**  
  <img width="1366" height="722" alt="image" src="https://github.com/user-attachments/assets/b3f1a70e-fd21-4a48-872b-1557bada91c4" />
* **All Profiles & Search (`viewProfiles.jsp`):**  
  <img width="1366" height="720" alt="image" src="https://github.com/user-attachments/assets/744b7094-a0d0-47f1-ad3d-c63ac743499f" />
* **Profile Details, Edit & Delete (`profile.jsp` & `editProfile.jsp`):**  
  <img width="1366" height="719" alt="image" src="https://github.com/user-attachments/assets/15787a56-4902-4c01-8cd5-cfce4b2caa31" />
