<%@page import="java.util.List"%>
<%@page import="com.profile.ProfileBean"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <title>All Student Profiles</title>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <div class="container wide-container">
            <h2>Stored Student Profiles</h2>

            <!-- Search Profile Feature -->
            <form action="ProfileServlet" method="get" class="search-form">
                <input type="hidden" name="action" value="search">
                <input type="text" name="keyword" placeholder="Search by Student ID or Name..."
                       value="<%= request.getAttribute("searchKeyword") != null ? request.getAttribute("searchKeyword") : "" %>">
                <input type="submit" value="Search">
                <a href="ProfileServlet?action=viewAll" class="reset-btn">Reset</a>
            </form>

            <%
                String statusMessage = (String) request.getAttribute("statusMessage");
                String errorMessage = (String) request.getAttribute("errorMessage");
                List<ProfileBean> profileList = (List<ProfileBean>) request.getAttribute("profileList");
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

            <% if (profileList != null && !profileList.isEmpty()) { %>
                <p class="hint-text">Click any row to view full profile details, edit, or delete.</p>
                <div class="table-wrapper">
                    <table class="profile-table">
                        <thead>
                            <tr>
                                <th>Student ID</th>
                                <th>Name</th>
                                <th>Programme</th>
                                <th>Email</th>
                                <th>Hobbies</th>
                                <th>Introduction</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (ProfileBean item : profileList) {
                                String viewUrl = "ProfileServlet?action=view&studentID=" + item.getStudentID();
                            %>
                                <tr class="clickable-row" onclick="window.location.href='<%= viewUrl %>'">
                                    <td><a href="<%= viewUrl %>" class="row-link" onclick="event.stopPropagation();"><%= item.getStudentID() %></a></td>
                                    <td><%= item.getName() %></td>
                                    <td><%= item.getProgramme() %></td>
                                    <td><%= item.getEmail() %></td>
                                    <td><%= item.getHobbies() %></td>
                                    <td><%= item.getIntroduction() %></td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            <% } else { %>
                <p class="empty-msg">No profile records found in the database.</p>
            <% } %>

            <div class="btn-group">
                <a href="addProfile.html" class="back-btn">Add New Profile</a>
                <a href="index.html" class="back-btn">Back to Main Page</a>
            </div>
        </div>
    </body>
</html>