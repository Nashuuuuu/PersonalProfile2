<%-- 
    Document   : searchProfile
    Created on : Dec 25, 2025, 8:57:16 PM
    Author     : USER
--%>
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
    <head>
        <title>Search Profile</title>

        <style>
            body {
                background-color: #000;
                color: #FFD700;
                font-family: Arial, sans-serif;
                padding: 40px;
            }

            .card {
                max-width: 600px;
                margin: auto;
                background: #111;
                padding: 30px;
                border-radius: 10px;
                box-shadow: 0 0 15px rgba(255,215,0,0.4);
            }

            img {
                width: 150px;
                height: 150px;
                object-fit: cover;
                border-radius: 50%;
                border: 3px solid #FFD700;
                display: block;
                margin: 0 auto 20px;
            }

            .info {
                margin: 10px 0;
            }

            .label {
                font-weight: bold;
                color: #fff;
            }
        </style>
    </head>

    <body>

        <%
            String studentId = request.getParameter("studentId");

            String url = "jdbc:derby://localhost:1527/studProfiles";
            String user = "app";
            String pass = "app";

            boolean found = false;

            try {
                Connection con = DriverManager.getConnection(url, user, pass);

                String sql = "SELECT * FROM PROFILE WHERE STUD_ID = ?";
                PreparedStatement ps = con.prepareStatement(sql);
                ps.setString(1, studentId);

                ResultSet rs = ps.executeQuery();

                if (rs.next()) {
                    found = true;
        %>

        <div class="card">
            <img src="<%= rs.getString("IMAGE")%>">

            <div class="info">
                <span class="label">Student ID:</span>
                <%= rs.getString("STUD_ID")%>
            </div>

            <div class="info">
                <span class="label">Name:</span>
                <%= rs.getString("NAME")%>
            </div>

            <div class="info">
                <span class="label">Program:</span>
                <%= rs.getString("PROGRAM")%>
            </div>

            <div class="info">
                <span class="label">Email:</span>
                <%= rs.getString("EMAIL")%>
            </div>

            <div class="info">
                <span class="label">Hobbies:</span>
                <%= rs.getString("HOBBIES")%>
            </div>

            <div class="info">
                <span class="label">Introduction:</span><br>
                <%= rs.getString("INTRODUCTION")%>
            </div>
        </div>

        <%
                }
                con.close();
            } catch (Exception e) {
                out.println("Error: " + e.getMessage());
            }

            if (!found) {
        %>

        <h2 style="text-align:center;">Profile Not Found ❌</h2>

        <%
            }
        %>

    </body>
</html>
