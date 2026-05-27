<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Guestbook</title><link rel="stylesheet" href="style.css"></head>
<body>
<div class="container"><div class="glass-effect" style="padding:40px"><div style="text-align:center;margin-bottom:30px"><div class="avatar" style="width:80px;height:80px;margin:0 auto 20px"><div class="avatar-inner">📝</div></div><h1 class="name" style="font-size:24px">Sign Guestbook</h1><p class="title">Leave your message!</p></div>
<form action="saveguest.jsp" method="post" style="background:transparent;padding:0;color:white">
<div class="form-group"><label style="color:white">✨ Name</label><input type="text" name="name" required placeholder="Your name" style="background:rgba(255,255,255,0.9);width:100%;padding:10px;border-radius:10px"></div>
<div class="form-group"><label style="color:white">📧 Email</label><input type="email" name="email" placeholder="your@email.com" style="background:rgba(255,255,255,0.9);width:100%;padding:10px;border-radius:10px"></div>
<div class="form-group"><label style="color:white">💬 Message</label><textarea name="message" rows="4" required placeholder="Write something..." style="background:rgba(255,255,255,0.9);width:100%;padding:10px;border-radius:10px"></textarea></div>
<div class="form-group"><label style="color:white">⭐ Rating</label><select name="rating" style="width:100%;padding:10px;border-radius:10px"><option>⭐⭐⭐⭐⭐ Excellent</option><option>⭐⭐⭐⭐ Very Good</option><option>⭐⭐⭐ Good</option></select></div>
<button type="submit" class="btn btn-primary" style="width:100%">✉️ Submit</button>
</form>
<div style="margin-top:20px;text-align:center"><a href="index.html" class="btn btn-outline">← Back</a></div>
</div></div></body></html>