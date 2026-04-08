<%@ page import="java.util.*, com.Bakery1.utils.FeedbackFileManager" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Feedback | Bakery System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #ff6b6b;
            --secondary-color: #4ecdc4;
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
            padding: 40px 0;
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
            margin: 0 auto;
            padding: 0 20px;
        }
        
        /* System info bar at the top */
        .system-info-bar {
            background-color: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            border-radius: var(--border-radius);
            margin-bottom: 15px;
            padding: 10px 15px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: rgba(255, 255, 255, 0.8);
            font-size: 0.75rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }
        
        .system-info-bar .date-time {
            display: flex;
            align-items: center;
        }
        
        .system-info-bar .date-time i {
            margin-right: 6px;
            font-size: 0.8rem;
        }
        
        .system-info-bar .user-login {
            display: flex;
            align-items: center;
        }
        
        .system-info-bar .user-login i {
            margin-right: 6px;
            font-size: 0.8rem;
        }
        
        .feedback-container {
            background-color: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            border-radius: var(--border-radius);
            box-shadow: 0 8px 30px rgba(0, 0, 0, 0.3);
            overflow: hidden;
            transition: transform 0.3s, box-shadow 0.3s;
            border: 1px solid rgba(255, 255, 255, 0.1);
            margin-bottom: 20px;
        }
        
        .feedback-container:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.4);
        }
        
        .feedback-header {
            background: linear-gradient(135deg, #4ecdc4, #2dbeb1);
            color: white;
            padding: 20px 25px;
            text-align: center;
            position: relative;
            border-bottom: 3px solid rgba(255, 255, 255, 0.2);
        }
        
        .feedback-body {
            padding: 25px;
        }
        
        /* Table styles */
        .feedback-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            border-radius: 8px;
            overflow: hidden;
            background-color: white;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
        }
        
        .feedback-table thead th {
            background: linear-gradient(135deg, #4ecdc4, #2dbeb1);
            color: white;
            padding: 15px;
            text-align: left;
            font-weight: 600;
            border: none;
        }
        
        .feedback-table thead th:first-child {
            border-top-left-radius: 8px;
        }
        
        .feedback-table thead th:last-child {
            border-top-right-radius: 8px;
        }
        
        .feedback-table tbody tr {
            transition: all 0.2s ease;
        }
        
        .feedback-table tbody tr:hover {
            background-color: rgba(78, 205, 196, 0.05);
            transform: translateY(-2px);
        }
        
        .feedback-table tbody td {
            padding: 15px;
            border-bottom: 1px solid #f0f0f0;
            vertical-align: middle;
        }
        
        .feedback-table tbody tr:last-child td {
            border-bottom: none;
        }
        
        .feedback-table tbody td:first-child {
            font-weight: 600;
            color: var(--dark-color);
        }
        
        .feedback-date {
            font-size: 0.85rem;
            color: #777;
        }
        
        .feedback-content {
            position: relative;
            padding-left: 10px;
        }
        
        .feedback-content::before {
            content: "";
            position: absolute;
            left: 0;
            top: 50%;
            transform: translateY(-50%);
            height: 70%;
            width: 3px;
            background-color: var(--secondary-color);
            border-radius: 3px;
        }
        
        .no-feedback {
            text-align: center;
            padding: 30px;
            color: #6c757d;
            background-color: rgba(255, 255, 255, 0.7);
            border-radius: var(--border-radius);
        }
        
        .no-feedback i {
            font-size: 3rem;
            margin-bottom: 15px;
            color: #adb5bd;
        }
        
        .btn {
            border-radius: 30px;
            padding: 12px 25px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 1px;
            transition: all 0.3s;
            border: none;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
        }
        
        .btn i {
            margin-right: 8px;
        }
        
        .btn-primary {
            background: linear-gradient(135deg, #4ecdc4, #2dbeb1);
            box-shadow: 0 4px 10px rgba(78, 205, 196, 0.3);
            color: white;
        }
        
        .btn-primary:hover {
            background: linear-gradient(135deg, #2dbeb1, #26a69a);
            box-shadow: 0 6px 15px rgba(78, 205, 196, 0.5);
            transform: translateY(-3px);
            color: white;
        }
        
        .btn-secondary {
            background: linear-gradient(135deg, #6c757d, #495057);
            box-shadow: 0 4px 10px rgba(108, 117, 125, 0.3);
            color: white;
            text-decoration: none;
            margin-left: 10px;
        }
        
        .btn-secondary:hover {
            background: linear-gradient(135deg, #5a6268, #343a40);
            box-shadow: 0 6px 15px rgba(108, 117, 125, 0.5);
            transform: translateY(-3px);
            color: white;
        }
        
        .action-buttons {
            display: flex;
            justify-content: center;
            margin-top: 20px;
            gap: 10px;
        }
        
        .feedback-count-badge {
            display: inline-block;
            background-color: white;
            color: var(--secondary-color);
            border-radius: 50px;
            padding: 5px 15px;
            font-weight: 600;
            font-size: 0.9rem;
            margin-left: 10px;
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
        
        @media (max-width: 768px) {
            .system-info-bar {
                flex-direction: column;
                gap: 5px;
                text-align: center;
            }
            
            .action-buttons {
                flex-direction: column;
            }
            
            .btn {
                margin: 5px 0;
                width: 100%;
            }
            
            .btn-secondary {
                margin-left: 0;
            }
            
            .feedback-table thead {
                display: none;
            }
            
            .feedback-table tbody, .feedback-table tr, .feedback-table td {
                display: block;
                width: 100%;
            }
            
            .feedback-table tr {
                margin-bottom: 15px;
                border: 1px solid #e0e0e0;
                border-radius: 8px;
            }
            
            .feedback-table td {
                text-align: right;
                padding-left: 50%;
                position: relative;
            }
            
            .feedback-table td::before {
                content: attr(data-label);
                position: absolute;
                left: 15px;
                width: 45%;
                padding-right: 10px;
                text-align: left;
                font-weight: 600;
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
        <div class="feedback-container">
            <!-- Feedback Header -->
            <div class="feedback-header">
                <div class="mb-3">
                    <i class="fas fa-comments fa-3x"></i>
                </div>
                <h3 class="mb-1">Customer Feedback
                <%
                    String filePath = "C:\\Users\\USER\\Desktop\\projectfinal\\bakery\\src\\main\\webapp\\feedbacks.txt";
                    List<String> feedbacks = FeedbackFileManager.getAllFeedback(filePath);
                    int feedbackCount = feedbacks.size();
                %>
                <span class="feedback-count-badge">
                    <%= feedbackCount %> <%= feedbackCount != 1 ? "Entries" : "Entry" %>
                </span>
                </h3>
                <p class="mb-0 small">What our customers are saying about us</p>
            </div>
            
            <!-- Feedback Body -->
            <div class="feedback-body">
                <% if (feedbacks.isEmpty()) { %>
                    <div class="no-feedback">
                        <i class="fas fa-comment-slash"></i>
                        <p>No feedback submitted yet. Be the first to share your thoughts!</p>
                    </div>
                <% } else { %>
                    <div class="table-responsive">
                        <table class="feedback-table">
                            <thead>
                                <tr>
                                    
                                    <th style="width: 70%;">Feedback</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                for (String feedback : feedbacks) {
                                    // Extract name from feedback (assuming format "Name: Message")
                                    String name = "Customer";
                                    String message = feedback;
                                    
                                    if (feedback.contains(":")) {
                                        String[] parts = feedback.split(":", 2);
                                        name = parts[0].trim();
                                        message = parts[1].trim();
                                    }
                                %>
                                <tr>
                                    
                                    <td data-label="Feedback" class="feedback-content"><%= message %></td>
                                </tr>
                                <% } %>
                            </tbody>
                        </table>
                    </div>
                <% } %>
                
                <div class="action-buttons">
                    <a href="feedback.jsp" class="btn btn-primary">
                        <i class="fas fa-plus-circle"></i>Add New Feedback
                    </a>
                    <a href="index.jsp" class="btn btn-secondary">
                        <i class="fas fa-arrow-left"></i>Back to Home
                    </a>
                </div>
            </div>
        </div>
        
        <!-- Footer Info -->
        <div class="footer-info">
            <p class="mb-0">
                © 2025 Bakery System. All Rights Reserved.
            