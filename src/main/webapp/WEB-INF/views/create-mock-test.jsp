<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="com.examportal.dao.ExamDAO" %>
<%@ page import="com.examportal.model.Exam" %>
<%@ page import="java.sql.SQLException" %>
<%
    String examIdStr = request.getParameter("examId");
    Exam exam = null;
    if (examIdStr != null && !examIdStr.isEmpty()) {
        try {
            int examId = Integer.parseInt(examIdStr);
            ExamDAO examDAO = new ExamDAO();
            exam = examDAO.findById(examId);
        } catch (NumberFormatException | SQLException e) {
            // Handle error
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Mock Test - Exam Portal</title>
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
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .form-container {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            max-width: 600px;
            width: 90%;
            animation: slideUp 0.6s ease-out;
        }

        .form-header {
            text-align: center;
            margin-bottom: 30px;
        }

        .form-header h1 {
            font-size: 2.5rem;
            margin-bottom: 10px;
            background: linear-gradient(45deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .form-header p {
            color: #666;
            font-size: 1.1rem;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #333;
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 15px;
            border: 2px solid #e1e5e9;
            border-radius: 10px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: white;
        }

        .form-group input:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }

        .form-group textarea {
            resize: vertical;
            min-height: 100px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .form-actions {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-top: 30px;
        }

        .btn {
            padding: 15px 30px;
            border: none;
            border-radius: 25px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 10px;
        }

        .btn-primary {
            background: linear-gradient(45deg, #51cf66, #40c057);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(81, 207, 102, 0.3);
        }

        .btn-secondary {
            background: linear-gradient(45deg, #6c757d, #5a6268);
            color: white;
        }

        .btn-secondary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(108, 117, 125, 0.3);
        }

        .error-message {
            background: #f8d7da;
            color: #721c24;
            padding: 15px;
            border-radius: 10px;
            margin-bottom: 20px;
            border: 1px solid #f5c6cb;
        }

        .exam-info {
            background: #f8f9fa;
            border: 1px solid #e9ecef;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 25px;
        }

        .exam-info h3 {
            color: #333;
            margin-bottom: 10px;
        }

        .exam-info p {
            color: #666;
            margin: 0;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @media (max-width: 768px) {
            .form-row {
                grid-template-columns: 1fr;
            }
            
            .form-actions {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <div class="form-container">
        <div class="form-header">
            <h1><i class="fas fa-plus-circle"></i> Create Mock Test</h1>
            <p>Add a new mock test for your exam</p>
        </div>

        <% if (request.getAttribute("error") != null) { %>
            <div class="error-message">
                <i class="fas fa-exclamation-triangle"></i> <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <% if (exam != null) { %>
            <div class="exam-info">
                <h3><i class="fas fa-book"></i> Exam: <%= exam.getTitle() %></h3>
                <p><%= exam.getDescription() %></p>
            </div>
        <% } %>

        <form action="<%= request.getContextPath() %>/mock-tests" method="post">
            <input type="hidden" name="action" value="create">
            <input type="hidden" name="examId" value="<%= exam != null ? exam.getId() : "" %>">
            
            <div class="form-group">
                <label for="title"><i class="fas fa-heading"></i> Mock Test Title</label>
                <input type="text" id="title" name="title" required placeholder="Enter mock test title">
            </div>

            <div class="form-group">
                <label for="description"><i class="fas fa-align-left"></i> Description</label>
                <textarea id="description" name="description" placeholder="Enter mock test description (optional)"></textarea>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="durationMinutes"><i class="fas fa-clock"></i> Duration (minutes)</label>
                    <input type="number" id="durationMinutes" name="durationMinutes" required min="1" placeholder="30">
                </div>

                <div class="form-group">
                    <label for="totalMarks"><i class="fas fa-star"></i> Total Marks</label>
                    <input type="number" id="totalMarks" name="totalMarks" required min="1" placeholder="100">
                </div>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-save"></i> Create Mock Test
                </button>
                <a href="<%= request.getContextPath() %>/mock-tests?examId=<%= exam != null ? exam.getId() : "" %>" class="btn btn-secondary">
                    <i class="fas fa-times"></i> Cancel
                </a>
            </div>
        </form>
    </div>

    <script>
        // Auto-focus first input
        document.addEventListener('DOMContentLoaded', function() {
            document.getElementById('title').focus();
        });

        // Form validation
        document.querySelector('form').addEventListener('submit', function(e) {
            const title = document.getElementById('title').value.trim();
            const duration = document.getElementById('durationMinutes').value;
            const marks = document.getElementById('totalMarks').value;

            if (!title) {
                e.preventDefault();
                alert('Please enter a mock test title');
                document.getElementById('title').focus();
                return;
            }

            if (!duration || parseInt(duration) < 1) {
                e.preventDefault();
                alert('Please enter a valid duration (minimum 1 minute)');
                document.getElementById('durationMinutes').focus();
                return;
            }

            if (!marks || parseInt(marks) < 1) {
                e.preventDefault();
                alert('Please enter valid total marks (minimum 1)');
                document.getElementById('totalMarks').focus();
                return;
            }
        });
    </script>
</body>
</html>
