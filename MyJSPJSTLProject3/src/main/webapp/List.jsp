<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employees table</title>

<style>

body {
    background-color: #f2f6fc;   /* Page background */
    font-family: Arial, sans-serif;
}

table {
    width: 80%;
    margin: 40px auto;
    border-collapse: collapse;
    background-color: #ffffff;   /* Table background */
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);
}

th {
    background-color: #2c3e50;   /* Header background */
    color: white;                /* Header text color */
    padding: 15px;
    text-align: center;
}

td {
    padding: 12px;
    text-align: center;
}

tr:nth-child(even) {
    background-color: #eaf2f8;   /* Alternate row color */
}

tr:hover {
    background-color: #d6eaf8;   /* Hover effect */
    cursor: pointer;
}

h2 {
    text-align: center;
    color: #2c3e50;
}

</style>

</head>
<body>

<h2>Employee Details</h2>

<sql:setDataSource var="myDB" driver="com.mysql.cj.jdbc.Driver"
         url="jdbc:mysql://localhost:3306/projectschema"
         user="root"  password="mahi"/>
         
<sql:query dataSource="${myDB}" var="result">
    select * from employees;
</sql:query>
 
<table>     
<tr>
    <th>ID</th>
    <th>First Name</th>
    <th>Last Name</th>
    <th>Age</th>
    <th>Mobile</th>
    <th>Join Date</th>
</tr>  

<c:forEach var="row" items="${result.rows}">
<tr>
    <td>${row.id}</td>
    <td>${row.firstname}</td>
    <td>${row.lastname}</td>
    <td>${row.age}</td>
    <td>${row.mobile}</td>
    <td>${row.joindate}</td>
</tr>	
</c:forEach>
 
</table>

</body>
</html>