<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.examportal.model.Exam" %>
<%@ page import="com.examportal.model.Question" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Exam - Exam Portal</title>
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

        .timer {
            background: linear-gradient(45deg, #51cf66, #40c057);
            color: white;
            padding: 10px 20px;
            border-radius: 25px;
            font-weight: 600;
            font-size: 1.1rem;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .timer.warning {
            background: linear-gradient(45deg, #ffc107, #e0a800);
            animation: pulse 1s infinite;
        }

        .timer.danger {
            background: linear-gradient(45deg, #ff6b6b, #ee5a52);
            animation: pulse 0.5s infinite;
        }

        .timer::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
            animation: shimmer 2s infinite;
        }

        .time-warning {
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            background: rgba(255, 107, 107, 0.95);
            color: white;
            padding: 30px;
            border-radius: 20px;
            text-align: center;
            z-index: 1000;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
            display: none;
            animation: slideIn 0.3s ease-out;
        }

        .time-warning.show {
            display: block;
        }

        .time-warning h3 {
            margin-bottom: 15px;
            font-size: 1.5rem;
        }

        .time-warning p {
            margin-bottom: 20px;
            font-size: 1.1rem;
        }

        .time-warning button {
            background: white;
            color: #ff6b6b;
            border: none;
            padding: 10px 20px;
            border-radius: 25px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .time-warning button:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.2);
        }

        .container {
            max-width: 1000px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .exam-header {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            animation: slideUp 0.6s ease-out;
        }

        .exam-title {
            font-size: 2.5rem;
            margin-bottom: 15px;
            background: linear-gradient(45deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .exam-description {
            font-size: 1.2rem;
            color: #666;
            margin-bottom: 20px;
        }

        .exam-meta {
            display: flex;
            gap: 30px;
            flex-wrap: wrap;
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

        .exam-form {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            animation: slideUp 0.8s ease-out;
        }

        .question {
            margin-bottom: 40px;
            padding: 25px;
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 15px;
            border: 2px solid transparent;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .question:hover {
            border-color: #667eea;
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.1);
        }

        .question::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: linear-gradient(45deg, #667eea, #764ba2);
        }

        .question-text {
            font-size: 1.3rem;
            font-weight: 600;
            color: #333;
            margin-bottom: 20px;
            line-height: 1.5;
        }

        .options {
            display: grid;
            gap: 15px;
        }

        .option {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 15px 20px;
            background: white;
            border: 2px solid #e1e5e9;
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .option:hover {
            border-color: #667eea;
            background: rgba(102, 126, 234, 0.05);
            transform: translateX(5px);
        }

        .option input[type="radio"] {
            width: 20px;
            height: 20px;
            accent-color: #667eea;
            cursor: pointer;
        }

        .option.selected {
            border-color: #667eea;
            background: rgba(102, 126, 234, 0.1);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.2);
        }

        .option-label {
            font-size: 1.1rem;
            color: #333;
            font-weight: 500;
            flex: 1;
        }

        .submit-section {
            text-align: center;
            margin-top: 40px;
            padding-top: 30px;
            border-top: 2px solid #e1e5e9;
        }

        .submit-btn {
            background: linear-gradient(45deg, #51cf66, #40c057);
            color: white;
            border: none;
            padding: 15px 40px;
            border-radius: 25px;
            font-size: 1.2rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            position: relative;
            overflow: hidden;
        }

        .submit-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(81, 207, 102, 0.3);
        }

        .submit-btn:active {
            transform: translateY(0);
        }

        .submit-btn::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
            transition: left 0.5s;
        }

        .submit-btn:hover::before {
            left: 100%;
        }

        .progress-bar {
            background: rgba(255, 255, 255, 0.2);
            height: 6px;
            border-radius: 3px;
            margin-bottom: 20px;
            overflow: hidden;
        }

        .progress-fill {
            background: linear-gradient(45deg, #51cf66, #40c057);
            height: 100%;
            border-radius: 3px;
            transition: width 0.3s ease;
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

        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }

        @keyframes shimmer {
            0% { left: -100%; }
            100% { left: 100%; }
        }

        @keyframes slideIn {
            from {
                opacity: 0;
                transform: translate(-50%, -50%) scale(0.8);
            }
            to {
                opacity: 1;
                transform: translate(-50%, -50%) scale(1);
            }
        }

        @media (max-width: 768px) {
            .exam-meta {
                flex-direction: column;
                gap: 15px;
            }

            .exam-title {
                font-size: 2rem;
            }

            .question {
                padding: 20px;
            }

            .option {
                padding: 12px 15px;
            }
        }
    </style>
</head>
<body>
    <%
        Exam exam = (Exam) request.getAttribute("exam");
        List<Question> questions = (List<Question>) request.getAttribute("questions");
    %>

    <div class="header">
        <div class="header-content">
            <div class="logo">
                <i class="fas fa-graduation-cap"></i> Exam Portal
            </div>
            <div class="timer" id="timer">
                <i class="fas fa-clock"></i>
                <span id="time-display">00:00</span>
            </div>
        </div>
    </div>

    <div class="container">
        <div class="exam-header">
            <h1 class="exam-title"><%= exam.getTitle() %></h1>
            <p class="exam-description"><%= exam.getDescription() %></p>
            <div class="exam-meta">
                <div class="meta-item">
                    <i class="fas fa-clock"></i>
                    <span>Duration: <%= exam.getDurationMinutes() %> minutes</span>
                </div>
                <div class="meta-item">
                    <i class="fas fa-star"></i>
                    <span>Total Marks: <%= exam.getTotalMarks() %></span>
                </div>
                <div class="meta-item">
                    <i class="fas fa-question-circle"></i>
                    <span>Questions: <%= questions.size() %></span>
                </div>
            </div>
        </div>

        <form method="post" action="<%= request.getContextPath() %>/exam" id="examForm">
            <input type="hidden" name="examId" value="<%= exam.getId() %>" />
            
            <div class="exam-form">
                <div class="progress-bar">
                    <div class="progress-fill" id="progressFill" style="width: 0%"></div>
                </div>

                <%
                    int idx = 1;
                    for (Question q : questions) {
                %>
                    <div class="question" data-question="<%= idx %>">
                        <div class="question-text">
                            <strong>Question <%= idx++ %>:</strong> <%= q.getText() %>
                        </div>
                        <div class="options">
                            <label class="option" for="q<%= q.getId() %>_A">
                                <input type="radio" name="q_<%= q.getId() %>" value="A" id="q<%= q.getId() %>_A" required />
                                <span class="option-label">A. <%= q.getOptionA() %></span>
                            </label>
                            <label class="option" for="q<%= q.getId() %>_B">
                                <input type="radio" name="q_<%= q.getId() %>" value="B" id="q<%= q.getId() %>_B" required />
                                <span class="option-label">B. <%= q.getOptionB() %></span>
                            </label>
                            <label class="option" for="q<%= q.getId() %>_C">
                                <input type="radio" name="q_<%= q.getId() %>" value="C" id="q<%= q.getId() %>_C" required />
                                <span class="option-label">C. <%= q.getOptionC() %></span>
                            </label>
                            <label class="option" for="q<%= q.getId() %>_D">
                                <input type="radio" name="q_<%= q.getId() %>" value="D" id="q<%= q.getId() %>_D" required />
                                <span class="option-label">D. <%= q.getOptionD() %></span>
                            </label>
                        </div>
                    </div>
                <%
                    }
                %>

                <div class="submit-section">
                    <button type="submit" class="submit-btn">
                        <i class="fas fa-paper-plane"></i> Submit Exam
                    </button>
                </div>
            </div>
        </form>
    </div>

    <!-- Time Warning Modal -->
    <div class="time-warning" id="timeWarning">
        <h3><i class="fas fa-exclamation-triangle"></i> Time Warning!</h3>
        <p id="warningMessage">You have limited time remaining!</p>
        <button onclick="closeWarning()">Continue Exam</button>
    </div>

    <script>
        // Enhanced Timer functionality
        const examDuration = <%= exam != null ? exam.getDurationMinutes() : 30 %>; // Default to 30 minutes if exam is null
        const duration = examDuration * 60; // Convert to seconds
        let timeLeft = duration;
        const timerDisplay = document.getElementById('time-display');
        const timer = document.getElementById('timer');
        const timeWarning = document.getElementById('timeWarning');
        const warningMessage = document.getElementById('warningMessage');
        let warningShown = false;
        let finalWarningShown = false;

        // Debug logging
        console.log('=== EXAM TIMER DEBUG ===');
        console.log('Exam object:', <%= exam != null ? "exists" : "null" %>);
        console.log('Exam duration (minutes):', examDuration);
        console.log('Timer duration (seconds):', duration);
        console.log('Timer display element:', timerDisplay);
        console.log('Timer element:', timer);
        console.log('Initial timeLeft:', timeLeft);

        function updateTimer() {
            try {
                const minutes = Math.floor(timeLeft / 60);
                const seconds = timeLeft % 60;
                
                if (timerDisplay) {
                    timerDisplay.textContent = `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
                } else {
                    console.error('Timer display element not found');
                    return;
                }
                
                // Timer color changes based on remaining time
                if (timeLeft <= 60) {
                    if (timer) timer.className = 'timer danger';
                    if (!finalWarningShown) {
                        showTimeWarning('Only 1 minute remaining! Please submit your exam now!', true);
                        finalWarningShown = true;
                    }
                } else if (timeLeft <= 300) { // 5 minutes
                    if (timer) timer.className = 'timer warning';
                    if (!warningShown) {
                        showTimeWarning('Only 5 minutes remaining! Please review your answers and submit soon.', false);
                        warningShown = true;
                    }
                }
                
                if (timeLeft <= 0) {
                    clearInterval(timerInterval);
                    showTimeWarning('Time\'s up! Your exam will be submitted automatically.', true);
                    setTimeout(() => {
                        const examForm = document.getElementById('examForm');
                        if (examForm) {
                            examForm.submit();
                        }
                    }, 2000);
                    return;
                }
                timerDisplay.innerHTML=minutes.toString().padStart(2, '0') + ':' + seconds.toString().padStart(2, '0');
                timeLeft--;
            } catch (error) {
                console.error('Error in updateTimer:', error);
            }
        }

        function showTimeWarning(message, isFinal) {
            try {
                if (warningMessage) {
                    warningMessage.textContent = message;
                }
                if (timeWarning) {
                    timeWarning.classList.add('show');
                    
                    if (isFinal) {
                        timeWarning.style.background = 'rgba(255, 107, 107, 0.95)';
                    } else {
                        timeWarning.style.background = 'rgba(255, 193, 7, 0.95)';
                    }
                }
            } catch (error) {
                console.error('Error in showTimeWarning:', error);
            }
        }

        function closeWarning() {
            try {
                if (timeWarning) {
                    timeWarning.classList.remove('show');
                }
            } catch (error) {
                console.error('Error in closeWarning:', error);
            }
        }

        // Update timer every second
        const timerInterval = setInterval(updateTimer, 1000);
        
        // Initialize timer immediately
        updateTimer();
        
        // Fallback timer check
        setTimeout(() => {
            if (timerDisplay && timerDisplay.textContent === '00:00' && timeLeft > 0) {
                console.warn('Timer display not updating, forcing update...');
                updateTimer();
            }
        }, 2000);

        // Progress bar functionality
        function updateProgress() {
            const totalQuestions = <%= questions.size() %>;
            const answeredQuestions = document.querySelectorAll('input[type="radio"]:checked').length;
            const progress = (answeredQuestions / totalQuestions) * 100;
            document.getElementById('progressFill').style.width = progress + '%';
        }

        // Add event listeners to radio buttons
        document.querySelectorAll('input[type="radio"]').forEach(radio => {
            radio.addEventListener('change', function() {
                // Remove selected class from all options in this question
                const question = this.closest('.question');
                question.querySelectorAll('.option').forEach(option => {
                    option.classList.remove('selected');
                });
                
                // Add selected class to the chosen option
                this.closest('.option').classList.add('selected');
                
                updateProgress();
            });
        });

        // Form submission confirmation
        document.getElementById('examForm').addEventListener('submit', function(e) {
            const answeredQuestions = document.querySelectorAll('input[type="radio"]:checked').length;
            const totalQuestions = <%= questions.size() %>;
            
            if (answeredQuestions < totalQuestions) {
                if (!confirm(`You have only answered ${answeredQuestions} out of ${totalQuestions} questions. Are you sure you want to submit?`)) {
                    e.preventDefault();
                    return;
                }
            }
            
            clearInterval(timerInterval);
        });

        // Add pulse animation for warning
        const style = document.createElement('style');
        style.textContent = `
            @keyframes pulse {
                0% { transform: scale(1); }
                50% { transform: scale(1.05); }
                100% { transform: scale(1); }
            }
        `;
        document.head.appendChild(style);

        // Initialize progress bar
        updateProgress();
    </script>
</body>
</html> 