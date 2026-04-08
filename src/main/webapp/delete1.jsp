<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Account Deleted</title>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
    <style>
        body {
            background-image: url('images/1.jpg');
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            background-attachment: fixed;
            height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            position: relative;
        }
        
        body::before {
            content: '';
            position: absolute;
            top: 0;
            right: 0;
            bottom: 0;
            left: 0;
            background: rgba(255, 255, 255, 0.6); /* Increased opacity and changed to white background */
            z-index: 0;
        }
        
        .glass-container {
            background-color: rgba(255, 255, 255, 0.75);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            box-shadow: 0 8px 32px rgba(31, 38, 135, 0.2);
            border: 1px solid rgba(255, 255, 255, 0.18);
            padding: 3rem;
            max-width: 550px;
            width: 90%;
            transition: all 0.3s ease;
            position: relative;
            z-index: 1;
        }
        
        .glass-container:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(31, 38, 135, 0.25);
        }
        
        .success-icon {
            font-size: 4rem;
            color: #28a745;
            margin-bottom: 1.5rem;
        }
        
        h3 {
            font-weight: 600;
            color: #0d6efd;
            margin-bottom: 1rem;
        }
        
        p {
            color: #495057;
            font-size: 1.1rem;
            margin-bottom: 1.5rem;
        }
        
        .btn-primary {
            background-color: #0d6efd;
            border: none;
            padding: 0.7rem 2rem;
            font-weight: 500;
            border-radius: 30px;
            box-shadow: 0 4px 15px rgba(13, 110, 253, 0.3);
            transition: all 0.3s ease;
        }
        
        .btn-primary:hover {
            background-color: #0b5ed7;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(13, 110, 253, 0.4);
        }
        
        .info-footer {
            position: absolute;
            bottom: 15px;
            right: 15px;
            color: #333;  /* Changed to dark color since background is now lighter */
            background-color: rgba(255, 255, 255, 0.8);
            padding: 8px 15px;
            border-radius: 20px;
            font-size: 0.8rem;
            backdrop-filter: blur(5px);
            z-index: 1;
            border: 1px solid rgba(0, 0, 0, 0.1);
        }
        
        .btn-outline-secondary {
            background-color: rgba(255, 255, 255, 0.2);
            color: #6c757d;
            border: 1px solid #6c757d;
            backdrop-filter: blur(5px);
            transition: all 0.3s ease;
        }
        
        .btn-outline-secondary:hover {
            background-color: #6c757d;
            color: white;
            transform: translateY(-2px);
        }
    </style>
</head>
<body>
    <div class="glass-container text-center">
        <div class="success-icon">
            <i class="fas fa-check-circle"></i>
        </div>
        <h3>Profile Deleted Successfully!</h3>
        <p>Your account and all associated data have been completely removed from our system.</p>
        <p class="small text-muted mb-4">Thank you for using our services. We hope to see you again soon!</p>
        <div class="d-flex justify-content-center gap-3">
            <a href="Register.jsp" class="btn btn-primary">
                <i class="fas fa-user-plus me-2"></i>Create New Account
            </a>
            <a href="index.jsp" class="btn btn-outline-secondary">
                <i class="fas fa-home me-2"></i>Home
            </a>
        </div>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>