package com.profile;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet(name = "ProfileServlet", urlPatterns = {"/ProfileServlet"})
public class ProfileServlet extends HttpServlet {

    private static final String DB_URL = "jdbc:derby://localhost:1527/StudentProfilesDB;create=true";
    private static final String DB_USER = "app";
    private static final String DB_PASS = "app";

    private Connection getConnection() throws ClassNotFoundException, SQLException {
        Class.forName("org.apache.derby.jdbc.ClientDriver");
        return DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
    }

    private ProfileBean getProfileById(Connection conn, String studentID) throws SQLException {
        String sql = "SELECT * FROM Profile WHERE studentID = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, studentID);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    ProfileBean bean = new ProfileBean();
                    bean.setStudentID(rs.getString("studentID"));
                    bean.setName(rs.getString("name"));
                    bean.setProgramme(rs.getString("programme"));
                    bean.setEmail(rs.getString("email"));
                    bean.setHobbies(rs.getString("hobbies"));
                    bean.setIntroduction(rs.getString("introduction"));
                    return bean;
                }
            }
        }
        return null;
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");
        if (action == null) {
            action = "viewAll";
        }

        if ("view".equals(action) || "edit".equals(action)) {
            String studentID = request.getParameter("studentID");
            try (Connection conn = getConnection()) {
                ProfileBean profile = getProfileById(conn, studentID);
                if (profile != null) {
                    request.setAttribute("profile", profile);
                } else {
                    request.setAttribute("errorMessage", "Profile not found for Student ID: " + studentID);
                }
            } catch (Exception e) {
                request.setAttribute("errorMessage", "Database error: " + e.getMessage());
            }

            String targetPage = "edit".equals(action) ? "editProfile.jsp" : "profile.jsp";
            RequestDispatcher dispatcher = request.getRequestDispatcher(targetPage);
            dispatcher.forward(request, response);
            return;
        }

        if ("delete".equals(action)) {
            String studentID = request.getParameter("studentID");
            String sql = "DELETE FROM Profile WHERE studentID = ?";
            try (Connection conn = getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, studentID);
                int rows = ps.executeUpdate();
                if (rows > 0) {
                    request.setAttribute("statusMessage", "Profile (" + studentID + ") has been deleted.");
                } else {
                    request.setAttribute("errorMessage", "Profile not found to delete.");
                }
            } catch (Exception e) {
                request.setAttribute("errorMessage", "Failed to delete profile: " + e.getMessage());
            }
            action = "viewAll";
        }

        // View all or search profiles
        String keyword = request.getParameter("keyword");
        List<ProfileBean> profileList = new ArrayList<>();

        try (Connection conn = getConnection()) {
            String sql;
            PreparedStatement ps;

            if ("search".equals(action) && keyword != null && !keyword.trim().isEmpty()) {
                sql = "SELECT * FROM Profile WHERE LOWER(studentID) LIKE ? OR LOWER(name) LIKE ?";
                ps = conn.prepareStatement(sql);
                String pattern = "%" + keyword.trim().toLowerCase() + "%";
                ps.setString(1, pattern);
                ps.setString(2, pattern);
            } else {
                sql = "SELECT * FROM Profile";
                ps = conn.prepareStatement(sql);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ProfileBean bean = new ProfileBean();
                    bean.setStudentID(rs.getString("studentID"));
                    bean.setName(rs.getString("name"));
                    bean.setProgramme(rs.getString("programme"));
                    bean.setEmail(rs.getString("email"));
                    bean.setHobbies(rs.getString("hobbies"));
                    bean.setIntroduction(rs.getString("introduction"));
                    profileList.add(bean);
                }
            }
            ps.close();
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Database error: " + e.getMessage());
        }

        request.setAttribute("profileList", profileList);
        request.setAttribute("searchKeyword", keyword);
        RequestDispatcher dispatcher = request.getRequestDispatcher("viewProfiles.jsp");
        dispatcher.forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String action = request.getParameter("action");

        ProfileBean profile = new ProfileBean();
        profile.setStudentID(request.getParameter("studentID"));
        profile.setName(request.getParameter("name"));
        profile.setProgramme(request.getParameter("programme"));
        profile.setEmail(request.getParameter("email"));
        profile.setHobbies(request.getParameter("hobbies"));
        profile.setIntroduction(request.getParameter("introduction"));

        if ("update".equals(action)) {
            String sql = "UPDATE Profile SET name = ?, programme = ?, email = ?, hobbies = ?, introduction = ? WHERE studentID = ?";
            try (Connection conn = getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {

                ps.setString(1, profile.getName());
                ps.setString(2, profile.getProgramme());
                ps.setString(3, profile.getEmail());
                ps.setString(4, profile.getHobbies());
                ps.setString(5, profile.getIntroduction());
                ps.setString(6, profile.getStudentID());
                ps.executeUpdate();

                request.setAttribute("profile", profile);
                request.setAttribute("statusMessage", "Profile updated successfully.");
                RequestDispatcher dispatcher = request.getRequestDispatcher("profile.jsp");
                dispatcher.forward(request, response);

            } catch (Exception e) {
                request.setAttribute("errorMessage", "Failed to update profile: " + e.getMessage());
                request.setAttribute("profile", profile);
                RequestDispatcher dispatcher = request.getRequestDispatcher("editProfile.jsp");
                dispatcher.forward(request, response);
            }
            return;
        }

        // Default POST: Insert new profile
        String sql = "INSERT INTO Profile (studentID, name, programme, email, hobbies, introduction) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, profile.getStudentID());
            ps.setString(2, profile.getName());
            ps.setString(3, profile.getProgramme());
            ps.setString(4, profile.getEmail());
            ps.setString(5, profile.getHobbies());
            ps.setString(6, profile.getIntroduction());
            ps.executeUpdate();

            request.setAttribute("profile", profile);
            request.setAttribute("statusMessage", "Profile saved successfully.");
            RequestDispatcher dispatcher = request.getRequestDispatcher("profile.jsp");
            dispatcher.forward(request, response);

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Failed to save profile: " + e.getMessage());
            RequestDispatcher dispatcher = request.getRequestDispatcher("profile.jsp");
            dispatcher.forward(request, response);
        }
    }
}