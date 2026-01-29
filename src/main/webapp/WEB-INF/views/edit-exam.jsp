<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="com.examportal.model.Exam" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Exam - Exam Portal</title>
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
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .container {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            padding: 40px;
            width: 100%;
            max-width: 600px;
            animation: slideUp 0.6s ease-out;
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

        .header {
            text-align: center;
            margin-bottom: 30px;
        }

        .header h1 {
            color: #333;
            font-size: 2.5rem;
            margin-bottom: 10px;
            background: linear-gradient(45deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .header p {
            color: #666;
            font-size: 1.1rem;
        }

        .form-group {
            margin-bottom: 25px;
            position: relative;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 600;
            font-size: 1.1rem;
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 15px 20px;
            border: 2px solid #e1e5e9;
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: rgba(255, 255, 255, 0.8);
        }

        .form-group input:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
            transform: translateY(-2px);
        }

        .form-group textarea {
            resize: vertical;
            min-height: 120px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
        }

        .btn {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            border: none;
            padding: 15px 30px;
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-block;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.3);
        }

        .btn:active {
            transform: translateY(0);
        }

        .btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
            transition: left 0.5s;
        }

        .btn:hover::before {
            left: 100%;
        }

        .btn-secondary {
            background: linear-gradient(45deg, #6c757d, #495057);
            margin-right: 15px;
        }

        .btn-danger {
            background: linear-gradient(45deg, #ff6b6b, #ee5a52);
            margin-left: 15px;
        }

        .btn-group {
            display: flex;
            justify-content: center;
            margin-top: 30px;
            flex-wrap: wrap;
        }

        .alert {
            padding: 15px 20px;
            border-radius: 12px;
            margin-bottom: 20px;
            animation: slideDown 0.3s ease-out;
        }

        .alert-error {
            background: linear-gradient(45deg, #ff6b6b, #ee5a52);
            color: white;
        }

        .alert-success {
            background: linear-gradient(45deg, #51cf66, #40c057);
            color: white;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .back-link {
            position: absolute;
            top: 20px;
            left: 20px;
            color: #667eea;
            text-decoration: none;
            font-size: 1.2rem;
            transition: all 0.3s ease;
        }

        .back-link:hover {
            color: #764ba2;
            transform: translateX(-5px);
        }

        .exam-info {
            background: linear-gradient(45deg, #f8f9fa, #e9ecef);
            padding: 20px;
            border-radius: 12px;
            margin-bottom: 25px;
            border-left: 4px solid #667eea;
        }

        .exam-info h3 {
            color: #333;
            margin-bottom: 10px;
        }

        .exam-info p {
            color: #666;
            margin: 5px 0;
        }

        @media (max-width: 768px) {
            .form-row {
                grid-template-columns: 1fr;
            }
            
            .btn-group {
                flex-direction: column;
            }
            
            .btn {
                margin: 5px 0;
            }
        }
    </style>
</head>
<body>
    <a href="<%= request.getContextPath() %>/admin/dashboard" class="back-link">
        <i class="fas fa-arrow-left"></i> Back to Dashboard
    </a>

    <div class="container">
        <div class="header">
            <h1><i class="fas fa-edit"></i> Edit Exam</h1>
            <p>Update the exam details below</p>
        </div>

        <% 
            Exam exam = (Exam) request.getAttribute("exam");
            if (exam != null) {
        %>
            <div class="exam-info">
                <h3><i class="fas fa-info-circle"></i> Exam Information</h3>
                <p><strong>ID:</strong> <%= exam.getId() %></p>
                <p><strong>Created by User ID:</strong> <%= exam.getCreatedByUserId() %></p>
            </div>
        <% } %>

        <% if (request.getParameter("error") != null) { %>
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i> <%= request.getParameter("error") %>
            </div>
        <% } %>

        <% if (exam != null) { %>
            <form action="<%= request.getContextPath() %>/admin/exam/edit/<%= exam.getId() %>" method="post" id="examForm">
                <div class="form-group">
                    <label for="title"><i class="fas fa-heading"></i> Exam Title</label>
                    <input type="text" id="title" name="title" required 
                           value="<%= exam.getTitle() %>" maxlength="200">
                </div>

                <div class="form-group">
                    <label for="description"><i class="fas fa-align-left"></i> Description</label>
                    <textarea id="description" name="description" 
                              maxlength="1000"><%= exam.getDescription() != null ? exam.getDescription() : "" %></textarea>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="durationMinutes"><i class="fas fa-clock"></i> Duration (minutes)</label>
                        <input type="number" id="durationMinutes" name="durationMinutes" 
                               required min="1" max="300" value="<%= exam.getDurationMinutes() %>">
                    </div>

                    <div class="form-group">
                        <label for="totalMarks"><i class="fas fa-star"></i> Total Marks</label>
                        <input type="number" id="totalMarks" name="totalMarks" 
                               required min="1" max="1000" value="<%= exam.getTotalMarks() %>">
                    </div>
                </div>

                <div class="btn-group">
                    <a href="<%= request.getContextPath() %>/admin/dashboard" class="btn btn-secondary">
                        <i class="fas fa-times"></i> Cancel
                    </a>
                    <button type="submit" class="btn">
                        <i class="fas fa-save"></i> Update Exam
                    </button>
                    <a href="<%= request.getContextPath() %>/admin/exam/delete/<%= exam.getId() %>" 
                       class="btn btn-danger" 
                       onclick="return confirm('Are you sure you want to delete this exam? This action cannot be undone.')">
                        <i class="fas fa-trash"></i> Delete
                    </a>
                </div>
            </form>
        <% } else { %>
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i> Exam not found
            </div>
            <div class="btn-group">
                <a href="<%= request.getContextPath() %>/admin/dashboard" class="btn btn-secondary">
                    <i class="fas fa-arrow-left"></i> Back to Dashboard
                </a>
            </div>
        <% } %>
    </div>

    <script>
        // Form validation and animations
        document.getElementById('examForm')?.addEventListener('submit', function(e) {
            const title = document.getElementById('title').value.trim();
            const duration = parseInt(document.getElementById('durationMinutes').value);
            const marks = parseInt(document.getElementById('totalMarks').value);

            if (!title) {
                e.preventDefault();
                showAlert('Please enter an exam title', 'error');
                return;
            }

            if (duration < 1 || duration > 300) {
                e.preventDefault();
                showAlert('Duration must be between 1 and 300 minutes', 'error');
                return;
            }

            if (marks < 1 || marks > 1000) {
                e.preventDefault();
                showAlert('Total marks must be between 1 and 1000', 'error');
                return;
            }
        });

        function showAlert(message, type) {
            const alert = document.createElement('div');
            alert.className = `alert alert-${type}`;
            alert.innerHTML = `<i class="fas fa-exclamation-circle"></i> ${message}`;
            
            const container = document.querySelector('.container');
            container.insertBefore(alert, container.firstChild);
            
            setTimeout(() => {
                alert.remove();
            }, 5000);
        }

        // Add floating animation to form elements
        document.querySelectorAll('.form-group input, .form-group textarea').forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.style.transform = 'translateY(-2px)';
            });
            
            input.addEventListener('blur', function() {
                this.parentElement.style.transform = 'translateY(0)';
            });
        });

        // Confirmation for delete action
        document.querySelectorAll('a[href*="delete"]').forEach(link => {
            link.addEventListener('click', function(e) {
                if (!confirm('Are you sure you want to delete this exam? This action cannot be undone.')) {
                    e.preventDefault();
                }
            });
        });
    </script>
</body>
</html>
