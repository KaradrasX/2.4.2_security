<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Users</title>
</head>
<body>
<h2>Users List</h2>
<table border="1">
    <tr>
        <th>ID</th>
        <th>Name</th>
        <th>Email</th>
        <th>Actions</th>
    </tr>
    <c:forEach items="${users}" var="u">
        <tr>
            <td>${u.id}</td>
            <td>${u.name}</td>
            <td>${u.email}</td>
            <td>
                <a href="${pageContext.request.contextPath}/users/edit/${u.id}">Edit</a> |
                <a href="${pageContext.request.contextPath}/users/delete/${u.id}">Delete</a>
            </td>
        </tr>
    </c:forEach>
</table>

<h3>Add / Update User</h3>
<form action="${pageContext.request.contextPath}/users/save" method="post">
    <input type="hidden" name="id" value="${user.id}"/>
    Name: <input type="text" name="name" value="${user.name}"/><br/>
    Email: <input type="text" name="email" value="${user.email}"/><br/>
    <input type="submit" value="Save"/>
</form>
</body>
</html>
