<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.RegistrationModel" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Success</title>

<style>
  body {
    font-family: Arial, sans-serif;
    background: #fff;
    margin: 40px;
  }
  h2 {
    color: green;
  }
</style>
</head>

<body>

<%
    RegistrationModel r = (RegistrationModel) request.getAttribute("reg");
%>

<h2>Submitted Successfully ✅</h2>

<% if (r == null) { %>
    <p style="color:red;">No data received.</p>
<% } else { %>
    <p><b>User Id:</b> <%= r.getUserId() %></p>
    <p><b>Country:</b> <%= r.getCountry() %></p>
    <p><b>Email:</b> <%= r.getEmail() %></p>
<% } %>

<br>
<a href="index.jsp">Back to Form</a>

</body>
</html>
