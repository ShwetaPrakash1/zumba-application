<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.List" %>
<%@ page import="com.example.entity.Batch" %>
<%@ page import="com.example.service.BatchService" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title> Batch details </title>
</head>
<body>

<h2>Batch Information </h2>
<form action="addBatch.jsp" >
<input type="submit" value="Add Batch" >
</form>

<% 
BatchService service = new BatchService();
List<Batch> batches = service.retrieveBatch();
%>

<h1> List of Batches </h1>

<table border="1">
<tr>
<th> Mid  </th>
<th> Name </th>
<th> Slot </th>
<th> Time </th>
<th> Edit  </th>
<th> Delete </th>
</tr>

<%
if (batches != null && !batches.isEmpty()) {
    for (Batch batch : batches) {
%>

<tr>
<td><%= batch.getMid() %></td>
<td><%= batch.getName() %></td>
<td><%= batch.getSlot() %></td>
<td><%= batch.getTime() %></td>

<td>
        <a href="editBatch.jsp?mid=<%= batch.getMid() %>">Edit</a>

</td>

<td>
<a href="deleteBatch.jsp?mid=<%=batch.getMid()%>"
           onclick="return confirm('Are you sure?');">
           Delete
        </a>
</td>


</tr>

<%
    }
} else {
%>

<tr>
    <td colspan="6">No batches found</td>
</tr>

<%
}  // if
%>
</table>

<br>
 <a href = "index.jsp">  home </a>
 

</body>
</html>

