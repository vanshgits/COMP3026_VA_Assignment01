<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Registration Form</title>

<style>
body {
  font-family: Arial, sans-serif;
  background: #fff;
}
h1 {
  text-align: center;
  font-family: Georgia, serif;
}
.container {
  width: 520px;
  margin: 10px auto;
}
table {
  width: 100%;
  border-collapse: collapse;
}
td {
  padding: 6px;
}
.label {
  width: 120px;
  text-align: right;
  padding-right: 10px;
}
input[type="text"], input[type="password"], select {
  width: 270px;
  padding: 4px;
}
textarea {
  width: 270px;
  height: 120px;
}
.msg {
  color: red;
  font-size: 12px;
}
.center {
  text-align: center;
  padding-top: 10px;
}
button {
  padding: 6px 18px;
  cursor: pointer;
}
</style>

<script>
function clearErrors() {
  const ids = ["uid","pwd","name","country","zip","email","sex","lang"];
  ids.forEach(id => document.getElementById(id).innerText = "");
}

function isAlpha(str) {
  return /^[A-Za-z\s]+$/.test(str);
}

function isNumeric(str) {
  return /^[0-9]+$/.test(str);
}

function isEmail(str) {
  return /^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(str);
}

function validateForm() {
  clearErrors();
  let ok = true;

  const f = document.forms["regForm"];

  if (f.userid.value.length < 5 || f.userid.value.length > 12) {
    document.getElementById("uid").innerText =
      "Required and must be of length 5 to 12.";
    ok = false;
  }

  if (f.passid.value.length < 7 || f.passid.value.length > 12) {
    document.getElementById("pwd").innerText =
      "Required and must be of length 7 to 12.";
    ok = false;
  }

  if (f.username.value === "" || !isAlpha(f.username.value)) {
    document.getElementById("name").innerText =
      "Required and alphabates only.";
    ok = false;
  }

  if (f.country.value === "default") {
    document.getElementById("country").innerText =
      "Required. Must select a country.";
    ok = false;
  }

  if (f.zip.value === "" || !isNumeric(f.zip.value)) {
    document.getElementById("zip").innerText =
      "Required. Must be numeric only.";
    ok = false;
  }

  if (f.email.value === "" || !isEmail(f.email.value)) {
    document.getElementById("email").innerText =
      "Required. Must be a valid email.";
    ok = false;
  }

  if (!f.sex[0].checked && !f.sex[1].checked) {
    document.getElementById("sex").innerText = "Required.";
    ok = false;
  }

  if (!f.language[0].checked && !f.language[1].checked) {
    document.getElementById("lang").innerText = "Required.";
    ok = false;
  }

  return ok;
}
</script>
</head>

<body>
<div class="container">
<h1>Registration Form</h1>

<!-- DB error message -->
<%
String dbError = (String) request.getAttribute("dbError");
if (dbError != null) {
%>
<p style="color:red; text-align:center;"><%= dbError %></p>
<% } %>

<form name="regForm"
      method="post"
      action="<%=request.getContextPath()%>/RegisterServlet"
      onsubmit="return validateForm();">

<table>
<tr>
  <td class="label">User id:</td>
  <td>
    <input type="text" name="userid">
    <span class="msg" id="uid"></span>
  </td>
</tr>

<tr>
  <td class="label">Password:</td>
  <td>
    <input type="password" name="passid">
    <span class="msg" id="pwd"></span>
  </td>
</tr>

<tr>
  <td class="label">Name:</td>
  <td>
    <input type="text" name="username">
    <span class="msg" id="name"></span>
  </td>
</tr>

<tr>
  <td class="label">Address:</td>
  <td>
    <input type="text" name="address">
    <span class="msg">Optional.</span>
  </td>
</tr>

<tr>
  <td class="label">Country:</td>
  <td>
    <select name="country">
      <option value="default">(Please select a country)</option>
      <option value="Canada">Canada</option>
      <option value="India">India</option>
      <option value="USA">USA</option>
      <option value="UK">UK</option>
    </select>
    <span class="msg" id="country"></span>
  </td>
</tr>

<tr>
  <td class="label">ZIP Code:</td>
  <td>
    <input type="text" name="zip">
    <span class="msg" id="zip"></span>
  </td>
</tr>

<tr>
  <td class="label">Email:</td>
  <td>
    <input type="text" name="email">
    <span class="msg" id="email"></span>
  </td>
</tr>

<tr>
  <td class="label">Sex:</td>
  <td>
    <input type="radio" name="sex" value="Male"> Male
    <input type="radio" name="sex" value="Female"> Female
    <span class="msg" id="sex"></span>
  </td>
</tr>

<tr>
  <td class="label">Language:</td>
  <td>
    <input type="checkbox" name="language" value="English"> English
    <input type="checkbox" name="language" value="Non-English"> Non English
    <span class="msg" id="lang"></span>
  </td>
</tr>

<tr>
  <td class="label">About:</td>
  <td>
    <textarea name="about"></textarea>
    <span class="msg">Optional.</span>
  </td>
</tr>

<tr>
  <td colspan="2" class="center">
    <button type="submit">Submit</button>
  </td>
</tr>
</table>
</form>
</div>
</body>
</html>
