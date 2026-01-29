<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.examportal.model.Exam" %>
<%@ page import="com.examportal.model.Result" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Dashboard - Exam Portal</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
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

        .dashboard-header {
            text-align: center;
            margin-bottom: 40px;
            animation: fadeInUp 0.8s ease-out;
        }

        .dashboard-header h1 {
            font-size: 3rem;
            margin-bottom: 10px;
            background: linear-gradient(45deg, #667eea, #764ba2);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .dashboard-header p {
            font-size: 1.2rem;
            color: rgba(255, 255, 255, 0.9);
        }

        .content-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
            margin-bottom: 40px;
        }

        .section {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            animation: slideUp 0.6s ease-out;
        }

        .section h3 {
            font-size: 1.8rem;
            margin-bottom: 20px;
            color: #333;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .exam-list {
            list-style: none;
        }

        .exam-item {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 15px;
            transition: all 0.3s ease;
            border: 2px solid transparent;
            position: relative;
            overflow: hidden;
        }

        .exam-item:hover {
            transform: translateY(-3px);
            border-color: #667eea;
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.2);
        }

        .exam-item::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 3px;
            background: linear-gradient(45deg, #667eea, #764ba2);
        }

        .exam-title {
            font-size: 1.2rem;
            font-weight: bold;
            color: #333;
            margin-bottom: 10px;
        }

        .exam-meta {
            display: flex;
            gap: 20px;
            margin-bottom: 15px;
            font-size: 0.9rem;
            color: #666;
        }

        .meta-item {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .meta-item i {
            color: #667eea;
        }

        .take-exam-btn {
            background: linear-gradient(45deg, #51cf66, #40c057);
            color: white;
            text-decoration: none;
            padding: 10px 20px;
            border-radius: 25px;
            font-weight: 600;
            transition: all 0.3s ease;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .take-exam-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(81, 207, 102, 0.3);
        }

        .results-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .results-table th,
        .results-table td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #e1e5e9;
        }

        .results-table th {
            background: linear-gradient(45deg, #667eea, #764ba2);
            color: white;
            font-weight: 600;
        }

        .results-table tr:hover {
            background: rgba(102, 126, 234, 0.05);
        }

        .score {
            font-weight: bold;
            color: #51cf66;
        }

        .empty-state {
            text-align: center;
            padding: 40px 20px;
            color: #666;
        }

        .empty-state i {
            font-size: 3rem;
            margin-bottom: 15px;
            color: #ccc;
        }

        .empty-state h4 {
            font-size: 1.3rem;
            margin-bottom: 10px;
        }

        .results-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 30px;
            align-items: center;
        }

        .chart-container {
            display: flex;
            justify-content: center;
            align-items: center;
            background: #f8f9fa;
            border-radius: 15px;
            padding: 20px;
        }

        .results-summary {
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            border-radius: 15px;
            padding: 25px;
        }

        .results-summary h4 {
            color: #333;
            margin-bottom: 20px;
            font-size: 1.3rem;
            text-align: center;
        }

        .summary-stats {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .stat-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 15px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .stat-label {
            font-weight: 600;
            color: #666;
        }

        .stat-value {
            font-weight: bold;
            color: #667eea;
            font-size: 1.1rem;
        }

        .footer {
            text-align: center;
            margin-top: 60px;
            padding: 20px;
            color: rgba(255, 255, 255, 0.8);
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
            .content-grid {
                grid-template-columns: 1fr;
            }
            
            .header-content {
                flex-direction: column;
                gap: 15px;
            }

            .dashboard-header h1 {
                font-size: 2rem;
            }

            .exam-meta {
                flex-direction: column;
                gap: 10px;
            }

            .results-container {
                grid-template-columns: 1fr;
                gap: 20px;
            }

            .chart-container {
                padding: 15px;
            }

            #resultsChart {
                max-width: 300px;
                max-height: 300px;
            }

            .exam-history-container {
                margin-top: 20px;
            }

            .history-filters {
                display: flex;
                gap: 10px;
                margin-bottom: 20px;
                flex-wrap: wrap;
            }

            .filter-btn {
                padding: 8px 16px;
                border: 2px solid #667eea;
                background: transparent;
                color: #667eea;
                border-radius: 20px;
                cursor: pointer;
                transition: all 0.3s ease;
                font-weight: 600;
            }

            .filter-btn.active,
            .filter-btn:hover {
                background: #667eea;
                color: white;
            }

            .history-list {
                display: flex;
                flex-direction: column;
                gap: 20px;
            }

            .history-item {
                background: rgba(255, 255, 255, 0.95);
                backdrop-filter: blur(10px);
                border-radius: 15px;
                padding: 20px;
                box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
                transition: all 0.3s ease;
                border-left: 4px solid #667eea;
            }

            .history-item:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
            }

            .history-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 15px;
            }

            .test-info h4 {
                margin: 0;
                color: #333;
                font-size: 1.1rem;
            }

            .test-date {
                color: #666;
                font-size: 0.9rem;
                display: flex;
                align-items: center;
                gap: 5px;
            }

            .score-badge {
                padding: 8px 16px;
                border-radius: 20px;
                font-weight: bold;
                font-size: 1.1rem;
            }

            .score-badge.excellent {
                background: linear-gradient(45deg, #51cf66, #40c057);
                color: white;
            }

            .score-badge.good {
                background: linear-gradient(45deg, #74c0fc, #339af0);
                color: white;
            }

            .score-badge.poor {
                background: linear-gradient(45deg, #ff6b6b, #ee5a52);
                color: white;
            }

            .stat-grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(120px, 1fr));
                gap: 15px;
                margin-bottom: 15px;
            }

            .stat-card {
                display: flex;
                align-items: center;
                gap: 10px;
                padding: 10px;
                background: rgba(102, 126, 234, 0.1);
                border-radius: 10px;
                transition: all 0.3s ease;
            }

            .stat-card:hover {
                background: rgba(102, 126, 234, 0.2);
                transform: scale(1.05);
            }

            .stat-icon {
                width: 40px;
                height: 40px;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                background: linear-gradient(45deg, #667eea, #764ba2);
                color: white;
                font-size: 1.1rem;
            }

            .stat-content {
                display: flex;
                flex-direction: column;
            }

            .stat-number {
                font-size: 1.2rem;
                font-weight: bold;
                color: #333;
            }

            .stat-label {
                font-size: 0.8rem;
                color: #666;
            }

            .progress-bar {
                width: 100%;
                height: 8px;
                background: rgba(102, 126, 234, 0.2);
                border-radius: 4px;
                overflow: hidden;
            }

            .progress-fill {
                height: 100%;
                background: linear-gradient(45deg, #667eea, #764ba2);
                border-radius: 4px;
                transition: width 0.3s ease;
            }

            @media (max-width: 768px) {
                .history-header {
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 10px;
                }

                .stat-grid {
                    grid-template-columns: repeat(2, 1fr);
                }

                .filter-btn {
                    font-size: 0.9rem;
                    padding: 6px 12px;
                }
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
            <div class="user-info">
                <span><i class="fas fa-user"></i> Student Dashboard</span>
                <a href="<%= request.getContextPath() %>/logout" class="logout-btn">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </div>
    </div>

    <div class="container">
        <div class="dashboard-header">
            <h1><i class="fas fa-tachometer-alt"></i> Student Dashboard</h1>
            <p>Take exams and track your progress</p>
        </div>

        <div class="content-grid">
            <div class="section">
                <h3><i class="fas fa-book"></i> Available Exams</h3>
                <%
                    List<Exam> exams = (List<Exam>) request.getAttribute("exams");
                    if (exams != null && !exams.isEmpty()) {
                %>
                    <ul class="exam-list">
                        <% for (Exam exam : exams) { %>
                            <li class="exam-item">
                                <div class="exam-title"><%= exam.getTitle() %></div>
                                <div class="exam-meta">
                                    <div class="meta-item">
                                        <i class="fas fa-clock"></i>
                                        <span><%= exam.getDurationMinutes() %> minutes</span>
                                    </div>
                                    <div class="meta-item">
                                        <i class="fas fa-star"></i>
                                        <span><%= exam.getTotalMarks() %> marks</span>
                                    </div>
                                </div>
                                <div style="display: flex; gap: 10px; flex-wrap: wrap;">
                                    <a href="<%= request.getContextPath() %>/exam?id=<%= exam.getId() %>" class="take-exam-btn">
                                        <i class="fas fa-play"></i> Take Exam
                                    </a>
                                    <a href="<%= request.getContextPath() %>/student-mock-tests?examId=<%= exam.getId() %>" class="take-exam-btn" style="background: linear-gradient(45deg, #ffc107, #e0a800);">
                                        <i class="fas fa-clipboard-list"></i> Mock Tests
                                    </a>
                                </div>
                            </li>
                        <% } %>
                    </ul>
                <% } else { %>
                    <div class="empty-state">
                        <i class="fas fa-clipboard-list"></i>
                        <h4>No Exams Available</h4>
                        <p>There are no exams available at the moment. Please check back later.</p>
                    </div>
                <% } %>
            </div>

            <div class="section">
                <h3><i class="fas fa-chart-pie"></i> Your Results</h3>
                <%
                    List<Result> results = (List<Result>) request.getAttribute("results");
                    if (results != null && !results.isEmpty()) {
                %>
                    <div class="results-container">
                        <div class="chart-container">
                            <canvas id="resultsChart" width="400" height="400"></canvas>
                        </div>
                        <div class="results-summary">
                            <h4>Performance Summary</h4>
                            <div class="summary-stats">
                                <div class="stat-item">
                                    <span class="stat-label">Total Tests:</span>
                                    <span class="stat-value"><%= results.size() %></span>
                                </div>
                                <div class="stat-item">
                                    <span class="stat-label">Average Score:</span>
                                    <span class="stat-value">
                                        <%= String.format("%.1f", results.stream().mapToInt(Result::getScore).average().orElse(0.0)) %>%
                                    </span>
                                </div>
                                <div class="stat-item">
                                    <span class="stat-label">Highest Score:</span>
                                    <span class="stat-value">
                                        <%= results.stream().mapToInt(Result::getScore).max().orElse(0) %>%
                                    </span>
                                </div>
                            </div>
                        </div>
                    </div>
                <% } else { %>
                    <div class="empty-state">
                        <i class="fas fa-trophy"></i>
                        <h4>No Results Yet</h4>
                        <p>You haven't completed any exams yet. Your results will appear here.</p>
                    </div>
                <% } %>
            </div>

            <!-- Exam History Section -->
            <div class="section">
                <h3><i class="fas fa-history"></i> Exam History</h3>
                <%
                    if (results != null && !results.isEmpty()) {
                %>
                    <div class="exam-history-container">
                        <div class="history-filters">
                            <button class="filter-btn active" data-filter="all">All Tests</button>
                            <button class="filter-btn" data-filter="exam">Exams</button>
                            <button class="filter-btn" data-filter="mock">Mock Tests</button>
                        </div>
                        <div class="history-list">
                            <% for (Result result : results) { %>
                                <div class="history-item" data-type="<%= result.getMockTestId() != null ? "mock" : "exam" %>">
                                    <div class="history-header">
                                        <div class="test-info">
                                            <h4>
                                                <%= result.getMockTestId() != null ? "Mock Test" : "Exam" %> 
                                                #<%= result.getMockTestId() != null ? result.getMockTestId() : result.getExamId() %>
                                            </h4>
                                            <span class="test-date">
                                                <i class="fas fa-calendar"></i>
                                                <%= result.getSubmittedAt().toLocalDate() %>
                                            </span>
                                        </div>
                                        <div class="score-badge <%= result.getScore() >= 80 ? "excellent" : (result.getScore() >= 60 ? "good" : "poor") %>">
                                            <%= result.getScore() %>%
                                        </div>
                                    </div>
                                    <div class="history-stats">
                                        <div class="stat-grid">
                                            <div class="stat-card">
                                                <div class="stat-icon">
                                                    <i class="fas fa-question-circle"></i>
                                                </div>
                                                <div class="stat-content">
                                                    <span class="stat-number"><%= result.getTotalQuestions() %></span>
                                                    <span class="stat-label">Total Questions</span>
                                                </div>
                                            </div>
                                            <div class="stat-card">
                                                <div class="stat-icon">
                                                    <i class="fas fa-check-circle"></i>
                                                </div>
                                                <div class="stat-content">
                                                    <span class="stat-number"><%= result.getCorrectAnswers() %></span>
                                                    <span class="stat-label">Correct</span>
                                                </div>
                                            </div>
                                            <div class="stat-card">
                                                <div class="stat-icon">
                                                    <i class="fas fa-times-circle"></i>
                                                </div>
                                                <div class="stat-content">
                                                    <span class="stat-number"><%= result.getWrongAnswers() %></span>
                                                    <span class="stat-label">Wrong</span>
                                                </div>
                                            </div>
                                            <div class="stat-card">
                                                <div class="stat-icon">
                                                    <i class="fas fa-forward"></i>
                                                </div>
                                                <div class="stat-content">
                                                    <span class="stat-number"><%= result.getSkippedQuestions() %></span>
                                                    <span class="stat-label">Skipped</span>
                                                </div>
                                            </div>
                                            <div class="stat-card">
                                                <div class="stat-icon">
                                                    <i class="fas fa-edit"></i>
                                                </div>
                                                <div class="stat-content">
                                                    <span class="stat-number"><%= result.getAttemptedQuestions() %></span>
                                                    <span class="stat-label">Attempted</span>
                                                </div>
                                            </div>
                                            <div class="stat-card">
                                                <div class="stat-icon">
                                                    <i class="fas fa-clock"></i>
                                                </div>
                                                <div class="stat-content">
                                                    <span class="stat-number"><%= result.getTimeTakenMinutes() %></span>
                                                    <span class="stat-label">Minutes</span>
                                                </div>
                                            </div>
                                        </div>
                                        <div class="progress-bar">
                                            <div class="progress-fill" style="width: <%= result.getScore() %>%"></div>
                                        </div>
                                    </div>
                                </div>
                            <% } %>
                        </div>
                    </div>
                <% } else { %>
                    <div class="empty-state">
                        <i class="fas fa-history"></i>
                        <h4>No Exam History</h4>
                        <p>Your exam history will appear here once you complete some tests.</p>
                    </div>
                <% } %>
            </div>
        </div>
    </div>

    <div class="footer">
        <p>&copy; 2025 Exam Portal - Built by Vaishnavi and Tisha </p>
    </div>

    <script>
        // Add smooth animations to exam items
        document.addEventListener('DOMContentLoaded', function() {
            const examItems = document.querySelectorAll('.exam-item');
            examItems.forEach((item, index) => {
                item.style.animationDelay = `${index * 0.1}s`;
            });

            // Create pie chart for results
            createResultsChart();
        });

        // Add hover effects to exam items
        document.querySelectorAll('.exam-item').forEach(item => {
            item.addEventListener('mouseenter', function() {
                this.style.transform = 'translateY(-3px) scale(1.02)';
            });
            
            item.addEventListener('mouseleave', function() {
                this.style.transform = 'translateY(0) scale(1)';
            });
        });

        // Filter functionality for exam history
        document.querySelectorAll('.filter-btn').forEach(btn => {
            btn.addEventListener('click', function() {
                // Remove active class from all buttons
                document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
                // Add active class to clicked button
                this.classList.add('active');
                
                const filter = this.getAttribute('data-filter');
                const historyItems = document.querySelectorAll('.history-item');
                
                historyItems.forEach(item => {
                    if (filter === 'all' || item.getAttribute('data-type') === filter) {
                        item.style.display = 'block';
                        item.style.animation = 'fadeInUp 0.5s ease-out';
                    } else {
                        item.style.display = 'none';
                    }
                });
            });
        });

        function createResultsChart() {
            const ctx = document.getElementById('resultsChart');
            if (!ctx) {
                console.log('Chart canvas not found');
                return;
            }

            // Get results data from the page
            const results = [
                <% if (results != null && !results.isEmpty()) { %>
                    <% for (int i = 0; i < results.size(); i++) { %>
                        {
                            examId: <%= results.get(i).getExamId() != null ? results.get(i).getExamId() : 0 %>,
                            mockTestId: <%= results.get(i).getMockTestId() != null ? results.get(i).getMockTestId() : 0 %>,
                            score: <%= results.get(i).getScore() %>,
                            isMockTest: <%= results.get(i).getMockTestId() != null ? "true" : "false" %>
                        }<%= i < results.size() - 1 ? "," : "" %>
                    <% } %>
                <% } %>
            ];

            console.log('Results data:', results);

            if (results.length === 0) {
                console.log('No results to display');
                return;
            }

            // Categorize results by score ranges
            const categories = {
                'Excellent (90-100)': 0,
                'Good (80-89)': 0,
                'Average (70-79)': 0,
                'Below Average (60-69)': 0,
                'Poor (0-59)': 0
            };

            results.forEach(result => {
                console.log('Processing result:', result);
                if (result.score >= 90) categories['Excellent (90-100)']++;
                else if (result.score >= 80) categories['Good (80-89)']++;
                else if (result.score >= 70) categories['Average (70-79)']++;
                else if (result.score >= 60) categories['Below Average (60-69)']++;
                else categories['Poor (0-59)']++;
            });

            console.log('Categorized results:', categories);

            // Filter out categories with 0 results
            const filteredCategories = Object.entries(categories).filter(([key, value]) => value > 0);
            
            if (filteredCategories.length === 0) {
                console.log('No categories with results');
                return;
            }

            const labels = filteredCategories.map(([key]) => key);
            const data = filteredCategories.map(([key, value]) => value);

            console.log('Chart labels:', labels);
            console.log('Chart data:', data);

            // Define colors for different performance levels
            const colors = {
                'Excellent (90-100)': '#51cf66',
                'Good (80-89)': '#74c0fc',
                'Average (70-79)': '#ffd43b',
                'Below Average (60-69)': '#ffa94d',
                'Poor (0-59)': '#ff6b6b'
            };

            const backgroundColors = labels.map(label => colors[label] || '#667eea');

            try {
                new Chart(ctx, {
                type: 'pie',
                data: {
                    labels: labels,
                    datasets: [{
                        data: data,
                        backgroundColor: backgroundColors,
                        borderColor: '#fff',
                        borderWidth: 2,
                        hoverOffset: 4
                    }]
                },
                options: {
                    responsive: true,
                    maintainAspectRatio: true,
                    plugins: {
                        legend: {
                            position: 'bottom',
                            labels: {
                                padding: 20,
                                usePointStyle: true,
                                font: {
                                    size: 12,
                                    weight: '600'
                                }
                            }
                        },
                        tooltip: {
                            callbacks: {
                                label: function(context) {
                                    const label = context.label || '';
                                    const value = context.parsed;
                                    const total = context.dataset.data.reduce((a, b) => a + b, 0);
                                    const percentage = ((value / total) * 100).toFixed(1);
                                    return `${label}: ${value} test${value != 1 ? 's' : ''} (${percentage}%)`;
                                }
                            }
                        }
                    },
                    animation: {
                        animateRotate: true,
                        animateScale: true,
                        duration: 2000
                    }
                }
            });
                console.log('Chart created successfully');
            } catch (error) {
                console.error('Error creating chart:', error);
            }
        }
    </script>
</body>
</html>