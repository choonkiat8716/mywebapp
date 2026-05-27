<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, java.text.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Creative Dashboard | Wong Choon Kiat</title>
    <link rel="stylesheet" href="style.css">
    <style>
        .quote-box {
            background: rgba(255,255,255,0.1);
            border-radius: 20px;
            padding: 25px;
            margin: 25px 0;
            text-align: center;
            border-left: 4px solid #00b4db;
            border-right: 4px solid #00b4db;
        }
        .quote-text {
            font-size: 18px;
            font-style: italic;
            color: white;
            margin-bottom: 10px;
        }
        .quote-author {
            font-size: 12px;
            color: #00b4db;
            letter-spacing: 1px;
        }
        .progress-bar-container {
            background: rgba(255,255,255,0.15);
            border-radius: 30px;
            height: 12px;
            width: 100%;
            margin: 15px 0;
            overflow: hidden;
        }
        .progress-bar {
            background: linear-gradient(90deg, #00b4db, #0083b0);
            height: 100%;
            border-radius: 30px;
            width: 0%;
            transition: width 1s ease;
        }
        .info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
            margin: 25px 0;
        }
        .info-card {
            background: rgba(255,255,255,0.08);
            border-radius: 16px;
            padding: 15px;
            text-align: center;
        }
        .info-label {
            font-size: 11px;
            color: rgba(255,255,255,0.6);
            text-transform: uppercase;
            letter-spacing: 1px;
        }
        .info-value {
            font-size: 22px;
            font-weight: bold;
            color: #00b4db;
            margin-top: 5px;
        }
        .greeting-emoji {
            font-size: 48px;
            margin-bottom: 10px;
        }
        .weekday-special {
            margin-top: 20px;
            font-size: 13px;
            color: rgba(255,255,255,0.7);
        }
    </style>
