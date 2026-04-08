<%@ page import="com.Bakery1.models.Users" %>
<%@ page session="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <title>Update Profile | Bakery System</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #ff6b6b;
            --secondary-color: #4ecdc4;
            --success-color: #28a745;
            --dark-color: #333;
            --light-color: #f8f9fa;
            --border-radius: 10px;
            --box-shadow: 0 4px 12px rgba(0,0,0,0.1);
            --overlay-color: rgba(0, 0, 0, 0.7);
        }
        
        body {
            font-family: 'Poppins', sans-serif;
            color: #444;
            min-height: 100vh;
            position: relative;
            padding-top: 20px;
            padding-bottom: 20px;
            margin: 0;
            background-color: #000;
        }
        
        /* Background image and overlay */
        .bg-container {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: -1;
            overflow: hidden;
        }
        
        .bg-image {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: url('images/1.jpg');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            filter: brightness(0.7) contrast(1.1);
        }
        
        .bg-overlay {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(
                135deg, 
                rgba(0, 0, 0, 0.85) 0%, 
                rgba(0, 0, 0, 0.7) 40%, 
                rgba(0, 0, 0, 0.6) 100%
            );
            backdrop-filter: blur(3px);
        }
        
        .container {
            position: relative;
            z-index: 1;
            max-width: 900px;
        }
        
        .update-card {
            background-color: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            border-radius: var(--border-radius);
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.3);
            overflow: hidden;
            margin-bottom: 30px;
            transition: transform 0.3s, box-shadow 0.3s;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .update-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.4);
        }
        
        .update-header {
            background: linear-gradient(135deg, #28a745, #20c997);
            color: white;
            padding: 25px;
            text-align: center;
            position: relative;
            border-bottom: 3px solid rgba(255, 255, 255, 0.2);
        }
        
        .update-body {
            padding: 25px;
        }
        
        .form-label {
            font-weight: 600;
            color: var(--dark-color);
            font-size: 0.85rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 8px;
        }
        
        .form-control {
            border-radius: 8px;
            padding: 10px 15px;
            background-color: rgba(255, 255, 255, 0.8);
            border: 1px solid rgba(0, 0, 0, 0.1);
            transition: all 0.3s;
        }
        
        .form-control:focus {
            box-shadow: 0 0 0 3px rgba(40, 167, 69, 0.25);
            border-color: var(--success-color);
            background-color: #fff;
        }
        
        .btn {
            border-radius: 30px;
            padding: 10px 20px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: all 0.3s;
            border: none;
        }
        
        .btn-success {
            background: linear-gradient(135deg, #28a745, #20c997);
            box-shadow: 0 4px 10px rgba(40, 167, 69, 0.3);
        }
        
        .btn-success:hover {
            background: linear-gradient(135deg, #218838, #1e9e85);
            box-shadow: 0 6px 15px rgba(40, 167, 69, 0.5);
            transform: translateY(-3px);
        }
        
        .btn-secondary {
            background: linear-gradient(135deg, #6c757d, #495057);
            box-shadow: 0 4px 10px rgba(108, 117, 125, 0.3);
        }
        
        .btn-secondary:hover {
            background: linear-gradient(135deg, #5a6268, #343a40);
            box-shadow: 0 6px 15px rgba(108, 117, 125, 0.5);
            transform: translateY(-3px);
        }
        
        .system-info {
            background-color: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            padding: 12px;
            border-radius: var(--border-radius);
            margin-bottom: 20px;
            font-size: 0.8rem;
            color: #495057;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .footer-info {
            color: white;
            text-align: center;
            padding: 12px;
            margin-top: 20px;
            background-color: rgba(0, 0, 0, 0.6);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            border-radius: var(--border-radius);
            border: 1px solid rgba(255, 255, 255, 0.1);
            font-size: 0.85rem;
        }
        
        .input-group-text {
            background-color: rgba(40, 167, 69, 0.1);
            border: 1px solid rgba(0, 0, 0, 0.1);
            border-right: none;
            color: var(--success-color);
        }
        
        .form-floating label {
            color: #666;
        }
        
        @media (max-width: 768px) {
            .system-info {
                flex-direction: column;
                gap: 8px;
                text-align: center;
            }
        }
    </style>
</head>
<body>
    <!-- Background container with overlay -->
    <div class="bg-container">
        <div class="bg-image"></div>
        <div class="bg-overlay"></div>
    </div>

    <div class="container">
        <%
            Users user = (Users) session.getAttribute("currentUser");
            if (user == null) {
                response.sendRedirect("Register.jsp?message=Please register first.");
                return;
            }                        
        %>
        
              <!-- Update Profile Card -->
        <div class="update-card">
            <!-- Update Header -->
            <div class="update-header">
                <div class="mb-3">
                    <i class="fas fa-user-edit fa-4x"></i>
                </div>
                <h3 class="mb-1">Update Your Profile</h3>
                <p class="mb-0 small">Make changes to your personal information</p>
            </div>
            
            <!-- Update Form Body -->
            <div class="update-body">
                <form action="UpdateServlet" method="post" id="updateForm">
                    <input type="hidden" name="originalEmail" value="<%= user.getEmail() %>">
                    
                    <div class="mb-3">
                        <label class="form-label"><i class="fas fa-user me-2"></i>Full Name</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-user"></i></span>
                            <input type="text" class="form-control" name="name" value="<%= user.getName() %>" required>
                        </div>
                    </div>
    
                    <div class="mb-3">
                        <label class="form-label"><i class="fas fa-map-marker-alt me-2"></i>Address</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-home"></i></span>
                            <input type="text" class="form-control" name="address" value="<%= user.getAddress() %>" required>
                        </div>
                    </div>
    
                    <div class="mb-3">
                        <label class="form-label"><i class="fas fa-city me-2"></i>City</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-city"></i></span>
                            <input type="text" class="form-control" name="city" value="<%= user.getCity() %>" required>
                        </div>
                    </div>
    
                    <div class="mb-3">
                        <label class="form-label"><i class="fas fa-phone me-2"></i>Phone Number</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-phone"></i></span>
                            <input type="text" class="form-control" name="phone" value="<%= user.getPhone() %>" required>
                        </div>
                    </div>
    
                    <div class="mb-3">
                        <label class="form-label"><i class="fas fa-envelope me-2"></i>Email Address</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-envelope"></i></span>
                            <input type="email" class="form-control" name="email" value="<%= user.getEmail() %>" required>
                        </div>
                    </div>
    
                    <div class="mb-4">
                        <label class="form-label"><i class="fas fa-lock me-2"></i>Password</label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="fas fa-lock"></i></span>
                            <input type="password" class="form-control" name="password" value="<%= user.getPassword() %>" required>
                            <button class="btn btn-outline-secondary" type="button" id="togglePassword">
                                <i class="fas fa-eye"></i>
                            </button>
                        </div>
                        <div class="form-text text-muted">Leave unchanged if you don't want to update your password</div>
                    </div>
    
                    <div class="d-grid gap-3 mt-4">
                        <button type="submit" class="btn btn-success">
                            <i class="fas fa-check-circle me-2"></i>Update Profile
                        </button>
                        <a href="profile.jsp" class="btn btn-secondary">
                            <i class="fas fa-arrow-left me-2"></i>Back to Profile
                        </a>
                    </div>
                </form>
            </div>
        </div>
        
        <!-- System Information Footer -->
        <div class="footer-info">
            <p class="mb-0">
                © 2025 Bakery System. All rights reserved. | User: <%= user.getName() %> 
            </p>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Add animations
        document.addEventListener('DOMContentLoaded', function() {
            // Form elements fade in
            const formElements = document.querySelectorAll('.mb-3');
            formElements.forEach((el, index) => {
                el.style.opacity = '0';
                el.style.transform = 'translateY(20px)';
                el.style.transition = 'opacity 0.5s ease, transform 0.5s ease';
                
                setTimeout(() => {
                    el.style.opacity = '1';
                    el.style.transform = 'translateY(0)';
                }, 100 * index);
            });
            
            // Toggle password visibility
            const togglePassword = document.querySelector('#togglePassword');
            const password = document.querySelector('input[name="password"]');
            
            togglePassword.addEventListener('click', function() {
                const type = password.getAttribute('type') === 'password' ? 'text' : 'password';
                password.setAttribute('type', type);
                this.querySelector('i').classList.toggle('fa-eye');
                this.querySelector('i').classList.toggle('fa-eye-slash');
            });
            
            // Form validation highlight
            const form = document.getElementById('updateForm');
            const inputs = form.querySelectorAll('input');
            
            inputs.forEach(input => {
                input.addEventListener('focus', function() {
                    this.closest('.input-group').style.boxShadow = '0 0 0 3px rgba(40, 167, 69, 0.25)';
                });
                
                input.addEventListener('blur', function() {
                    this.closest('.input-group').style.boxShadow = 'none';
                });
            });
        });
    </script>
</body>
</html>