/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package com.profile;

/**
 *
 * @author USER
 */

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

@MultipartConfig
public class ProfileServlet extends HttpServlet {

    private String DB_URL = "jdbc:derby://localhost:1527/studProfiles";
    private String DB_USER = "app";
    private String DB_PASS = "app";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String studentId = request.getParameter("studentId");
        String name = request.getParameter("name");
        String program = request.getParameter("program");
        String email = request.getParameter("email");
        String hobbies = request.getParameter("hobbies");
        String introduction = request.getParameter("introduction");

        Part part = request.getPart("profileImage");
        String imagePath = "";

        if (part != null && part.getSize() > 0) {
            String fileName = System.currentTimeMillis() + "_" + part.getSubmittedFileName();

            String uploadDir = getServletContext().getRealPath("/") + "uploads";
            File dir = new File(uploadDir);
            if (!dir.exists()) dir.mkdir();

            Files.copy(part.getInputStream(), new File(uploadDir, fileName).toPath());
            imagePath = "uploads/" + fileName;
        }

        ProfileBean profile = new ProfileBean();
        profile.setStudentId(studentId);
        profile.setName(name);
        profile.setProgram(program);
        profile.setEmail(email);
        profile.setHobbies(hobbies);
        profile.setIntroduction(introduction);
        profile.setImagePath(imagePath);

        // database
        try {
            Connection con = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);

            String sql = "INSERT INTO PROFILE (STUD_ID, NAME, PROGRAM, EMAIL, HOBBIES, INTRODUCTION, IMAGE) "
                       + "VALUES (?, ?, ?, ?, ?, ?, ?)";

            PreparedStatement pst = con.prepareStatement(sql);
            pst.setString(1, studentId);   
            pst.setString(2, name);        
            pst.setString(3, program);
            pst.setString(4, email);
            pst.setString(5, hobbies);
            pst.setString(6, introduction);
            pst.setString(7, imagePath);

            pst.executeUpdate();
            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }

        request.setAttribute("profile", profile);
        request.getRequestDispatcher("profile.jsp").forward(request, response);
    }
}
