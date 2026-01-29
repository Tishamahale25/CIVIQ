<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Timer Debug - Exam Portal</title>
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

        .timer {
            background: linear-gradient(45deg, #51cf66, #40c057);
            color: white;
            padding: 15px 30px;
            border-radius: 25px;
            font-weight: 600;
            font-size: 1.2rem;
            display: flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s ease;
        }

        .timer.warning {
            background: linear-gradient(45deg, #ffc107, #e0a800);
            animation: pulse 1s infinite;
        }

        .timer.danger {
            background: linear-gradient(45deg, #ff6b6b, #ee5a52);
            animation: pulse 0.5s infinite;
        }

        .container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 0 20px;
        }

        .debug-info {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            margin-bottom: 20px;
        }

        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }
    </style>
</head>
<body>
    <div class="header">
        <div class="header-content">
            <div class="logo">
                <i class="fas fa-graduation-cap"></i> Exam Portal - Timer Debug
            </div>
            <div class="timer" id="timer">
                <i class="fas fa-clock"></i>
                <span id="time-display">00:00</span>
            </div>
        </div>
    </div>

    <div class="container">
        <div class="debug-info">
            <h2>Timer Debug Information</h2>
            <p><strong>Duration:</strong> <span id="duration-info">Loading...</span></p>
            <p><strong>Time Left:</strong> <span id="time-left-info">Loading...</span></p>
            <p><strong>Timer Element:</strong> <span id="timer-element-info">Loading...</span></p>
            <p><strong>Display Element:</strong> <span id="display-element-info">Loading...</span></p>
            <p><strong>Console Logs:</strong> Check browser console for detailed logs</p>
        </div>
    </div>

    <script>
        // Test with a 2-minute duration
        const duration = 2 * 60; // 2 minutes in seconds
        let timeLeft = duration;
        const timerDisplay = document.getElementById('time-display');
        const timer = document.getElementById('timer');

        // Debug information
        document.getElementById('duration-info').textContent = duration + ' seconds (' + Math.floor(duration/60) + ' minutes)';
        document.getElementById('timer-element-info').textContent = timer ? 'Found' : 'Not Found';
        document.getElementById('display-element-info').textContent = timerDisplay ? 'Found' : 'Not Found';

        console.log('=== TIMER DEBUG START ===');
        console.log('Duration:', duration, 'seconds');
        console.log('Timer element:', timer);
        console.log('Timer display element:', timerDisplay);
        console.log('Initial timeLeft:', timeLeft);

        function updateTimer() {
            try {
                const minutes = Math.floor(timeLeft / 60);
                const seconds = timeLeft % 60;
                const timeString = `${minutes.toString().padStart(2, '0')}:${seconds.toString().padStart(2, '0')}`;
                
                console.log('Updating timer - timeLeft:', timeLeft, 'timeString:', timeString);
                
                if (timerDisplay) {
                    timerDisplay.textContent = timeString;
                    console.log('Timer display updated successfully');
                } else {
                    console.error('Timer display element not found!');
                    return;
                }
                
                // Update debug info
                document.getElementById('time-left-info').textContent = timeLeft + ' seconds (' + timeString + ')';
                
                // Timer color changes based on remaining time
                if (timeLeft <= 60) {
                    if (timer) timer.className = 'timer danger';
                    console.log('Timer set to danger mode');
                } else if (timeLeft <= 120) { // 2 minutes warning
                    if (timer) timer.className = 'timer warning';
                    console.log('Timer set to warning mode');
                } else {
                    if (timer) timer.className = 'timer';
                    console.log('Timer set to normal mode');
                }
                
                if (timeLeft <= 0) {
                    clearInterval(timerInterval);
                    console.log('Timer finished!');
                    alert('Timer finished!');
                    return;
                }
                
                timeLeft--;
            } catch (error) {
                console.error('Error in updateTimer:', error);
            }
        }

        // Start timer
        console.log('Starting timer interval...');
        const timerInterval = setInterval(updateTimer, 1000);
        
        // Initialize timer immediately
        console.log('Initializing timer...');
        updateTimer();
        
        console.log('=== TIMER DEBUG END ===');
    </script>
</body>
</html>
