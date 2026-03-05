<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" isELIgnored="false" %>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %> 
<%@ taglib prefix="sql" uri="http://java.sun.com/jsp/jstl/sql" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employees table</title>
</head>
<body>

<sql:setDataSource var="myDB" driver="com.mysql.cj.jdbc.Driver"
     url="jdbc:mysql://localhost:3306/projectschema"
     user="root" password="mahi"/>

<sql:update dataSource="${myDB}" var="count">
    INSERT INTO employees(firstname, lastname, age, mobile, joindate)
    VALUES (?, ?, ?, ?, ?)

    <sql:param value="${param.firstname}" />
    <sql:param value="${param.lastname}" />
    <sql:param value="${param.age}" />
    <sql:param value="${param.mobile}" />
    <sql:param value="${param.joindate}" />
</sql:update>

<h2>${count} record(s) inserted successfully</h2>

</body>
</html>