<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.examportal.model.MockTest" %>
<%@ page import="com.examportal.model.MockTestQuestion" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mock Test Questions - Exam Portal</title>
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

        .mock-test-info {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            animation: slideUp 0.6s ease-out;
        }

        .mock-test-info h2 {
            color: #333;
            margin-bottom: 10px;
            font-size: 1.8rem;
        }

        .mock-test-info p {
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

        .questions-container {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
        }

        .question-item {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 20px;
            transition: all 0.3s ease;
            border: 2px solid transparent;
            position: relative;
            overflow: hidden;
        }

        .question-item:hover {
            transform: translateY(-3px);
            border-color: #667eea;
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.2);
        }

        .question-item::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: linear-gradient(45deg, #667eea, #764ba2);
        }

        .question-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 15px;
        }

        .question-number {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            padding: 8px 15px;
            border-radius: 20px;
            font-weight: bold;
            font-size: 0.9rem;
        }

        .question-actions {
            display: flex;
            gap: 10px;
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

        .question-text {
            font-size: 1.1rem;
            font-weight: 600;
            color: #333;
            margin-bottom: 20px;
            line-height: 1.5;
        }

        .options-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            margin-bottom: 15px;
        }

        .option {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 10px 15px;
            background: white;
            border-radius: 10px;
            border: 2px solid #e1e5e9;
            transition: all 0.3s ease;
        }

        .option.correct {
            border-color: #51cf66;
            background: #f8fff9;
        }

        .option-label {
            font-weight: bold;
            color: #667eea;
            min-width: 20px;
        }

        .option-text {
            color: #666;
            flex: 1;
        }

        .correct-indicator {
            color: #51cf66;
            font-weight: bold;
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
            .options-container {
                grid-template-columns: 1fr;
            }
            
            .actions {
                flex-direction: column;
                gap: 20px;
            }
            
            .page-header h1 {
                font-size: 2rem;
            }

            .question-header {
                flex-direction: column;
                gap: 15px;
            }

            .question-actions {
                width: 100%;
                justify-content: center;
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
            <a href="<%= request.getContextPath() %>/mock-tests?examId=<%= ((MockTest) request.getAttribute("mockTest")).getExamId() %>" class="back-btn">
                <i class="fas fa-arrow-left"></i> Back to Mock Tests
            </a>
        </div>
    </div>

    <div class="container">
        <div class="page-header">
            <h1><i class="fas fa-question-circle"></i> Mock Test Questions</h1>
            <p>Manage questions for your mock test</p>
        </div>

        <% if (request.getParameter("created") != null) { %>
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> Question created successfully!
            </div>
        <% } %>

        <% if (request.getParameter("updated") != null) { %>
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> Question updated successfully!
            </div>
        <% } %>

        <% if (request.getParameter("deleted") != null) { %>
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i> Question deleted successfully!
            </div>
        <% } %>

        <div class="mock-test-info">
            <h2><%= ((MockTest) request.getAttribute("mockTest")).getTitle() %></h2>
            <p><%= ((MockTest) request.getAttribute("mockTest")).getDescription() %></p>
        </div>

        <div class="actions">
            <a href="<%= request.getContextPath() %>/create-mock-test-question?mockTestId=<%= ((MockTest) request.getAttribute("mockTest")).getId() %>" class="create-btn">
                <i class="fas fa-plus"></i> Add New Question
            </a>
        </div>

        <div class="questions-container">
            <%
                List<MockTestQuestion> questions = (List<MockTestQuestion>) request.getAttribute("questions");
                if (questions != null && !questions.isEmpty()) {
            %>
                <% for (int i = 0; i < questions.size(); i++) { 
                    MockTestQuestion question = questions.get(i);
                %>
                    <div class="question-item">
                        <div class="question-header">
                            <div class="question-number">Question <%= i + 1 %></div>
                            <div class="question-actions">
                                <a href="<%= request.getContextPath() %>/edit-mock-test-question?id=<%= question.getId() %>" class="action-btn edit-btn">
                                    <i class="fas fa-edit"></i> Edit
                                </a>
                                <a href="<%= request.getContextPath() %>/mock-test-questions?action=delete&id=<%= question.getId() %>" 
                                   class="action-btn delete-btn" 
                                   onclick="return confirm('Are you sure you want to delete this question?')">
                                    <i class="fas fa-trash"></i> Delete
                                </a>
                            </div>
                        </div>
                        
                        <div class="question-text"><%= question.getText() %></div>
                        
                        <div class="options-container">
                            <div class="option <%= "A".equals(question.getCorrectOption()) ? "correct" : "" %>">
                                <span class="option-label">A)</span>
                                <span class="option-text"><%= question.getOptionA() %></span>
                                <% if ("A".equals(question.getCorrectOption())) { %>
                                    <span class="correct-indicator"><i class="fas fa-check"></i></span>
                                <% } %>
                            </div>
                            
                            <div class="option <%= "B".equals(question.getCorrectOption()) ? "correct" : "" %>">
                                <span class="option-label">B)</span>
                                <span class="option-text"><%= question.getOptionB() %></span>
                                <% if ("B".equals(question.getCorrectOption())) { %>
                                    <span class="correct-indicator"><i class="fas fa-check"></i></span>
                                <% } %>
                            </div>
                            
                            <div class="option <%= "C".equals(question.getCorrectOption()) ? "correct" : "" %>">
                                <span class="option-label">C)</span>
                                <span class="option-text"><%= question.getOptionC() %></span>
                                <% if ("C".equals(question.getCorrectOption())) { %>
                                    <span class="correct-indicator"><i class="fas fa-check"></i></span>
                                <% } %>
                            </div>
                            
                            <div class="option <%= "D".equals(question.getCorrectOption()) ? "correct" : "" %>">
                                <span class="option-label">D)</span>
                                <span class="option-text"><%= question.getOptionD() %></span>
                                <% if ("D".equals(question.getCorrectOption())) { %>
                                    <span class="correct-indicator"><i class="fas fa-check"></i></span>
                                <% } %>
                            </div>
                        </div>
                    </div>
                <% } %>
            <% } else { %>
                <div class="empty-state">
                    <i class="fas fa-question-circle"></i>
                    <h3>No Questions Yet</h3>
                    <p>Add your first question to get started.</p>
                    <a href="<%= request.getContextPath() %>/create-mock-test-question?mockTestId=<%= ((MockTest) request.getAttribute("mockTest")).getId() %>" class="create-btn">
                        <i class="fas fa-plus"></i> Add Question
                    </a>
                </div>
            <% } %>
        </div>
    </div>

    <script>
        // Add smooth animations to question items
        document.addEventListener('DOMContentLoaded', function() {
            const questionItems = document.querySelectorAll('.question-item');
            questionItems.forEach((item, index) => {
                item.style.animationDelay = `${index * 0.1}s`;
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
    </script>
</body>
</html>
