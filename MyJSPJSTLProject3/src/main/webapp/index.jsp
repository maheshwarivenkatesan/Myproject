<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>

<!DOCTYPE html>
<html>
<head>
<title>Employees Table</title>

<style>

body {
    background: linear-gradient(135deg, #e3f2fd, #fce4ec);
    font-family: Arial, sans-serif;
    margin: 0;
    padding: 0;
}

/* Common Box Styling */
.box, fieldset {
    background-color: #ffffff;
    width: 450px;
    margin: 40px auto;
    padding: 25px;
    border-radius: 12px;
    border: 1px solid #c5cae9;
    box-shadow: 0 4px 15px rgba(0,0,0,0.1);
}

h2 {
    text-align: center;
    color: #3f51b5;
    margin-bottom: 20px;
}

label {
    display: inline-block;
    width: 120px;
    margin-top: 12px;
    color: #555;
}

input[type="text"],
input[type="number"],
input[type="datetime-local"],
select {
    width: 230px;
    padding: 7px;
    margin-top: 10px;
    border-radius: 6px;
    border: 1px solid #b0bec5;
    background-color: #f9fbfd;
    outline: none;
}

input:focus,
select:focus {
    border-color: #3f51b5;
    box-shadow: 0 0 6px rgba(63,81,181,0.4);
}

input[type="submit"] {
    margin-top: 20px;
    padding: 10px 18px;
    border: none;
    border-radius: 6px;
    background: linear-gradient(90deg, #42a5f5, #7e57c2);
    color: white;
    font-weight: bold;
    cursor: pointer;
}

input[type="submit"]:hover {
    opacity: 0.9;
}

/* Delete button special style */
.delete-btn {
    background: linear-gradient(90deg, #ef5350, #c62828);
}

.view-btn {
    display: block;
    margin: 20px auto;
    width: 180px;
}

.checkbox-group {
    margin-top: 10px;
}

</style>
</head>

<body>

<!-- DATABASE CONNECTION -->
<sql:setDataSource var="myDB"
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/projectschema"
    user="root"
    password="mahi" />

<!-- FETCH IDS -->
<sql:query dataSource="${myDB}" var="ids">
    SELECT id FROM employees
</sql:query>

<!-- ================= INSERT SECTION ================= -->
<form action="employeeinsert.jsp" method="POST">
<fieldset>
<h2>Insert Record</h2>

<label>First Name:</label>
<input type="text" name="firstname" required/><br>

<label>Last Name:</label>
<input type="text" name="lastname" required/><br>

<label>Age:</label>
<input type="number" name="age" required/><br>

<label>Mobile:</label>
<input type="text" name="mobile" required/><br>

<label>Join Date:</label>
<input type="datetime-local" name="joindate" required/><br>

<input type="submit" value="Submit">
</fieldset>
</form>

<!-- ================= UPDATE SECTION ================= -->
<div class="box">
<h2>Update Record</h2>

<form action="Update.jsp" method="post">

<label>ID:</label>
<select name="myId" required>
    <c:forEach var="row" items="${ids.rows}">
        <option value="${row.id}">${row.id}</option>
    </c:forEach>
</select>
<br><br>

<div class="checkbox-group">
<input type="checkbox" name="myField" value="firstname"> First Name
<input type="text" name="firstnameInput"><br>

<input type="checkbox" name="myField" value="lastname"> Last Name
<input type="text" name="lastnameInput"><br>

<input type="checkbox" name="myField" value="mobile"> Mobile
<input type="text" name="mobileInput"><br>

<input type="checkbox" name="myField" value="age"> Age
<input type="number" name="ageInput"><br>

<input type="checkbox" name="myField" value="joindate"> Join Date
<input type="datetime-local" name="joindateInput"><br>
</div>

<input type="submit" value="Update">

</form>
</div>

<!-- ================= DELETE SECTION ================= -->
<div class="box">
<h2>Delete Record</h2>

<form action="Delete.jsp" method="POST">

<label>ID:</label>
<select name="myDeleteId" required>
    <c:forEach var="row" items="${ids.rows}">
        <option value="${row.id}">${row.id}</option>
    </c:forEach>
</select>
<br><br>

<input type="submit" value="Delete" class="delete-btn">

</form>
</div>
<!-- ===================VIEW LIST BUTTON=============== -->
<form action="List.jsp" method="POST">
    <input type="submit" value="View List" class="view-btn">
</form>


</body>
</html>