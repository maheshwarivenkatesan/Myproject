<%@ page language="java"
    contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"
    import="java.text.SimpleDateFormat" %>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/sql" prefix="sql" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Result</title>

<style>
#output {
    height: 200px;
    width: 80%;
    border: 2px solid green;
    text-align: center;
    background-color: #8ef788;
    margin: 50px auto;
    padding-top: 40px;
}
</style>
</head>

<body>

<%
String idParam = request.getParameter("myId");
String[] myFieldArray = request.getParameterValues("myField");

if (idParam == null || myFieldArray == null || myFieldArray.length == 0) {
%>
    <div id="output" style="background:#ffb3b3;">
        <h2>No fields selected for update</h2>
        <button onclick="history.back()">Go Back</button>
    </div>
<%
    return;
}

int myKey = Integer.parseInt(idParam);

/* CORRECT TABLE */
StringBuilder myUpdateQuery = new StringBuilder("UPDATE employees SET ");

for (int i = 0; i < myFieldArray.length; i++) {
    myUpdateQuery.append(myFieldArray[i]).append("=?");
    if (i < myFieldArray.length - 1) {
        myUpdateQuery.append(",");
    }
}
myUpdateQuery.append(" WHERE id=?");
%>

<c:set var="myQuery" value="<%= myUpdateQuery.toString() %>" />
<c:set var="myKey" value="<%= myKey %>" />

<sql:setDataSource var="myDB"
    driver="com.mysql.cj.jdbc.Driver"
    url="jdbc:mysql://localhost:3306/projectschema"
    user="root"
    password="mahi" />

<sql:update dataSource="${myDB}" var="updateCount">
    ${myQuery}

<%
for (String field : myFieldArray) {

    String paramName = field + "Input";
    String paramValue = request.getParameter(paramName);

    if (paramValue == null || paramValue.trim().equals("")) {
        paramValue = "";
    }

    if ("age".equals(field)) {
%>
        <sql:param value="<%= Integer.parseInt(paramValue) %>" />
<%
    } 
    else if ("joindate".equals(field)) {   // ✅ FIXED NAME
        SimpleDateFormat sdf =
            new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
        java.util.Date joinDate = sdf.parse(paramValue);
%>
        <sql:param value="<%= new java.sql.Timestamp(joinDate.getTime()) %>" />
<%
    } 
    else {
%>
        <sql:param value="<%= paramValue %>" />
<%
    }
}
%>

    <sql:param value="${myKey}" />

</sql:update>

<div id="output">
<c:choose>
    <c:when test="${updateCount > 0}">
        <h1>Record Updated Successfully</h1>
    </c:when>
    <c:otherwise>
        <h1>No Record Found with Given ID</h1>
    </c:otherwise>
</c:choose>
<br>
<button onclick="history.back()">Go Back</button>
</div>

</body>
</html>