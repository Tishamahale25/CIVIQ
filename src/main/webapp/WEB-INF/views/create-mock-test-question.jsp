<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="com.examportal.dao.MockTestDAO" %>
<%@ page import="com.examportal.model.MockTest" %>
<%@ page import="java.sql.SQLException" %>
<%
    String mockTestIdStr = request.getParameter("mockTestId");
    MockTest mockTest = null;
    if (mockTestIdStr != null && !mockTestIdStr.isEmpty()) {
        try {
            int mockTestId = Integer.parseInt(mockTestIdStr);
            MockTestDAO mockTestDAO = new MockTestDAO();
            mockTest = mockTestDAO.findById(mockTestId);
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
    <title>Create Question - Exam Portal</title>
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
            padding: 20px 0;
        }

        .form-container {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            max-width: 800px;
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

        .mock-test-info {
            background: #f8f9fa;
            border: 1px solid #e9ecef;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 25px;
        }

        .mock-test-info h3 {
            color: #333;
            margin-bottom: 10px;
        }

        .mock-test-info p {
            color: #666;
            margin: 0;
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
        .form-group textarea,
        .form-group select {
            width: 100%;
            padding: 15px;
            border: 2px solid #e1e5e9;
            border-radius: 10px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: white;
        }

        .form-group input:focus,
        .form-group textarea:focus,
        .form-group select:focus {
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

        .options-section {
            background: #f8f9fa;
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 25px;
        }

        .options-section h3 {
            color: #333;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .option-group {
            margin-bottom: 20px;
        }

        .option-group label {
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: 600;
            color: #333;
            margin-bottom: 8px;
        }

        .option-label {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            padding: 5px 12px;
            border-radius: 15px;
            font-size: 0.9rem;
            font-weight: bold;
            min-width: 30px;
            text-align: center;
        }

        .correct-option-section {
            background: #e8f5e8;
            border: 2px solid #51cf66;
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 25px;
        }

        .correct-option-section h3 {
            color: #2d5a2d;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 10px;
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

            .form-container {
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>
    <div class="form-container">
        <div class="form-header">
            <h1><i class="fas fa-plus-circle"></i> Create Question</h1>
            <p>Add a new question to your mock test</p>
        </div>

        <% if (request.getAttribute("error") != null) { %>
            <div class="error-message">
                <i class="fas fa-exclamation-triangle"></i> <%= request.getAttribute("error") %>
            </div>
        <% } %>

        <% if (mockTest != null) { %>
            <div class="mock-test-info">
                <h3><i class="fas fa-clipboard-list"></i> Mock Test: <%= mockTest.getTitle() %></h3>
                <p><%= mockTest.getDescription() %></p>
            </div>
        <% } %>

        <form action="<%= request.getContextPath() %>/mock-test-questions" method="post">
            <input type="hidden" name="action" value="create">
            <input type="hidden" name="mockTestId" value="<%= mockTest != null ? mockTest.getId() : "" %>">
            
            <div class="form-group">
                <label for="text"><i class="fas fa-question-circle"></i> Question Text</label>
                <textarea id="text" name="text" required placeholder="Enter your question here..."></textarea>
            </div>

            <div class="options-section">
                <h3><i class="fas fa-list"></i> Answer Options</h3>
                
                <div class="option-group">
                    <label for="optionA">
                        <span class="option-label">A</span>
                        Option A
                    </label>
                    <input type="text" id="optionA" name="optionA" required placeholder="Enter option A">
                </div>

                <div class="option-group">
                    <label for="optionB">
                        <span class="option-label">B</span>
                        Option B
                    </label>
                    <input type="text" id="optionB" name="optionB" required placeholder="Enter option B">
                </div>

                <div class="option-group">
                    <label for="optionC">
                        <span class="option-label">C</span>
                        Option C
                    </label>
                    <input type="text" id="optionC" name="optionC" required placeholder="Enter option C">
                </div>

                <div class="option-group">
                    <label for="optionD">
                        <span class="option-label">D</span>
                        Option D
                    </label>
                    <input type="text" id="optionD" name="optionD" required placeholder="Enter option D">
                </div>
            </div>

            <div class="correct-option-section">
                <h3><i class="fas fa-check-circle"></i> Correct Answer</h3>
                <div class="form-group">
                    <label for="correctOption">Select the correct option:</label>
                    <select id="correctOption" name="correctOption" required>
                        <option value="">Choose correct answer</option>
                        <option value="A">Option A</option>
                        <option value="B">Option B</option>
                        <option value="C">Option C</option>
                        <option value="D">Option D</option>
                    </select>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="marks"><i class="fas fa-star"></i> Marks</label>
                    <input type="number" id="marks" name="marks" required min="1" value="1" placeholder="1">
                </div>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">
                    <i class="fas fa-save"></i> Create Question
                </button>
                <a href="<%= request.getContextPath() %>/mock-test-questions?mockTestId=<%= mockTest != null ? mockTest.getId() : "" %>" class="btn btn-secondary">
                    <i class="fas fa-times"></i> Cancel
                </a>
            </div>
        </form>
    </div>

    <script>
        // Auto-focus first input
        document.addEventListener('DOMContentLoaded', function() {
            document.getElementById('text').focus();
        });

        // Form validation
        document.querySelector('form').addEventListener('submit', function(e) {
            const text = document.getElementById('text').value.trim();
            const optionA = document.getElementById('optionA').value.trim();
            const optionB = document.getElementById('optionB').value.trim();
            const optionC = document.getElementById('optionC').value.trim();
            const optionD = document.getElementById('optionD').value.trim();
            const correctOption = document.getElementById('correctOption').value;
            const marks = document.getElementById('marks').value;

            if (!text) {
                e.preventDefault();
                alert('Please enter the question text');
                document.getElementById('text').focus();
                return;
            }

            if (!optionA || !optionB || !optionC || !optionD) {
                e.preventDefault();
                alert('Please fill in all four options');
                return;
            }

            if (!correctOption) {
                e.preventDefault();
                alert('Please select the correct answer');
                document.getElementById('correctOption').focus();
                return;
            }

            if (!marks || parseInt(marks) < 1) {
                e.preventDefault();
                alert('Please enter valid marks (minimum 1)');
                document.getElementById('marks').focus();
                return;
            }
        });

        // Auto-update correct option display
        document.getElementById('correctOption').addEventListener('change', function() {
            const selectedOption = this.value;
            const optionLabels = document.querySelectorAll('.option-label');
            
            // Remove highlight from all options
            optionLabels.forEach(label => {
                label.style.background = 'linear-gradient(45deg, #667eea, #764ba2)';
            });
            
            // Highlight selected option
            if (selectedOption) {
                const selectedLabel = document.querySelector(`label[for="option${selectedOption}"] .option-label`);
                if (selectedLabel) {
                    selectedLabel.style.background = 'linear-gradient(45deg, #51cf66, #40c057)';
                }
            }
        });
    </script>
</body>
</html>
