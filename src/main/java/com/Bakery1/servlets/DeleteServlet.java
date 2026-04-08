package com.Bakery1.servlets;

import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.*;
import java.util.*;

@WebServlet("/DeleteServlet")
public class DeleteServlet extends HttpServlet {

    private static final String FILE_NAME= "C:\\Users\\CHENUMI\\IdeaProjects\\bakery3\\src\\main\\java\\com\\Bakery1\\servlets\\LoginServlet.java";
            //FILE_NAME = "C:\\Users\\USER\\Desktop\\projectfinal\\bakery\\src\\main\\webapp\\WEB-INF\\users.txt";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        String email = request.getParameter("email");

        String filePath =  FILE_NAME;
        List<String> lines = new ArrayList<>();

        try (BufferedReader reader = new BufferedReader(new FileReader(filePath))) {
            String line;
            while ((line = reader.readLine()) != null) {
                if (!line.contains(email)) {
                    lines.add(line);
                }
            }
        }

        try (BufferedWriter writer = new BufferedWriter(new FileWriter(filePath))) {
            for (String l : lines) {
                writer.write(l);
                writer.newLine();
            }
        }

        request.getSession().invalidate(); // log out
        response.sendRedirect("delete1.jsp?message=Account deleted successfully.");
    }
}
