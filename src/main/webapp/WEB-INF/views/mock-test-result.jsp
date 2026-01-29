<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="com.examportal.model.MockTest" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mock Test Result - Exam Portal</title>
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

        .result-container {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            max-width: 600px;
            width: 90%;
            text-align: center;
            animation: slideUp 0.6s ease-out;
        }

        .result-icon {
            font-size: 4rem;
            margin-bottom: 20px;
            animation: bounce 1s ease-out;
        }

        .result-icon.excellent {
            color: #51cf66;
        }

        .result-icon.good {
            color: #74c0fc;
        }

        .result-icon.average {
            color: #ffd43b;
        }

        .result-icon.poor {
            color: #ff6b6b;
        }

        .result-title {
            font-size: 2.5rem;
            margin-bottom: 15px;
            background: linear-gradient(45deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .result-subtitle {
            font-size: 1.2rem;
            color: #666;
            margin-bottom: 30px;
        }

        .score-display {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 15px;
            padding: 30px;
            margin-bottom: 30px;
        }

        .score-number {
            font-size: 4rem;
            font-weight: bold;
            color: #667eea;
            margin-bottom: 10px;
        }

        .score-text {
            font-size: 1.3rem;
            color: #666;
            margin-bottom: 20px;
        }

        .score-details {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 30px;
        }

        .detail-item {
            background: white;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .detail-label {
            font-size: 0.9rem;
            color: #666;
            margin-bottom: 5px;
        }

        .detail-value {
            font-size: 1.5rem;
            font-weight: bold;
            color: #333;
        }

        .actions {
            display: flex;
            gap: 15px;
            justify-content: center;
            flex-wrap: wrap;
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

        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% {
                transform: translateY(0);
            }
            40% {
                transform: translateY(-10px);
            }
            60% {
                transform: translateY(-5px);
            }
        }

        @media (max-width: 768px) {
            .score-details {
                grid-template-columns: 1fr;
            }
            
            .actions {
                flex-direction: column;
            }

            .result-container {
                padding: 30px 20px;
            }
        }
    </style>
</head>
<body>
    <%
        MockTest mockTest = (MockTest) request.getAttribute("mockTest");
        Integer score = (Integer) request.getAttribute("score");
        Integer totalQuestions = (Integer) request.getAttribute("totalQuestions");
        
        double percentage = totalQuestions > 0 ? (double) score / totalQuestions * 100 : 0;
        String performanceLevel;
        String iconClass;
        
        if (percentage >= 90) {
            performanceLevel = "Excellent!";
            iconClass = "excellent";
        } else if (percentage >= 80) {
            performanceLevel = "Good!";
            iconClass = "good";
        } else if (percentage >= 70) {
            performanceLevel = "Average";
            iconClass = "average";
        } else {
            performanceLevel = "Needs Improvement";
            iconClass = "poor";
        }
    %>

    <div class="result-container">
        <div class="result-icon <%= iconClass %>">
            <% if (percentage >= 90) { %>
                <i class="fas fa-trophy"></i>
            <% } else if (percentage >= 80) { %>
                <i class="fas fa-medal"></i>
            <% } else if (percentage >= 70) { %>
                <i class="fas fa-star"></i>
            <% } else { %>
                <i class="fas fa-chart-line"></i>
            <% } %>
        </div>
        
        <h1 class="result-title">Mock Test Complete!</h1>
        <p class="result-subtitle"><%= mockTest.getTitle() %></p>
        
        <div class="score-display">
            <div class="score-number"><%= score %>/<%= totalQuestions %></div>
            <div class="score-text"><%= String.format("%.1f", percentage) %>% - <%= performanceLevel %></div>
        </div>

        <div class="score-details">
            <div class="detail-item">
                <div class="detail-label">Correct Answers</div>
                <div class="detail-value"><%= score %></div>
            </div>
            <div class="detail-item">
                <div class="detail-label">Total Questions</div>
                <div class="detail-value"><%= totalQuestions %></div>
            </div>
            <div class="detail-item">
                <div class="detail-label">Percentage</div>
                <div class="detail-value"><%= String.format("%.1f", percentage) %>%</div>
            </div>
            <div class="detail-item">
                <div class="detail-label">Performance</div>
                <div class="detail-value"><%= performanceLevel %></div>
            </div>
        </div>

        <div class="actions">
            <a href="<%= request.getContextPath() %>/user/dashboard" class="btn btn-primary">
                <i class="fas fa-home"></i> Back to Dashboard
            </a>
            <a href="<%= request.getContextPath() %>/take-mock-test?mockTestId=<%= mockTest.getId() %>" class="btn btn-secondary">
                <i class="fas fa-redo"></i> Retake Mock Test
            </a>
        </div>
    </div>

    <script>
        // Add confetti effect for excellent scores
        <% if (percentage >= 90) { %>
        document.addEventListener('DOMContentLoaded', function() {
            // Simple confetti effect
            for (let i = 0; i < 50; i++) {
                setTimeout(() => {
                    createConfetti();
                }, i * 100);
            }
        });

        function createConfetti() {
            const confetti = document.createElement('div');
            confetti.style.position = 'fixed';
            confetti.style.width = '10px';
            confetti.style.height = '10px';
            confetti.style.backgroundColor = ['#51cf66', '#74c0fc', '#ffd43b', '#ff6b6b'][Math.floor(Math.random() * 4)];
            confetti.style.left = Math.random() * 100 + 'vw';
            confetti.style.top = '-10px';
            confetti.style.borderRadius = '50%';
            confetti.style.pointerEvents = 'none';
            confetti.style.zIndex = '1000';
            confetti.style.animation = 'fall 3s linear forwards';
            
            document.body.appendChild(confetti);
            
            setTimeout(() => {
                confetti.remove();
            }, 3000);
        }

        // Add fall animation
        const style = document.createElement('style');
        style.textContent = `
            @keyframes fall {
                to {
                    transform: translateY(100vh) rotate(360deg);
                    opacity: 0;
                }
            }
        `;
        document.head.appendChild(style);
        <% } %>
    </script>
</body>
</html>
