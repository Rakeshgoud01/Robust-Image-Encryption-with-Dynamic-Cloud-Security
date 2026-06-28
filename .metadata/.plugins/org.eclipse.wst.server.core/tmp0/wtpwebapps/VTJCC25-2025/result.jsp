<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.io.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
<%
String enc = (String) request.getAttribute("encryptedFile");
%>
<h2>Encryption Completed!</h2>
<p>Encrypted File: <b><%=enc%></b></p>
<img src="images/<%=enc%>" width="200"><br><br>
<a href="download?file=<%=enc%>">Download Encrypted Image</a>
</body>
</html>