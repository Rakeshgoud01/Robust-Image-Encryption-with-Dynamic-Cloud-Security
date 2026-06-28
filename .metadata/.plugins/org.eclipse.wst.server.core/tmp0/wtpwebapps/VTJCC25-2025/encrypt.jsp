<%@ page import="java.io.*" %>
<%
String filename = (String) request.getAttribute("filename");
%>
<h2>Encrypt Image</h2>
<p>Uploaded: <b><%=filename%></b></p>
<form action="encrypt" method="post">
    <input type="hidden" name="filename" value="<%=filename%>">
    <input type="submit" value="Encrypt">
</form>
