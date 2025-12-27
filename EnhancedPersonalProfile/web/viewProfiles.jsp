<%-- 
    Document   : viewProfiles
    Created on : Dec 25, 2025, 8:48:38 PM
    Author     : USER
--%>

<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
    <head>
        <title>All Student Profiles</title>

        <style>
            body {
                background-color: #000;
                color: #FFD700;
                font-family: Arial, sans-serif;
                margin: 0;
                padding: 30px;
            }

            h1 {
                text-align: center;
                margin-bottom: 30px;
            }

            table {
                width: 100%;
                border-collapse: collapse;
                background-color: #111;
            }

            th, td {
                padding: 12px;
                text-align: left;
                border-bottom: 1px solid #333;
            }

            th {
                background-color: #FFD700;
                color: #000;
            }

            tr {
                transition: background-color 0.3s ease;
            }

            tr:hover {
                background-color: #1a1a1a;
            }

            img {
                width: 80px;
                height: 80px;
                object-fit: cover;
                border-radius: 50%;
                border: 2px solid #FFD700;
            }
        </style>
    </head>

    <body>

        <h1>All Student Profiles</h1>

        <table>
            <tr>
                <th>Image</th>
                <th>Student ID</th>
                <th>Name</th>
                <th>Program</th>
                <th>Email</th>
                <th>Hobbies</th>
            </tr>

            <%
                String url = "jdbc:derby://localhost:1527/studProfiles";
                String user = "app";
                String pass = "app";

                try {
                    Connection con = DriverManager.getConnection(url, user, pass);

                    String sql = "SELECT * FROM PROFILE";
                    Statement stmt = con.createStatement();
                    ResultSet rs = stmt.executeQuery(sql);

                    while (rs.next()) {
            %>
            <tr>
                <td>
                    <img src="<%= rs.getString("IMAGE")%>">
                </td>
                <td><%= rs.getString("STUD_ID")%></td>
                <td><%= rs.getString("NAME")%></td>
                <td><%= rs.getString("PROGRAM")%></td>
                <td><%= rs.getString("EMAIL")%></td>
                <td><%= rs.getString("HOBBIES")%></td>                
            </tr>
            <%
                    }
                    con.close();
                } catch (Exception e) {
                    out.println("Error: " + e.getMessage());
                }
            %>


        </table>

    </body>
</html>
