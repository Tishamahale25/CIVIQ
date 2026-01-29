<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.examportal.model.MockTest" %>
<%@ page import="com.examportal.model.Exam" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mock Tests - Exam Portal</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            color: #333;
        }

        .header {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            padding: 20px 0;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
        }

        .header-content {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 2rem;
            font-weight: bold;
            background: linear-gradient(45deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .back-btn {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 25px;
            transition: all 0.3s ease;
            font-weight: 600;
        }

        .back-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }

        .container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .page-header {
            text-align: center;
            margin-bottom: 40px;
            animation: fadeInUp 0.8s ease-out;
        }

        .page-header h1 {
            font-size: 3rem;
            margin-bottom: 10px;
            background: linear-gradient(45deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .page-header p {
            font-size: 1.2rem;
            color: rgba(255, 255, 255, 0.9);
        }

        .exam-info {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            animation: slideUp 0.6s ease-out;
        }

        .exam-info h2 {
            color: #333;
            margin-bottom: 10px;
            font-size: 1.8rem;
        }

        .exam-info p {
            color: #666;
            font-size: 1.1rem;
        }

        .actions {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .create-btn {
            background: linear-gradient(45deg, #51cf66, #40c057);
            color: white;
            text-decoration: none;
            padding: 15px 30px;
            border-radius: 25px;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 10px;
        }

        .create-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(81, 207, 102, 0.3);
        }

        .mock-tests-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 30px;
        }

        .mock-test-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
            border: 2px solid transparent;
            position: relative;
            overflow: hidden;
        }

        .mock-test-card:hover {
            transform: translateY(-5px);
            border-color: #667eea;
            box-shadow: 0 25px 50px rgba(102, 126, 234, 0.2);
        }

        .mock-test-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(45deg, #667eea, #764ba2);
        }

        .mock-test-title {
            font-size: 1.4rem;
            font-weight: bold;
            color: #333;
            margin-bottom: 15px;
        }

        .mock-test-description {
            color: #666;
            margin-bottom: 20px;
            line-height: 1.6;
        }

        .mock-test-meta {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
            font-size: 0.9rem;
            color: #666;
        }

        .meta-item {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .meta-item i {
            color: #667eea;
        }

        .mock-test-actions {
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .action-btn {
            padding: 8px 16px;
            border-radius: 20px;
            text-decoration: none;
            font-weight: 600;
            font-size: 0.9rem;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 5px;
        }

        .edit-btn {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
        }

        .edit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.3);
        }

        .delete-btn {
            background: linear-gradient(45deg, #ff6b6b, #ee5a52);
            color: white;
        }

        .delete-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 107, 107, 0.3);
        }

        .questions-btn {
            background: linear-gradient(45deg, #51cf66, #40c057);
            color: white;
        }

        .questions-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(81, 207, 102, 0.3);
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
        }

        .empty-state i {
            font-size: 4rem;
            margin-bottom: 20px;
            color: #ccc;
        }

        .empty-state h3 {
            font-size: 1.5rem;
            margin-bottom: 10px;
            color: #666;
        }

        .empty-state p {
            color: #999;
            margin-bottom: 20px;
        }

        .alert {
            padding: 15px 20px;
            border-radius: 10px;
            margin-bottom: 20px;
            font-weight: 600;
        }

        .alert-success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .alert-error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @media (max-width: 768px) {
            .mock-tests-grid {
                grid-template-columns: 1fr;
            }
            
            .actions {
                flex-direction: column;
                gap: 20px;
            }
            
            .page-header h1 {
                font-size: 2rem;
            }
        }
    </style>
</head>
<body>
    <div class="header">
        <div class="header-content">
            <div class="logo">
                <i class="fas fa-graduation-cap"></i> Exam Portal
            </div>
            <a href="<%= request.getContextPath() %>/admin/dashboard" class="back-btn">
                <i class="fas fa-arrow-left"></i> Back to Dashboard
            </a>
        </div>
    </div>

    <div class="container">
        <div class="page-header">
            <h1><i class="fas fa-clipboard-list"></i> Mock Tests</h1>
            <p>Manage mock tests for your exams</p>
        </div>

        <% if (request.getParameter("created") != null) { %>
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> Mock test created successfully!
            </div>
        <% } %>

        <% if (request.getParameter("updated") != null) { %>
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> Mock test updated successfully!
            </div>
        <% } %>

        <% if (request.getParameter("deleted") != null) { %>
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> Mock test deleted successfully!
            </div>
        <% } %>

        <div class="exam-info">
            <h2><%= ((Exam) request.getAttribute("exam")).getTitle() %></h2>
            <p><%= ((Exam) request.getAttribute("exam")).getDescription() %></p>
        </div>

        <div class="actions">
            <a href="<%= request.getContextPath() %>/create-mock-test?examId=<%= ((Exam) request.getAttribute("exam")).getId() %>" class="create-btn">
                <i class="fas fa-plus"></i> Create New Mock Test
            </a>
        </div>

        <%
            List<MockTest> mockTests = (List<MockTest>) request.getAttribute("mockTests");
            if (mockTests != null && !mockTests.isEmpty()) {
        %>
            <div class="mock-tests-grid">
                <% for (MockTest mockTest : mockTests) { %>
                    <div class="mock-test-card">
                        <div class="mock-test-title"><%= mockTest.getTitle() %></div>
                        <div class="mock-test-description"><%= mockTest.getDescription() %></div>
                        <div class="mock-test-meta">
                            <div class="meta-item">
                                <i class="fas fa-clock"></i>
                                <span><%= mockTest.getDurationMinutes() %> minutes</span>
                            </div>
                            <div class="meta-item">
                                <i class="fas fa-star"></i>
                                <span><%= mockTest.getTotalMarks() %> marks</span>
                            </div>
                        </div>
                        <div class="mock-test-actions">
                            <a href="<%= request.getContextPath() %>/mock-test-questions?mockTestId=<%= mockTest.getId() %>" class="action-btn questions-btn">
                                <i class="fas fa-question-circle"></i> Questions
                            </a>
                            <a href="<%= request.getContextPath() %>/edit-mock-test?id=<%= mockTest.getId() %>" class="action-btn edit-btn">
                                <i class="fas fa-edit"></i> Edit
                            </a>
                            <a href="<%= request.getContextPath() %>/mock-tests?action=delete&id=<%= mockTest.getId() %>" 
                               class="action-btn delete-btn" 
                               onclick="return confirm('Are you sure you want to delete this mock test?')">
                                <i class="fas fa-trash"></i> Delete
                            </a>
                        </div>
                    </div>
                <% } %>
            </div>
        <% } else { %>
            <div class="empty-state">
                <i class="fas fa-clipboard-list"></i>
                <h3>No Mock Tests Yet</h3>
                <p>Create your first mock test to get started.</p>
                <a href="<%= request.getContextPath() %>/create-mock-test?examId=<%= ((Exam) request.getAttribute("exam")).getId() %>" class="create-btn">
                    <i class="fas fa-plus"></i> Create Mock Test
                </a>
            </div>
        <% } %>
    </div>

    <script>
        // Add smooth animations to mock test cards
        document.addEventListener('DOMContentLoaded', function() {
            const cards = document.querySelectorAll('.mock-test-card');
            cards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.1}s`;
            });
        });
    </script>
</body>
</html>
