<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<html>
<head>
    <title>Employee List</title>
    <style>
        table{
            border: 1px;
            width: 500px;
            height: 200px;
        }
        td{
            text-align: center;
        }
    </style>
</head>
<body>

<h2>Danh sách nhân viên</h2>

<table border="1" width="500px"  >
    <tr>
        <th>ID</th>
        <th>Tên</th>
        <th>Phòng ban</th>
        <th>Lương</th>
    </tr>

    <c:forEach var="e" items="${employees}">
        <tr>
            <td>${e.id}</td>
            <td>${e.fullName}</td>
            <td>${e.department}</td>
            <td>${e.salary}</td>
        </tr>
    </c:forEach>
</table>

</body>
</html>