<%@page import="com.jsp.SpringWebMvc2.entity.Data"%>
<%@page import="java.util.List"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Display Data</title>

<style>
    body {
        background-color: #f4f6f8;
        font-family: Arial, sans-serif;
    }

    table {
        border-collapse: collapse;
        width: 80%;
        margin: 40px auto;
        background-color: white;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }

    th, td {
        border: 1px solid #ddd;
        padding: 10px;
        text-align: center;
    }

    th {
        background-color: #2c3e50;
        color: white;
        font-size: 15px;
    }

    tr:nth-child(even) {
        background-color: #f2f2f2;
    }

    tr:hover {
        background-color: #e6f2ff;
    }

    a {
        text-decoration: none;
        padding: 6px 12px;
        border-radius: 4px;
        font-size: 14px;
        color: white;
    }

    a[href*="update"] {
        background-color: #27ae60;
    }

    a[href*="delete"] {
        background-color: #e74c3c;
    }

    a:hover {
        opacity: 0.85;
    }
</style>

</head>
<body>

<table>
    <tr>
        <th>Id</th>
        <th>First Name</th>
        <th>Last Name</th>
        <th>Password</th>
        <th>Contact No</th>
        <th>Update</th>
        <th>Delete</th>
    </tr>

<%
    List<Data> datas = (List<Data>) request.getAttribute("data");
    for (Data d : datas) {
%>
    <tr>
        <td><%= d.getId() %></td>
        <td><%= d.getFirstName() %></td>
        <td><%= d.getLastName() %></td>
        <td><%= d.getPassword() %></td>
        <td><%= d.getPhone() %></td>
        <td><a href="update?id=<%= d.getId() %>">Update</a></td>
        <td><a href="delete?id=<%= d.getId() %>">Delete</a></td>
    </tr>
<%
    }
%>

</table>

	<div>
		<a href="form" style="color:black; text-align:center">Add New Data</a>
	</div>

</body>
</html>
