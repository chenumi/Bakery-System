<%@ page import="java.util.*, com.Bakery1.models.Users" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        /* Base styles */
        body {
            font-family: 'Poppins', 'Helvetica Neue', Arial, sans-serif;
            margin: 0;
            padding: 0;
            background-image: url('images/1.jpg');
            background-size: cover;
            background-attachment: fixed;
            background-position: center;
            position: relative;
            color: #333;
            line-height: 1.6;
        }
        
        /* White transparent overlay */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(255, 255, 255, 0.85);
            z-index: -1;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        
        /* Header styles */
        .dashboard-header {
            background: linear-gradient(to right, #ff5252, #ff7676);
            color: white;
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 30px;
            box-shadow: 0 4px 15px rgba(255, 82, 82, 0.3);
            display: flex;
            justify-content: space-between;
            align-items: center;
            opacity: 1; /* Start visible instead of fading in */
        }
        
        .header-title {
            font-size: 2.2em;
            margin: 0;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
            font-weight: 600;
        }
        
        .header-right {
            display: flex;
            align-items: center;
        }
        
        .user-info {
            text-align: right;
            margin-right: 25px;
            font-size: 0.95em;
        }
        
        .user-info p {
            margin: 5px 0;
            padding: 0;
            width: auto;
        }
        
        .user-login {
            font-weight: bold;
            font-size: 1.1em;
        }
        
        .logout-btn {
            background-color: white;
            color: #ff5252;
            padding: 10px 20px;
            border: none;
            border-radius: 50px;
            cursor: pointer;
            font-weight: bold;
            display: flex;
            align-items: center;
            transition: all 0.3s ease;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
            text-decoration: none;
        }
        
        .logout-btn i {
            margin-right: 8px;
        }
        
        .logout-btn:hover {
            background-color: #ffecec;
            transform: translateY(-2px) scale(1.05);
            box-shadow: 0 6px 12px rgba(0, 0, 0, 0.15);
            color: #ff3333;
        }
        
        /* Section styling */
        .section {
            background-color: rgba(255, 255, 255, 0.95);
            border-radius: 12px;
            padding: 25px;
            margin-bottom: 30px;
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.08);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .section:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 24px rgba(255, 82, 82, 0.15);
        }
        
        h2 {
            color: #ff5252;
            font-size: 1.8em;
            margin-top: 0;
            margin-bottom: 20px;
            text-align: center;
            position: relative;
            font-weight: 600;
        }
        
        h2:after {
            content: '';
            display: block;
            width: 80px;
            height: 4px;
            background: linear-gradient(to right, #ff5252, #ff7676);
            margin: 10px auto 0;
            border-radius: 2px;
        }
        
        /* Table styles */
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
            background-color: white;
            border-radius: 8px;
            overflow: hidden;
            box-shadow: 0 0 0 1px rgba(0, 0, 0, 0.05);
        }
        
        th {
            background: linear-gradient(to right, #ff5252, #ff7676);
            color: white;
            padding: 16px;
            text-align: left;
            font-weight: 600;
            font-size: 0.95em;
        }
        
        td {
            padding: 16px;
            border-bottom: 1px solid #f0f0f0;
            transition: all 0.3s ease;
        }
        
        tr:nth-child(even) {
            background-color: #fefafa;
        }
        
        tr:hover {
            background-color: #fff5f5;
            transform: scale(1.01);
            transition: all 0.3s ease;
        }
        
        tr:last-child td {
            border-bottom: none;
        }
        
        /* Form styles */
        .form-section {
            background-color: white;
            border-radius: 12px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.08);
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .form-section:hover {
            box-shadow: 0 12px 24px rgba(255, 82, 82, 0.15);
            transform: translateY(-5px);
        }
        
        form {
            display: grid;
            grid-template-columns: 1fr 1fr;
            grid-gap: 20px;
        }
        
        .form-group {
            margin-bottom: 15px;
        }
        
        .full-width {
            grid-column: 1 / span 2;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-weight: 500;
        }
        
        input[type="text"], input[type="email"], input[type="password"] {
            width: 100%;
            padding: 13px 15px;
            border: 1px solid #e0e0e0;
            border-radius: 8px;
            box-sizing: border-box;
            transition: all 0.3s ease;
            font-size: 16px;
            background-color: #fbfbfb;
        }
        
        input[type="text"]:focus, input[type="email"]:focus, input[type="password"]:focus {
            border-color: #ff7676;
            box-shadow: 0 0 0 3px rgba(255, 82, 82, 0.1);
            outline: none;
            background-color: white;
        }
        
        button {
            background: linear-gradient(to right, #ff5252, #ff7676);
            color: white;
            padding: 14px 20px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 16px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            box-shadow: 0 4px 8px rgba(255, 82, 82, 0.2);
        }
        
        button:hover {
            background: linear-gradient(to right, #ff3333, #ff4d4d);
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 8px 15px rgba(255, 82, 82, 0.3);
        }
        
        /* Delete button special style */
        .action-btn {
            padding: 8px 16px;
            font-size: 14px;
            margin: 0;
            background: linear-gradient(to right, #ff7676, #ff9999);
            border-radius: 6px;
        }
        
        .action-btn:hover {
            background: linear-gradient(to right, #ff3333, #ff5252);
            transform: translateY(-2px) scale(1.08);
        }
        
        /* Message styles */
        .message {
            text-align: center;
            padding: 18px;
            margin: 20px 0;
            border-radius: 8px;
            animation: fadeIn 0.5s ease-in-out;
            background-color: #e8f5e9;
            border-left: 5px solid #4CAF50;
            color: #2e7d32;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.05);
            font-weight: 500;
        }
        
        /* Animations - only on hover */
        @keyframes fadeIn {
            from { opacity: 0; }
            to { opacity: 1; }
        }
        
        @keyframes popUpEffect {
            0% { transform: scale(1); }
            50% { transform: scale(1.08); }
            100% { transform: scale(1.05); }
        }
        
        /* No users found style */
        .no-data {
            text-align: center;
            padding: 30px;
            color: #888;
            font-style: italic;
        }
        
        /* Submit button styles */
        .submit-btn {
            width: 100%;
            transition: all 0.3s ease;
        }
        
        .submit-btn:hover {
            animation: popUpEffect 0.3s forwards;
            background: linear-gradient(to right, #ff1a1a, #ff3333);
        }
    </style>
</head>
<body>
<div class="container">
    <!-- Header with Logout -->
    <div class="dashboard-header">
        <h1 class="header-title">Bakery User Management</h1>
        <div class="header-right">
            
            <a href="logout.jsp" class="logout-btn">
                <i class="fas fa-sign-out-alt"></i> Logout
            </a>
        </div>
    </div>

    <!-- User List Section -->
    <div class="section">
        <h2>User List</h2>
        <table>
            <tr>
                <th>Name</th>
                <th>Address</th>
                <th>City</th>
                <th>Phone</th>
                <th>Email</th>
                <th>Password</th>
                <th>Action</th>
            </tr>
            <%
                List<Users> users = (List<Users>) request.getAttribute("users");
                if (users != null && !users.isEmpty()) {
                    for (Users user : users) {
            %>
                <tr>
                    <td><%= user.getName() %></td>
                    <td><%= user.getAddress() %></td>
                    <td><%= user.getCity() %></td>
                    <td><%= user.getPhone() %></td>
                    <td><%= user.getEmail() %></td>
                    <td><%= user.getPassword() %></td>
                    <td>
                        <!-- Delete Form -->
                        <form action="AdminUserServlet" method="post" style="display:inline; margin:0; padding:0; box-shadow:none; background:none;">
                            <input type="hidden" name="email" value="<%= user.getEmail() %>">
                            <input type="hidden" name="action" value="delete">
                            <button type="submit" class="action-btn">Delete</button>
                        </form>
                    </td>
                </tr>
            <%
                    }
                } else {
            %>
                <tr>
                    <td colspan="7" class="no-data">No users found in the system</td>
                </tr>
            <%
                }
            %>
        </table>
    </div>

    <!-- Add User Form Section -->
    <div class="form-section">
        <h2>Add User</h2>
        <form action="AdminUserServlet" method="post">
            <input type="hidden" name="action" value="add">
            
            <div class="form-group">
                <label for="add-name">Name</label>
                <input type="text" id="add-name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="add-address">Address</label>
                <input type="text" id="add-address" name="address" required>
            </div>
            
            <div class="form-group">
                <label for="add-city">City</label>
                <input type="text" id="add-city" name="city" required>
            </div>
            
            <div class="form-group">
                <label for="add-phone">Phone</label>
                <input type="text" id="add-phone" name="phone" required>
            </div>
            
            <div class="form-group">
                <label for="add-email">Email</label>
                <input type="email" id="add-email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="add-password">Password</label>
                <input type="password" id="add-password" name="password" required>
            </div>
            
            <div class="form-group full-width">
                <button type="submit" class="submit-btn">Add User</button>
            </div>
        </form>
    </div>

    <!-- Edit User Form Section -->
    <div class="form-section">
        <h2>Edit User</h2>
        <form action="AdminUserServlet" method="post">
            <input type="hidden" name="action" value="update">
            
            <div class="form-group">
                <label for="edit-name">Name</label>
                <input type="text" id="edit-name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="edit-address">Address</label>
                <input type="text" id="edit-address" name="address" required>
            </div>
            
            <div class="form-group">
                <label for="edit-city">City</label>
                <input type="text" id="edit-city" name="city" required>
            </div>
            
            <div class="form-group">
                <label for="edit-phone">Phone</label>
                <input type="text" id="edit-phone" name="phone" required>
            </div>
            
            <div class="form-group">
                <label for="edit-email">Email</label>
                <input type="email" id="edit-email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="edit-password">Password</label>
                <input type="password" id="edit-password" name="password" required>
            </div>
            
            <div class="form-group full-width">
                <button type="submit" class="submit-btn">Update User</button>
            </div>
        </form>
    </div>

    <%-- Show messages --%>
    <%
        String message = (String) request.getAttribute("message");
        if (message != null) {
    %>
        <div class="message"><i class="fas fa-check-circle"></i> <%= message %></div>
    <%
        }
    %>
</div>
</body>
</html>