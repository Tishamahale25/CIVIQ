<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Exam Result - Exam Portal</title>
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
            color: #333;
        }

        .container {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            padding: 50px;
            width: 100%;
            max-width: 600px;
            text-align: center;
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

        .result-icon {
            font-size: 4rem;
            margin-bottom: 20px;
            animation: bounce 1s ease-in-out;
        }

        .success-icon {
            color: #51cf66;
        }

        .warning-icon {
            color: #ffa726;
        }

        .error-icon {
            color: #ff6b6b;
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

        .result-title {
            font-size: 2.5rem;
            margin-bottom: 20px;
            background: linear-gradient(45deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .score-container {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 15px;
            padding: 30px;
            margin: 30px 0;
            border: 2px solid transparent;
            position: relative;
            overflow: hidden;
        }

        .score-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(45deg, #667eea, #764ba2);
        }

        .score-label {
            font-size: 1.2rem;
            color: #666;
            margin-bottom: 10px;
        }

        .score-value {
            font-size: 3rem;
            font-weight: bold;
            color: #333;
            margin-bottom: 10px;
        }

        .score-percentage {
            font-size: 1.1rem;
            color: #666;
        }

        .performance-message {
            font-size: 1.3rem;
            margin: 30px 0;
            padding: 20px;
            border-radius: 12px;
            font-weight: 600;
        }

        .excellent {
            background: linear-gradient(45deg, #51cf66, #40c057);
            color: white;
        }

        .good {
            background: linear-gradient(45deg, #74c0fc, #339af0);
            color: white;
        }

        .average {
            background: linear-gradient(45deg, #ffa726, #ff9800);
            color: white;
        }

        .poor {
            background: linear-gradient(45deg, #ff6b6b, #ee5a52);
            color: white;
        }

        .action-buttons {
            display: flex;
            gap: 20px;
            justify-content: center;
            margin-top: 40px;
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
            position: relative;
            overflow: hidden;
        }

        .btn-primary {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
        }

        .btn-secondary {
            background: linear-gradient(45deg, #6c757d, #495057);
            color: white;
        }

        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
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

        .celebration {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            z-index: 1000;
        }

        .confetti {
            position: absolute;
            width: 10px;
            height: 10px;
            background: #667eea;
            animation: confetti-fall 3s linear infinite;
        }

        @keyframes confetti-fall {
            0% {
                transform: translateY(-100vh) rotate(0deg);
                opacity: 1;
            }
            100% {
                transform: translateY(100vh) rotate(720deg);
                opacity: 0;
            }
        }

        @media (max-width: 768px) {
            .container {
                padding: 30px 20px;
            }

            .result-title {
                font-size: 2rem;
            }

            .score-value {
                font-size: 2.5rem;
            }

            .action-buttons {
                flex-direction: column;
            }

            .btn {
                width: 100%;
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <%
        Integer score = (Integer) request.getAttribute("score");
        Integer totalMarks = (Integer) request.getAttribute("totalMarks");
        String examTitle = (String) request.getAttribute("examTitle");
        
        if (score == null) score = 0;
        if (totalMarks == null) totalMarks = 100;
        
        double percentage = totalMarks > 0 ? (double) score / totalMarks * 100 : 0;
        String performanceClass = "";
        String performanceMessage = "";
        String iconClass = "";
        
        if (percentage >= 90) {
            performanceClass = "excellent";
            performanceMessage = "Outstanding! You've achieved excellence!";
            iconClass = "success-icon";
        } else if (percentage >= 80) {
            performanceClass = "good";
            performanceMessage = "Great job! Well done!";
            iconClass = "success-icon";
        } else if (percentage >= 60) {
            performanceClass = "average";
            performanceMessage = "Good effort! Keep practicing!";
            iconClass = "warning-icon";
        } else {
            performanceClass = "poor";
            performanceMessage = "Don't give up! Practice makes perfect!";
            iconClass = "error-icon";
        }
    %>

    <div class="container">
        <div class="result-icon <%= iconClass %>">
            <% if (percentage >= 80) { %>
                <i class="fas fa-trophy"></i>
            <% } else if (percentage >= 60) { %>
                <i class="fas fa-medal"></i>
            <% } else { %>
                <i class="fas fa-chart-line"></i>
            <% } %>
        </div>

        <h1 class="result-title">Exam Completed!</h1>

        <% if (examTitle != null) { %>
            <p style="font-size: 1.2rem; color: #666; margin-bottom: 30px;">
                <i class="fas fa-book"></i> <%= examTitle %>
            </p>
        <% } %>

        <div class="score-container">
            <div class="score-label">Your Score</div>
            <div class="score-value"><%= score %></div>
            <div class="score-percentage">out of <%= totalMarks %> marks (<%= String.format("%.1f", percentage) %>%%)</div>
        </div>

        <div class="performance-message <%= performanceClass %>">
            <i class="fas fa-<%= percentage >= 80 ? "star" : percentage >= 60 ? "thumbs-up" : "lightbulb" %>"></i>
            <%= performanceMessage %>
        </div>

        <div class="action-buttons">
            <a href="<%= request.getContextPath() %>/user/dashboard" class="btn btn-primary">
                <i class="fas fa-tachometer-alt"></i> Back to Dashboard
            </a>
            <a href="<%= request.getContextPath() %>/user/dashboard" class="btn btn-secondary">
                <i class="fas fa-redo"></i> Take Another Exam
            </a>
        </div>
    </div>

    <% if (percentage >= 80) { %>
        <div class="celebration" id="celebration"></div>
    <% } %>

    <script>
        // Celebration animation for high scores
        function createConfetti() {
            const celebration = document.getElementById('celebration');
            if (!celebration) return;

            const colors = ['#667eea', '#764ba2', '#51cf66', '#ff6b6b', '#ffa726'];
            
            for (let i = 0; i < 50; i++) {
                const confetti = document.createElement('div');
                confetti.className = 'confetti';
                confetti.style.left = Math.random() * 100 + '%';
                confetti.style.backgroundColor = colors[Math.floor(Math.random() * colors.length)];
                confetti.style.animationDelay = Math.random() * 3 + 's';
                confetti.style.animationDuration = (Math.random() * 2 + 2) + 's';
                celebration.appendChild(confetti);
            }

            // Remove confetti after animation
            setTimeout(() => {
                celebration.innerHTML = '';
            }, 5000);
        }

        // Start celebration if score is high
        if (<%= percentage %> >= 80) {
            setTimeout(createConfetti, 500);
        }

        // Add entrance animation to score
        document.addEventListener('DOMContentLoaded', function() {
            const scoreValue = document.querySelector('.score-value');
            if (scoreValue) {
                let currentScore = 0;
                const targetScore = <%= score %>;
                const increment = targetScore / 50;
                
                const counter = setInterval(() => {
                    currentScore += increment;
                    if (currentScore >= targetScore) {
                        currentScore = targetScore;
                        clearInterval(counter);
                    }
                    scoreValue.textContent = Math.floor(currentScore);
                }, 30);
            }
        });
    </script>
</body>
</html> 