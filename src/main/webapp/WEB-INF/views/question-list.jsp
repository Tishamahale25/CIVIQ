<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.examportal.model.Question" %>
<%@ page import="com.examportal.model.Exam" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Question Management - Exam Portal</title>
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
            position: sticky;
            top: 0;
            z-index: 100;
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

        .user-info {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .user-info span {
            color: #666;
            font-weight: 500;
        }

        .logout-btn {
            background: linear-gradient(45deg, #ff6b6b, #ee5a52);
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 25px;
            transition: all 0.3s ease;
            font-weight: 600;
        }

        .logout-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 107, 107, 0.3);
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

        .exam-title {
            font-size: 2rem;
            color: #333;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .exam-meta {
            display: flex;
            gap: 30px;
            flex-wrap: wrap;
            margin-bottom: 20px;
        }

        .meta-item {
            display: flex;
            align-items: center;
            gap: 8px;
            color: #666;
            font-size: 1.1rem;
        }

        .meta-item i {
            color: #667eea;
        }

        .action-buttons {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 25px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            position: relative;
            overflow: hidden;
        }

        .btn-primary {
            background: linear-gradient(45deg, #51cf66, #40c057);
            color: white;
        }

        .btn-secondary {
            background: linear-gradient(45deg, #6c757d, #495057);
            color: white;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
        }

        .questions-section {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            animation: slideUp 0.8s ease-out;
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
            flex-wrap: wrap;
            gap: 20px;
        }

        .section-title {
            font-size: 2rem;
            color: #333;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .questions-grid {
            display: grid;
            gap: 25px;
        }

        .question-card {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 15px;
            padding: 25px;
            transition: all 0.3s ease;
            border: 2px solid transparent;
            position: relative;
            overflow: hidden;
        }

        .question-card:hover {
            transform: translateY(-3px);
            border-color: #667eea;
            box-shadow: 0 15px 35px rgba(102, 126, 234, 0.2);
        }

        .question-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(45deg, #667eea, #764ba2);
        }

        .question-number {
            font-size: 1.1rem;
            font-weight: bold;
            color: #667eea;
            margin-bottom: 15px;
        }

        .question-text {
            font-size: 1.2rem;
            font-weight: 600;
            color: #333;
            margin-bottom: 20px;
            line-height: 1.5;
        }

        .options {
            display: grid;
            gap: 10px;
            margin-bottom: 20px;
        }

        .option {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 10px 15px;
            background: white;
            border-radius: 8px;
            border: 2px solid #e1e5e9;
            transition: all 0.3s ease;
        }

        .option.correct {
            border-color: #51cf66;
            background: rgba(81, 207, 102, 0.1);
        }

        .option-label {
            font-weight: 600;
            color: #667eea;
            min-width: 20px;
        }

        .option-text {
            color: #333;
            flex: 1;
        }

        .question-actions {
            display: flex;
            gap: 10px;
            justify-content: flex-end;
        }

        .action-btn {
            padding: 8px 16px;
            border: none;
            border-radius: 20px;
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 600;
            transition: all 0.3s ease;
            cursor: pointer;
            display: flex;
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

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #666;
        }

        .empty-state i {
            font-size: 4rem;
            margin-bottom: 20px;
            color: #ccc;
        }

        .empty-state h3 {
            font-size: 1.5rem;
            margin-bottom: 10px;
        }

        .empty-state p {
            margin-bottom: 30px;
        }

        .alert {
            padding: 15px 20px;
            border-radius: 12px;
            margin-bottom: 20px;
            animation: slideDown 0.3s ease-out;
        }

        .alert-success {
            background: linear-gradient(45deg, #51cf66, #40c057);
            color: white;
        }

        .alert-error {
            background: linear-gradient(45deg, #ff6b6b, #ee5a52);
            color: white;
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

        @media (max-width: 768px) {
            .header-content {
                flex-direction: column;
                gap: 15px;
            }

            .page-header h1 {
                font-size: 2rem;
            }

            .exam-meta {
                flex-direction: column;
                gap: 15px;
            }

            .section-header {
                flex-direction: column;
                align-items: flex-start;
            }

            .question-actions {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>
    <div class="header">
        <div class="header-content">
            <div class="logo">
                <i class="fas fa-graduation-cap"></i> Exam Portal Admin
            </div>
            <div class="user-info">
                <span><i class="fas fa-user-shield"></i> Question Management</span>
                <a href="<%= request.getContextPath() %>/logout" class="logout-btn">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </div>
    </div>

    <div class="container">
        <div class="page-header">
            <h1><i class="fas fa-question-circle"></i> Question Management</h1>
            <p>Manage questions for your exams</p>
        </div>

        <% if (request.getParameter("success") != null) { %>
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> <%= request.getParameter("success") %>
            </div>
        <% } %>

        <% if (request.getParameter("error") != null) { %>
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i> <%= request.getParameter("error") %>
            </div>
        <% } %>

        <%
            Exam exam = (Exam) request.getAttribute("exam");
            List<Question> questions = (List<Question>) request.getAttribute("questions");
        %>

        <% if (exam != null) { %>
            <div class="exam-info">
                <h2 class="exam-title">
                    <i class="fas fa-book"></i> <%= exam.getTitle() %>
                </h2>
                <div class="exam-meta">
                    <div class="meta-item">
                        <i class="fas fa-clock"></i>
                        <span><%= exam.getDurationMinutes() %> minutes</span>
                    </div>
                    <div class="meta-item">
                        <i class="fas fa-star"></i>
                        <span><%= exam.getTotalMarks() %> marks</span>
                    </div>
                    <div class="meta-item">
                        <i class="fas fa-question-circle"></i>
                        <span><%= questions != null ? questions.size() : 0 %> questions</span>
                    </div>
                </div>
                <div class="action-buttons">
                    <a href="<%= request.getContextPath() %>/admin/questions/create?examId=<%= exam.getId() %>" class="btn btn-primary">
                        <i class="fas fa-plus"></i> Add New Question
                    </a>
                    <a href="<%= request.getContextPath() %>/admin/dashboard" class="btn btn-secondary">
                        <i class="fas fa-arrow-left"></i> Back to Dashboard
                    </a>
                </div>
            </div>
        <% } %>

        <div class="questions-section">
            <div class="section-header">
                <h2 class="section-title">
                    <i class="fas fa-list"></i> Questions
                </h2>
            </div>

            <% if (questions != null && !questions.isEmpty()) { %>
                <div class="questions-grid">
                    <% for (int i = 0; i < questions.size(); i++) { 
                        Question question = questions.get(i);
                    %>
                        <div class="question-card">
                            <div class="question-number">Question <%= i + 1 %></div>
                            <div class="question-text"><%= question.getText() %></div>
                            <div class="options">
                                <div class="option <%= "A".equals(question.getCorrectOption()) ? "correct" : "" %>">
                                    <span class="option-label">A.</span>
                                    <span class="option-text"><%= question.getOptionA() %></span>
                                    <% if ("A".equals(question.getCorrectOption())) { %>
                                        <i class="fas fa-check-circle" style="color: #51cf66;"></i>
                                    <% } %>
                                </div>
                                <div class="option <%= "B".equals(question.getCorrectOption()) ? "correct" : "" %>">
                                    <span class="option-label">B.</span>
                                    <span class="option-text"><%= question.getOptionB() %></span>
                                    <% if ("B".equals(question.getCorrectOption())) { %>
                                        <i class="fas fa-check-circle" style="color: #51cf66;"></i>
                                    <% } %>
                                </div>
                                <div class="option <%= "C".equals(question.getCorrectOption()) ? "correct" : "" %>">
                                    <span class="option-label">C.</span>
                                    <span class="option-text"><%= question.getOptionC() %></span>
                                    <% if ("C".equals(question.getCorrectOption())) { %>
                                        <i class="fas fa-check-circle" style="color: #51cf66;"></i>
                                    <% } %>
                                </div>
                                <div class="option <%= "D".equals(question.getCorrectOption()) ? "correct" : "" %>">
                                    <span class="option-label">D.</span>
                                    <span class="option-text"><%= question.getOptionD() %></span>
                                    <% if ("D".equals(question.getCorrectOption())) { %>
                                        <i class="fas fa-check-circle" style="color: #51cf66;"></i>
                                    <% } %>
                                </div>
                            </div>
                            <div class="question-actions">
                                <a href="<%= request.getContextPath() %>/admin/questions/edit/<%= question.getId() %>" 
                                   class="action-btn edit-btn">
                                    <i class="fas fa-edit"></i> Edit
                                </a>
                                <a href="<%= request.getContextPath() %>/admin/questions/delete/<%= question.getId() %>" 
                                   class="action-btn delete-btn"
                                   onclick="return confirm('Are you sure you want to delete this question? This action cannot be undone.')">
                                    <i class="fas fa-trash"></i> Delete
                                </a>
                            </div>
                        </div>
                    <% } %>
                </div>
            <% } else { %>
                <div class="empty-state">
                    <i class="fas fa-question-circle"></i>
                    <h3>No Questions Found</h3>
                    <p>This exam doesn't have any questions yet. Add your first question to get started.</p>
                    <a href="<%= request.getContextPath() %>/admin/questions/create?examId=<%= exam.getId() %>" class="btn btn-primary">
                        <i class="fas fa-plus"></i> Add First Question
                    </a>
                </div>
            <% } %>
        </div>
    </div>

    <script>
        // Add smooth animations to question cards
        document.addEventListener('DOMContentLoaded', function() {
            const cards = document.querySelectorAll('.question-card');
            cards.forEach((card, index) => {
                card.style.animationDelay = `${index * 0.1}s`;
            });
        });

        // Add hover effects to question cards
        document.querySelectorAll('.question-card').forEach(card => {
            card.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-3px) scale(1.02)';
            });
            
            card.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(0) scale(1)';
            });
        });

        // Auto-hide alerts
        document.querySelectorAll('.alert').forEach(alert => {
            setTimeout(() => {
                alert.style.opacity = '0';
                alert.style.transform = 'translateY(-10px)';
                setTimeout(() => {
                    alert.remove();
                }, 300);
            }, 5000);
        });

        // Confirmation for delete actions
        document.querySelectorAll('a[href*="delete"]').forEach(link => {
            link.addEventListener('click', function(e) {
                if (!confirm('Are you sure you want to delete this question? This action cannot be undone.')) {
                    e.preventDefault();
                }
            });
        });
    </script>
</body>
</html>
