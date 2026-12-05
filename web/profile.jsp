<%@page import="com.profile.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Student Profile Details</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <div class="container">
            <h2>Student Profile Details</h2>

            <%
                String statusMessage = (String) request.getAttribute("statusMessage");
                String errorMessage = (String) request.getAttribute("errorMessage");
                ProfileBean profile = (ProfileBean) request.getAttribute("profile");
            %>

            <% if (statusMessage != null) { %>
                <div class="success-box">
                    <p><%= statusMessage %></p>
                </div>
            <% } %>

            <% if (errorMessage != null) { %>
                <div class="error-box">
                    <p><%= errorMessage %></p>
                </div>
            <% } %>

            <% if (profile != null) { %>
                <div class="profile-details">
                    <p><strong>Student ID:</strong> <%= profile.getStudentID() %></p>
                    <p><strong>Name:</strong> <%= profile.getName() %></p>
                    <p><strong>Programme:</strong> <%= profile.getProgramme() %></p>
                    <p><strong>Email:</strong> <%= profile.getEmail() %></p>
                    <p><strong>Hobbies:</strong> <%= profile.getHobbies() %></p>
                    <p><strong>Short Self-Introduction:</strong></p>
                    <div class="bio-box">
                        <%= profile.getIntroduction() %>
                    </div>
                </div>

                <div class="btn-group action-group">
                    <a href="ProfileServlet?action=edit&studentID=<%= profile.getStudentID() %>" class="edit-btn">Edit Profile</a>
                    <a href="ProfileServlet?action=delete&studentID=<%= profile.getStudentID() %>"
                       class="delete-btn"
                       onclick="return confirm('Are you sure you want to delete this profile?');">Delete Profile</a>
                </div>
            <% } else if (errorMessage == null) { %>
                <p class="empty-msg">No profile data to display.</p>
            <% } %>

            <div class="btn-group">
                <a href="ProfileServlet?action=viewAll" class="back-btn">View All Profiles</a>
                <a href="addProfile.html" class="back-btn">Add New Profile</a>
                <a href="index.html" class="back-btn">Main Page</a>
            </div>
        </div>
    </body>
</html>