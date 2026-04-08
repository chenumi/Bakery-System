<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Admin Login</title>
    <meta charset="UTF-8">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background: linear-gradient(rgba(255, 255, 255, 0.6), rgba(255, 255, 255, 0.6)),
                        url('images/1.jpg') center/cover fixed;
            min-height: 100vh;
        }
        .admin-card {
            max-width: 450px;
            border-radius: 15px;
            animation: fadeIn 0.6s ease-out;
            background: rgba(255, 255, 255, 0.85);
            padding: 2rem;
        }
        .form-title {
            color: #ff4d4d;
            font-weight: 700;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
            font-size: 2rem;
        }
        .form-control {
            padding: 0.75rem 0.75rem 0.75rem 0.75rem;
            font-size: 1rem;
        }
        .form-control:focus {
            border-color: #ff4d4d;
            box-shadow: 0 0 0 0.25rem rgba(255, 77, 77, 0.25);
        }
        .btn-admin {
            background: #ff4d4d;
            color: white;
            padding: 0.75rem 0;
            font-weight: 600;
            transition: all 0.3s ease;
            font-size: 1.1rem;
        }
        .btn-admin:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 77, 77, 0.3);
            background: #ff3333;
            color: white;
        }
        .btn-outline-admin {
            color: #ff4d4d;
            border-color: #ff4d4d;
            transition: all 0.3s ease;
            padding: 0.5rem 0;
            font-size: 1rem;
        }
        .btn-outline-admin:hover {
            background-color: #ff4d4d;
            color: white;
            transform: translateY(-2px);
        }
        .system-info {
            position: absolute;
            bottom: 10px;
            right: 10px;
            color: rgba(0, 0, 0, 0.7);
            font-size: 0.8rem;
        }
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px) scale(0.95); }
            to { opacity: 1; transform: translateY(0) scale(1); }
        }
        .navigation-buttons {
            display: flex;
            justify-content: space-between;
            gap: 15px;
            margin-top: 1.5rem;
        }
        .navigation-buttons .btn {
            flex: 1;
        }
        .form-label {
            font-size: 1rem;
        }
        .form-floating > label {
            padding-top: 0.75rem;
        }
    </style>
</head>
<body class="d-flex justify-content-center align-items-center">
    <div class="admin-card card shadow-lg">
        <h3 class="form-title text-center mb-4">Admin Portal</h3>

        <form action="AdminLoginServlet" method="post">
            <div class="form-floating mb-4">
                <input type="text" class="form-control" name="username" id="username" placeholder="Admin Username" required>
                <label for="username">Admin Username</label>
            </div>

            <div class="form-floating mb-4">
                <input type="password" class="form-control" name="password" id="password" placeholder="Password" required>
                <label for="password">Password</label>
            </div>

            <button type="submit" class="btn btn-admin btn-lg w-100 mb-4">
                <i class="fas fa-lock me-2"></i>Secure Login
            </button>
            
            <div class="navigation-buttons">
                <a href="index.jsp" class="btn btn-outline-admin">
                    <i class="fas fa-home me-1"></i>Home
                </a>
                <a href="login.jsp" class="btn btn-outline-admin">
                    <i class="fas fa-user me-1"></i>User Login
                </a>
            </div>

            <% String error = request.getParameter("error");
               if (error != null) { %>
                <div class="mt-4 alert alert-danger text-center">
                    <%= error %>
                </div>
            <% } %>
        </form>
    </div>
    
    

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script src="https://kit.fontawesome.com/your-kit-code.js"></script>
</body>
</html>