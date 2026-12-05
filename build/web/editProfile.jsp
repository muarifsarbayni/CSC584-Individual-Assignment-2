<%@page import="com.profile.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>Edit Student Profile</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <div class="container">
            <h2>Edit Student Profile</h2>

            <%
                String errorMessage = (String) request.getAttribute("errorMessage");
                ProfileBean profile = (ProfileBean) request.getAttribute("profile");
            %>

            <% if (errorMessage != null) { %>
                <div class="error-box">
                    <p><%= errorMessage %></p>
                </div>
            <% } %>

            <% if (profile != null) { %>
                <form action="ProfileServlet" method="post">
                    <input type="hidden" name="action" value="update">

                    <label for="studentID">Student ID:</label>
                    <input type="text" id="studentID" name="studentID" value="<%= profile.getStudentID() %>" readonly class="readonly-input">

                    <label for="name">Name:</label>
                    <input type="text" id="name" name="name" value="<%= profile.getName() %>" required>

                    <label for="programme">Programme:</label>
                    <input type="text" id="programme" name="programme" value="<%= profile.getProgramme() %>" required>

                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email" value="<%= profile.getEmail() %>" required>

                    <label for="hobbies">Hobbies:</label>
                    <input type="text" id="hobbies" name="hobbies" value="<%= profile.getHobbies() %>" required>

                    <label for="introduction">Short Self-Introduction:</label>
                    <textarea id="introduction" name="introduction" rows="4" required><%= profile.getIntroduction() %></textarea>

                    <input type="submit" value="Update Profile">
                </form>

                <div class="btn-group">
                    <a href="ProfileServlet?action=view&studentID=<%= profile.getStudentID() %>" class="back-btn">Cancel</a>
                    <a href="ProfileServlet?action=viewAll" class="back-btn">View All Profiles</a>
                </div>
            <% } else { %>
                <p class="empty-msg">Profile record could not be loaded for editing.</p>
                <div class="btn-group">
                    <a href="ProfileServlet?action=viewAll" class="back-btn">Back to Profiles</a>
                </div>
            <% } %>
        </div>
    </body>
</html>