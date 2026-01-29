<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="com.examportal.model.Question" %>
<%@ page import="com.examportal.model.Exam" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Question - Exam Portal</title>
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
            max-width: 800px;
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

        .exam-info {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 30px;
            border-left: 4px solid #667eea;
        }

        .exam-info h3 {
            color: #333;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .exam-info p {
            color: #666;
            margin: 5px 0;
        }

        .question-info {
            background: linear-gradient(135deg, #e3f2fd 0%, #bbdefb 100%);
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 30px;
            border-left: 4px solid #2196f3;
        }

        .question-info h3 {
            color: #333;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .question-info p {
            color: #666;
            margin: 5px 0;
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

        .options-grid {
            display: grid;
            gap: 20px;
            margin-bottom: 25px;
        }

        .option-group {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 15px 20px;
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 12px;
            border: 2px solid transparent;
            transition: all 0.3s ease;
        }

        .option-group:hover {
            border-color: #667eea;
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.1);
        }

        .option-label {
            font-weight: bold;
            color: #667eea;
            min-width: 30px;
            font-size: 1.2rem;
        }

        .option-input {
            flex: 1;
            border: none;
            background: transparent;
            font-size: 1rem;
            color: #333;
        }

        .option-input:focus {
            outline: none;
        }

        .correct-option-group {
            margin-bottom: 25px;
        }

        .correct-option-group label {
            display: block;
            margin-bottom: 15px;
            color: #333;
            font-weight: 600;
            font-size: 1.1rem;
        }

        .correct-options {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 15px;
        }

        .correct-option {
            position: relative;
        }

        .correct-option input[type="radio"] {
            position: absolute;
            opacity: 0;
            cursor: pointer;
        }

        .correct-option label {
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 15px;
            background: white;
            border: 2px solid #e1e5e9;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-weight: 600;
            color: #667eea;
        }

        .correct-option input[type="radio"]:checked + label {
            background: linear-gradient(45deg, #51cf66, #40c057);
            color: white;
            border-color: #51cf66;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(81, 207, 102, 0.3);
        }

        .correct-option:hover label {
            border-color: #667eea;
            transform: translateY(-2px);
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

        @media (max-width: 768px) {
            .correct-options {
                grid-template-columns: repeat(2, 1fr);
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
    <a href="<%= request.getContextPath() %>/admin/questions?examId=<%= ((Question) request.getAttribute("question")).getExamId() %>" class="back-link">
        <i class="fas fa-arrow-left"></i> Back to Questions
    </a>

    <div class="container">
        <div class="header">
            <h1><i class="fas fa-edit"></i> Edit Question</h1>
            <p>Update the question details below</p>
        </div>

        <% 
            Question question = (Question) request.getAttribute("question");
            Exam exam = (Exam) request.getAttribute("exam");
            if (question != null && exam != null) {
        %>
            <div class="exam-info">
                <h3><i class="fas fa-book"></i> Exam Information</h3>
                <p><strong>Title:</strong> <%= exam.getTitle() %></p>
                <p><strong>Duration:</strong> <%= exam.getDurationMinutes() %> minutes</p>
                <p><strong>Total Marks:</strong> <%= exam.getTotalMarks() %></p>
            </div>

            <div class="question-info">
                <h3><i class="fas fa-info-circle"></i> Question Information</h3>
                <p><strong>Question ID:</strong> <%= question.getId() %></p>
                <p><strong>Current Correct Answer:</strong> Option <%= question.getCorrectOption() %></p>
            </div>
        <% } %>

        <% if (request.getParameter("error") != null) { %>
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i> <%= request.getParameter("error") %>
            </div>
        <% } %>

        <% if (question != null && exam != null) { %>
            <form action="<%= request.getContextPath() %>/admin/questions/edit/<%= question.getId() %>" method="post" id="questionForm">
                <input type="hidden" name="examId" value="<%= question.getExamId() %>" />
                
                <div class="form-group">
                    <label for="text"><i class="fas fa-question-circle"></i> Question Text</label>
                    <textarea id="text" name="text" required 
                              maxlength="1000"><%= question.getText() %></textarea>
                </div>

                <div class="options-grid">
                    <div class="option-group">
                        <span class="option-label">A.</span>
                        <input type="text" name="optionA" class="option-input" required 
                               value="<%= question.getOptionA() %>" maxlength="255">
                    </div>
                    <div class="option-group">
                        <span class="option-label">B.</span>
                        <input type="text" name="optionB" class="option-input" required 
                               value="<%= question.getOptionB() %>" maxlength="255">
                    </div>
                    <div class="option-group">
                        <span class="option-label">C.</span>
                        <input type="text" name="optionC" class="option-input" required 
                               value="<%= question.getOptionC() %>" maxlength="255">
                    </div>
                    <div class="option-group">
                        <span class="option-label">D.</span>
                        <input type="text" name="optionD" class="option-input" required 
                               value="<%= question.getOptionD() %>" maxlength="255">
                    </div>
                </div>

                <div class="correct-option-group">
                    <label><i class="fas fa-check-circle"></i> Correct Answer</label>
                    <div class="correct-options">
                        <div class="correct-option">
                            <input type="radio" name="correctOption" value="A" id="correctA" required 
                                   <%= "A".equals(question.getCorrectOption()) ? "checked" : "" %> />
                            <label for="correctA">A</label>
                        </div>
                        <div class="correct-option">
                            <input type="radio" name="correctOption" value="B" id="correctB" required 
                                   <%= "B".equals(question.getCorrectOption()) ? "checked" : "" %> />
                            <label for="correctB">B</label>
                        </div>
                        <div class="correct-option">
                            <input type="radio" name="correctOption" value="C" id="correctC" required 
                                   <%= "C".equals(question.getCorrectOption()) ? "checked" : "" %> />
                            <label for="correctC">C</label>
                        </div>
                        <div class="correct-option">
                            <input type="radio" name="correctOption" value="D" id="correctD" required 
                                   <%= "D".equals(question.getCorrectOption()) ? "checked" : "" %> />
                            <label for="correctD">D</label>
                        </div>
                    </div>
                </div>

                <div class="btn-group">
                    <a href="<%= request.getContextPath() %>/admin/questions?examId=<%= question.getExamId() %>" class="btn btn-secondary">
                        <i class="fas fa-times"></i> Cancel
                    </a>
                    <button type="submit" class="btn">
                        <i class="fas fa-save"></i> Update Question
                    </button>
                    <a href="<%= request.getContextPath() %>/admin/questions/delete/<%= question.getId() %>" 
                       class="btn btn-danger" 
                       onclick="return confirm('Are you sure you want to delete this question? This action cannot be undone.')">
                        <i class="fas fa-trash"></i> Delete
                    </a>
                </div>
            </form>
        <% } else { %>
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i> Question not found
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
        document.getElementById('questionForm')?.addEventListener('submit', function(e) {
            const text = document.getElementById('text').value.trim();
            const optionA = document.querySelector('input[name="optionA"]').value.trim();
            const optionB = document.querySelector('input[name="optionB"]').value.trim();
            const optionC = document.querySelector('input[name="optionC"]').value.trim();
            const optionD = document.querySelector('input[name="optionD"]').value.trim();
            const correctOption = document.querySelector('input[name="correctOption"]:checked');

            if (!text) {
                e.preventDefault();
                showAlert('Please enter the question text', 'error');
                return;
            }

            if (!optionA || !optionB || !optionC || !optionD) {
                e.preventDefault();
                showAlert('Please fill in all options', 'error');
                return;
            }

            if (!correctOption) {
                e.preventDefault();
                showAlert('Please select the correct answer', 'error');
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
        document.querySelectorAll('.form-group input, .form-group textarea, .option-group').forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.style.transform = 'translateY(-2px)';
            });
            
            input.addEventListener('blur', function() {
                this.parentElement.style.transform = 'translateY(0)';
            });
        });

        // Add visual feedback for correct option selection
        document.querySelectorAll('input[name="correctOption"]').forEach(radio => {
            radio.addEventListener('change', function() {
                // Remove selected class from all options
                document.querySelectorAll('.correct-option').forEach(option => {
                    option.classList.remove('selected');
                });
                
                // Add selected class to chosen option
                this.closest('.correct-option').classList.add('selected');
            });
        });

        // Confirmation for delete action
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
