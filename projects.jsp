<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>My Projects | Wong Choon Kiat</title>
    <link rel="stylesheet" href="style.css">
    <style>
        .back-home { margin-top: 25px; text-align: center; }
    </style>
</head>
<body>
    <div class="container">
        <div class="card glass-effect">
            <div class="profile-section">
                <div class="avatar" style="width:80px; height:80px;">
                    <div class="avatar-inner">🚀</div>
                </div>
                <h1 class="name" style="font-size:26px;">My Creative Projects</h1>
                <p class="title">Based on my GitHub repositories</p>
            </div>

            <div class="projects-grid">
                <!-- Project 1 -->
                <div class="project-item">
                    <div class="project-title">🥤 Vending Machine System</div>
                    <div class="project-desc">C++ based vending machine simulation with inventory tracking and coin payment logic.</div>
                    <span class="project-lang">C++</span>
                </div>

                <!-- Project 2 -->
                <div class="project-item">
                    <div class="project-title">👁️ AI Eyes Disease Detector</div>
                    <div class="project-desc">Python AI project that detects eye diseases using machine learning and image processing.</div>
                    <span class="project-lang">Python</span>
                </div>

                <!-- Project 3 -->
                <div class="project-item">
                    <div class="project-title">📦 Inventory Management System</div>
                    <div class="project-desc">Complete C++ system to manage products, stock levels, and generate reports.</div>
                    <span class="project-lang">C++</span>
                </div>

                <!-- Bonus Creative Project -->
                <div class="project-item">
                    <div class="project-title">🎨 Tomcat Creative Web App</div>
                    <div class="project-desc">This JSP-based personal portfolio with glassmorphism design and guestbook system.</div>
                    <span class="project-lang">HTML/CSS/JSP</span>
                </div>
            </div>

            <div class="links">
                <a href="index.html" class="btn btn-primary">🏠 Back to Home</a>
                <a href="guestbook.jsp" class="btn btn-secondary">📝 Sign Guestbook</a>
            </div>
            <div class="back-home">
                <a href="creative.jsp" class="btn btn-outline">✨ View Creative JSP</a>
            </div>
        </div>
    </div>
</body>
</html>