package com.Bakery1.servlets;

import com.Bakery1.models.Users;
import com.Bakery1.utils.FileManager;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;


    private static final String FILE_PATH="C:\\Users\\CHENUMI\\IdeaProjects\\bakery3\\src\\main\\java\\com\\Bakery1\\servlets\\LoginServlet.java";
            //FILE_PATH = "C:\\Users\\USER\\Desktop\\projectfinal\\bakery\\src\\main\\webapp\\WEB-INF\\users.txt";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("username");
        String password = request.getParameter("password");

        // Read users from file
        List<Users> users = FileManager.readUsersAsObjects(FILE_PATH);

        // Check credentials
        for (Users user : users) {
            if ((user.getEmail().equals(email) || user.getName().equals(email)) && user.getPassword().equals(password)) {
                HttpSession session = request.getSession();
                session.setAttribute("currentUser", user);
                response.sendRedirect(request.getContextPath() + "/home.jsp");
                return;
            }
        }

        // If login failed
        response.sendRedirect(request.getContextPath() + "/login.jsp?error=Invalid+email,+username+or+password.");
    }
}
