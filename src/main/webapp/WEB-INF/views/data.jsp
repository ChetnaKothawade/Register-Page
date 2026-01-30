<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register Data</title>
</head>
<body bgcolor="lightyellow">
<center>
<marquee behavior="alternate" direction="left" scrollamount="6">
    <h2 style="color: green;">Welcome to Registration Page</h2>
</marquee>
	<div style="border:2px solid black; width:300px; padding:20px; margin-top:100px;">
	<h1>Register Page</h1>
		<form action="save">
			First Name: <input type="text" name="firstName" required/><br><br>
			Last Name: <input type="text" name="lastName" required/><br><br>
			Password: <input type="Password" name="password" required/><br><br>
			Contact No.: <input type="tel" name="phone" required/><br><br>
			<button type="submit">SUBMIT</button>
		</form>
	</div>
</center>
</body>
</html>