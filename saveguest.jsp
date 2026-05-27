<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Thank You</title><link rel="stylesheet" href="style.css"></head>
<body>
<div class="container"><div class="card glass-effect" style="text-align:center">
<% String name = request.getParameter("name"); String email = request.getParameter("email"); String message = request.getParameter("message"); String rating = request.getParameter("rating"); if(name==null||name.trim().equals("")) name="Guest"; if(message==null||message.trim().equals("")) message="No message"; %>
<div class="avatar"><div class="avatar-inner">🎉</div></div>
<h1 class="name">Thank You, <%= name %>!</h1>
<div class="stats"><div class="stat"><span class="stat-number">✓</span><span class="stat-label">Submitted</span></div><div class="stat"><span class="stat-number">✨</span><span class="stat-label">Creative</span></div><div class="stat"><span class="stat-number">❤️</span><span class="stat-label">Appreciated</span></div></div>
<div style="background:rgba(255,255,255,0.1);padding:20px;border-radius:15px;margin:20px 0"><p><strong>📧 Email:</strong> <%= email %></p><p><strong>💬 Message:</strong></p><p style="background:rgba(255,255,255,0.2);padding:15px;border-radius:10px">"<%= message %>"</p><p><strong>⭐ Rating:</strong> <%= rating %></p></div>
<div class="links"><a href="guestbook.jsp" class="btn btn-secondary">✏️ Sign Again</a><a href="index.html" class="btn btn-primary">🏠 Home</a></div>
</div></div></body></html>