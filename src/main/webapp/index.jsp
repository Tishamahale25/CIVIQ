<%@ page contentType="text/html; charset=UTF-8" language="java"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Welcome to the Future of Exams</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;600&display=swap" rel="stylesheet">
    <style>
        /* --- Base Setup & Animated Background --- */
        :root {
            --primary-color: #00aaff;
            --secondary-color: #aa00ff;
            --background-color: #121212;
            --text-color: #e0e0e0;
            --glow-color: rgba(0, 170, 255, 0.5);
        }

        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            color: var(--text-color);
            background: linear-gradient(-45deg, #ee7752, #e73c7e, #23a6d5, #23d5ab);
            background-size: 400% 400%;
            animation: gradientBG 15s ease infinite;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            overflow: hidden;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        /* --- Content Container --- */
        .container {
            text-align: center;
            padding: 40px;
            background: rgba(0, 0, 0, 0.6);
            border-radius: 15px;
            box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.37);
            backdrop-filter: blur(10px);
            -webkit-backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.18);
            max-width: 90%;
            width: 600px;
        }

        /* --- Typing Animation for H1 --- */
        h1 {
            font-size: 2.5em;
            font-weight: 600;
            color: #fff;
            border-right: 2px solid rgba(255, 255, 255, .75);
            white-space: nowrap;
            overflow: hidden;
            margin: 0 auto 16px auto;
            animation: blinkCursor 750ms step-end infinite;
        }

        @keyframes blinkCursor {
            from, to { border-color: transparent; }
            50% { border-color: rgba(255, 255, 255, .75); }
        }
        
        /* --- Fade-in Animations for Paragraphs --- */
        p {
            font-size: 1.1em;
            font-weight: 300;
            opacity: 0;
            animation: fadeIn 1s ease-in-out forwards;
        }

        .subtitle {
            animation-delay: 2.5s; /* Staggered animation */
        }
        
        .links {
             animation-delay: 3s; /* Staggered animation */
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* --- Animated Buttons --- */
        .button-container {
            margin-top: 30px;
        }

        .btn {
            display: inline-block;
            padding: 12px 24px;
            margin: 0 10px;
            text-decoration: none;
            color: #fff;
            background-color: transparent;
            border: 2px solid var(--primary-color);
            border-radius: 50px;
            font-weight: 600;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .btn:hover {
            color: var(--background-color);
            background-color: var(--primary-color);
            box-shadow: 0 0 25px var(--glow-color), 0 0 50px var(--glow-color);
            transform: translateY(-3px);
        }
        
        .btn.register {
            border-color: var(--secondary-color);
        }
        
        .btn.register:hover {
             background-color: var(--secondary-color);
             box-shadow: 0 0 25px var(--secondary-color), 0 0 50px var(--secondary-color);
        }

    </style>
</head>
<body>

    <div class="container">
        <h1 id="typing-heading"></h1>
        <p class="subtitle">COMPUTERIZED INTELLIGENT VISUAL INTERFACE FOR QUIZ.</p>
        <div class="button-container links">
            <a href="login.jsp" class="btn login">Login</a>
            <a href="register.jsp" class="btn register">Register</a>
        </div>
    </div>

    <script>
        // --- JavaScript for Typing Effect ---
        const headingElement = document.getElementById('typing-heading');
        const textToType = "Welcome to CIVIQ ";
        let charIndex = 0;

        function type() {
            if (charIndex < textToType.length) {
                headingElement.textContent += textToType.charAt(charIndex);
                charIndex++;
                setTimeout(type, 100); // Adjust speed of typing here (in ms)
            }
        }

        // Start typing after the page loads
        document.addEventListener('DOMContentLoaded', type);
    </script>

</body>
</html>