</head>
<body>
    <div class="container">
        <div class="card glass-effect">
            <%
                // SET TIMEZONE TO MALAYSIA (UTC+8)
                TimeZone malaysiaTimeZone = TimeZone.getTimeZone("Asia/Kuala_Lumpur");
                Calendar cal = Calendar.getInstance(malaysiaTimeZone);
                Date now = cal.getTime();
                
                // Format date and time for Malaysia
                SimpleDateFormat timeFormat = new SimpleDateFormat("hh:mm:ss a");
                SimpleDateFormat dateFormat = new SimpleDateFormat("EEEE, MMMM dd, yyyy");
                SimpleDateFormat weekFormat = new SimpleDateFormat("EEEE");
                
                timeFormat.setTimeZone(malaysiaTimeZone);
                dateFormat.setTimeZone(malaysiaTimeZone);
                weekFormat.setTimeZone(malaysiaTimeZone);
                
                String currentTime = timeFormat.format(now);
                String currentDate = dateFormat.format(now);
                String currentWeekday = weekFormat.format(now);
                
                // Determine greeting based on Malaysia hour
                int hour = cal.get(Calendar.HOUR_OF_DAY);
                String greeting = "";
                String emoji = "";
                String advice = "";
                
                if (hour < 12) {
                    greeting = "Good Morning";
                    emoji = "🌅";
                    advice = "Start your day with great energy! 💪";
                } else if (hour < 15) {
                    greeting = "Good Afternoon";
                    emoji = "☀️";
                    advice = "Keep pushing forward! 🚀";
                } else if (hour < 19) {
                    greeting = "Good Evening";
                    emoji = "🌤️";
                    advice = "Great time to code and create! 💻";
                } else {
                    greeting = "Good Night";
                    emoji = "🌙";
                    advice = "Rest well, dream big! ✨";
                }
                
                // Quotes array (rotates based on day of month)
                String[][] quotes = {
                    {"\"The only way to do great work is to love what you do.\"", "- Steve Jobs"},
                    {"\"Code is like humor. When you have to explain it, it's bad.\"", "- Cory House"},
                    {"\"First, solve the problem. Then, write the code.\"", "- John Johnson"},
                    {"\"Simplicity is the soul of efficiency.\"", "- Austin Freeman"},
                    {"\"Make it work, make it right, make it fast.\"", "- Kent Beck"},
                    {"\"The best error message is the one that never shows up.\"", "- Unknown"},
                    {"\"Programming isn't about what you know; it's about what you can figure out.\"", "- Chris Pine"}
                };
                int dayOfMonth = cal.get(Calendar.DAY_OF_MONTH);
                int quoteIndex = dayOfMonth % quotes.length;
                String quoteText = quotes[quoteIndex][0];
                String quoteAuthor = quotes[quoteIndex][1];
                
                // Calculate semester progress (assuming semester runs Jan-June or July-Dec)
                int currentMonth = cal.get(Calendar.MONTH); // 0-11
                int currentDay = cal.get(Calendar.DAY_OF_YEAR);
                int semesterStart, semesterEnd;
                if (currentMonth < 6) { // Jan-June semester
                    semesterStart = 1; // Jan 1
                    semesterEnd = 180; // June 30 approx
                } else { // July-Dec semester
                    semesterStart = 182; // July 1 approx
                    semesterEnd = 365; // Dec 31
                }
                int daysPassed = currentDay - semesterStart;
                int totalDays = semesterEnd - semesterStart;
                int progressPercent = (daysPassed < 0) ? 0 : (daysPassed > totalDays) ? 100 : (daysPassed * 100 / totalDays);
                String semesterMessage = (progressPercent < 30) ? "Just getting started! 🎯" :
                                        (progressPercent < 70) ? "Halfway there! Keep going! 🔥" :
                                        "Almost done! Final push! 🏁";
                
                // Weekday special message
                String weekdayMessage = "";
                if (currentWeekday.equalsIgnoreCase("Monday")) {
                    weekdayMessage = "💪 New week, new opportunities!";
                } else if (currentWeekday.equalsIgnoreCase("Friday")) {
                    weekdayMessage = "🎉 Weekend is coming! Finish strong!";
                } else if (currentWeekday.equalsIgnoreCase("Sunday")) {
                    weekdayMessage = "😌 Relax and recharge for the week ahead!";
                } else {
                    weekdayMessage = "📚 Keep learning and growing every day!";
                }
            %>
            
            <div class="profile-section">
                <div class="greeting-emoji"><%= emoji %></div>
                <h1 class="name"><%= greeting %>, Wong Choon Kiat!</h1>
                <p class="title"><%= currentDate %> • <%= currentTime %> (MYT)</p>
            </div>
            
            <!-- Info Grid -->
            <div class="info-grid">
                <div class="info-card">
                    <div class="info-label">📅 Today is</div>
                    <div class="info-value"><%= currentWeekday %></div>
                </div>
                <div class="info-card">
                    <div class="info-label">⏰ Current Time</div>
                    <div class="info-value"><%= currentTime %></div>
                </div>
                <div class="info-card">
                    <div class="info-label">📚 Semester Progress</div>
                    <div class="info-value"><%= progressPercent %>%</div>
                </div>
                <div class="info-card">
                    <div class="info-label">🎯 Study Status</div>
                    <div class="info-value" style="font-size: 14px;"><%= semesterMessage %></div>
                </div>
            </div>
            
            <!-- Progress Bar -->
            <div class="progress-bar-container">
                <div class="progress-bar" style="width: <%= progressPercent %>%;"></div>
            </div>
            <p style="text-align: center; font-size: 11px; color: rgba(255,255,255,0.6); margin-top: -10px; margin-bottom: 10px;">
                <%= progressPercent %>% of semester completed
            </p>
            
            <!-- Quote of the Day -->
            <div class="quote-box">
                <div class="quote-text">“<%= quoteText %>”</div>
                <div class="quote-author"><%= quoteAuthor %></div>
            </div>
            
            <!-- Advice & Weekday Message -->
            <div style="background: rgba(0,180,219,0.15); border-radius: 15px; padding: 12px; text-align: center; margin: 10px 0;">
                <span style="color: #00b4db;">💡 Tip of the moment:</span> <%= advice %>
            </div>
            <div class="weekday-special">
                🌟 <%= weekdayMessage %>
            </div>
            
            <!-- Navigation Buttons -->
            <div class="links" style="margin-top: 30px;">
                <a href="index.html" class="btn btn-primary">🏠 Back to Home</a>
                <a href="projects.jsp" class="btn btn-secondary">🚀 My Projects</a>
                <a href="guestbook.jsp" class="btn btn-outline">📝 Guestbook</a>
            </div>
        </div>
    </div>
</body>
</html>
