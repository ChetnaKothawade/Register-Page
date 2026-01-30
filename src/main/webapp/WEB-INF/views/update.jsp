<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Page</title>

<style>
    body {
        background-color: #f4f6f8;
        font-family: Arial, sans-serif;
    }

    .container {
        width: 350px;
        margin: 60px auto;
        padding: 25px;
        background-color: white;
        border-radius: 6px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    }

    h1 {
        text-align: center;
        color: #2c3e50;
        margin-bottom: 20px;
    }

    label {
        font-weight: bold;
        display: block;
        margin-bottom: 5px;
    }

    input {
        width: 100%;
        padding: 8px;
        border: 1px solid #ccc;
        border-radius: 4px;
    }

    input:focus {
        border-color: #3498db;
        outline: none;
    }

    button {
        width: 100%;
        padding: 10px;
        background-color: #27ae60;
        color: white;
        border: none;
        border-radius: 4px;
        font-size: 16px;
        cursor: pointer;
        margin-top: 10px;
    }

    button:hover {
        background-color: #219150;
    }
</style>

</head>
<body>

<div class="container">
    <h1>Update Details</h1>
	
	<!-- for @postMapping -->
	  <!--  <form action="patch" method="post">-->
	
    <form action="patch" method="">

        <!-- Hidden ID -->
        <input type="hidden" name="id" value="${data.id}" />

        <label>First Name</label>
        <input type="text" name="firstName" value="${data.firstName}" required/>

        <label>Last Name</label>
        <input type="text" name="lastName" value="${data.lastName}" required/>

        <label>Password</label>
        <input type="password" name="password" value="${data.password}" required/>

        <label>Contact No</label>
        <input type="tel" name="phone" value="${data.phone}" required/>

        <button type="submit">UPDATE</button>

    </form>
</div>

</body>
</html>
