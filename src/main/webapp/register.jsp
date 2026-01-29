<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - Exam Portal</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;600&display=swap" rel="stylesheet">
    <style>
        /* --- Base Setup & Animated Background (Consistent with previous pages) --- */
        :root {
            --primary-color: #00aaff;
            --secondary-color: #aa00ff;
            --error-color: #ff5252;
            --background-color: #121212;
            --text-color: #e0e0e0;
            --glow-color: rgba(0, 170, 255, 0.5);
            --secondary-glow-color: rgba(170, 0, 255, 0.5);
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
            width: 400px;
            animation: fadeIn 0.5s ease-in-out forwards;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: scale(0.95); }
            to { opacity: 1; transform: scale(1); }
        }

        h2 {
            font-size: 2.2em;
            font-weight: 600;
            color: #fff;
            margin-bottom: 25px;
        }
        
        /* --- Form Styling --- */
        form {
            display: flex;
            flex-direction: column;
        }
        
        label {
            text-align: left;
            margin-bottom: 8px;
            font-weight: 300;
            font-size: 0.9em;
            color: rgba(255, 255, 255, 0.8);
        }

        input[type="text"],
        input[type="email"],
        input[type="password"] {
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid var(--secondary-color);
            border-radius: 8px;
            padding: 12px;
            font-family: 'Poppins', sans-serif;
            color: var(--text-color);
            font-size: 1em;
            margin-bottom: 20px;
            transition: all 0.3s ease;
        }

        input[type="text"]:focus,
        input[type="email"]:focus,
        input[type="password"]:focus {
            outline: none;
            border-color: #fff;
            box-shadow: 0 0 15px var(--secondary-glow-color);
        }

        /* --- Error Message Styling --- */
        .error-message {
            background-color: rgba(255, 82, 82, 0.2);
            border: 1px solid var(--error-color);
            color: #fff;
            padding: 10px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 0.9em;
        }

        /* --- Button & Link Styling --- */
        .btn {
            padding: 12px 24px;
            text-decoration: none;
            color: #fff;
            background-color: var(--secondary-color); /* Register button uses secondary color */
            border: none;
            border-radius: 50px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 1em;
            font-family: 'Poppins', sans-serif;
        }

        .btn:hover {
            box-shadow: 0 0 25px var(--secondary-glow-color), 0 0 50px var(--secondary-glow-color);
            transform: translateY(-3px);
        }
        
        p {
            margin-top: 25px;
            font-weight: 300;
        }
        
        p a {
            color: var(--primary-color);
            font-weight: 600;
            text-decoration: none;
            transition: color 0.3s ease;
        }
        
        p a:hover {
            color: #fff;
            text-decoration: underline;
        }

    </style>
</head>
<body>

    <div class="container">
        <h2>Register</h2>
        
        <%-- This JSP code block checks for and displays an error message --%>
        <% 
            String error = (String) request.getAttribute("error"); 
            if (error != null) { 
        %>
            <p class="error-message"><%= error %></p>
        <% 
            } 
        %>

        <form method="post" action="register">
            <label for="name">Name</label>
            <input type="text" id="name" name="name" required />

            <label for="email">Email</label>
            <input type="email" id="email" name="email" required />
            
            <label for="password">Password</label>
            <input type="password" id="password" name="password" required />
            
            <button type="submit" class="btn">Register</button>
        </form>

        <p>Already have an account? <a href="login.jsp">Login</a></p>
    </div>

</body>
</html>