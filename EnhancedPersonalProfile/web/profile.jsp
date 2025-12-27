<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.profile.ProfileBean" %>

<%
    ProfileBean profile = (ProfileBean) request.getAttribute("profile");
%>

<!DOCTYPE html>
<html>
    <head>
        <title>My Profile</title>
        <style>
            body {
                background-color: #000;
                font-family: Arial, sans-serif;
                color: #FFD700;
                margin: 0;
                padding: 0;
            }
            
            .view-link {
                display: inline-block;
                padding: 12px 25px;
                background-color: #FFD700;
                color: #000;
                text-decoration: none;
                font-weight: bold;
                border-radius: 6px;
                transition: all 0.3s ease;
            }

            .view-link:hover {
                background-color: #e6c200;
                transform: scale(1.05);
            }


            .container {
                max-width: 800px;
                margin: 50px auto;
                background: #111;
                padding: 30px;
                border-radius: 12px;
                box-shadow: 0 0 15px rgba(255, 215, 0, 0.4);
            }

            h1 {
                text-align: center;
                margin-bottom: 30px;
            }

            .profile-img {
                text-align: center;
                margin-bottom: 20px;
            }

            .profile-img img {
                width: 180px;
                height: 180px;
                object-fit: cover;
                border-radius: 50%;
                border: 3px solid #FFD700;
                transition: transform 0.3s ease;
            }

            .profile-img img:hover {
                transform: scale(1.1);
            }

            .info {
                margin: 15px 0;
                padding: 12px;
                border-bottom: 1px solid #333;
                transition: background 0.3s ease;
            }

            .info:hover {
                background-color: #1a1a1a;
            }

            .label {
                font-weight: bold;
                color: #fff;
            }
        </style>
    </head>
    <body>

        <div class="container">            

            <h1>Student Profile</h1>

            <div class="profile-img">
                <img src="<%= profile.getImagePath()%>" alt="Profile Image">
            </div>

            <div class="info">
                <span class="label">Student ID:</span>
                <%= profile.getStudentId()%>
            </div>

            <div class="info">
                <span class="label">Name:</span>
                <%= profile.getName()%>
            </div>

            <div class="info">
                <span class="label">Program:</span>
                <%= profile.getProgram()%>
            </div>

            <div class="info">
                <span class="label">Email:</span>
                <%= profile.getEmail()%>
            </div>

            <div class="info">
                <span class="label">Hobbies:</span>
                <%= profile.getHobbies()%>
            </div>

            <div class="info">
                <span class="label">Introduction:</span><br>
                <%= profile.getIntroduction()%>
            </div>

            <h2 style="text-align:center;">Search Profile by Student ID</h2>

            <form action="searchProfile.jsp" method="get" style="text-align:center; margin-top:20px;">
                <input type="text" name="studentId" placeholder="Enter Student ID" required
                       style="padding:10px; width:250px; border-radius:5px; border:none;">
                <br><br>
                <button type="submit"
                        style="padding:10px 25px; background:#FFD700; border:none;
                   font-weight:bold; cursor:pointer; border-radius:5px;">
                    Search
                </button>
            </form>
            
            <hr style="margin:40px 0; border-color:#333;">
            
            <div style="text-align:center; margin-top:30px;">
                <a href="viewProfiles.jsp" class="view-link">View All Profiles</a>
            </div>
        </div>

    </body>
</html>
