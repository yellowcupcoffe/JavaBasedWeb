<%@ page import="java.util.*" %>
<%@ page import="com.cdac.Employee" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Employee Dashboard</title>

<style>

body{
    font-family:Segoe UI;
    background:linear-gradient(135deg,#141e30,#243b55);
    color:white;
    padding:30px;
}

table{
    width:100%;
    border-collapse:collapse;
    background:rgba(255,255,255,0.1);
    backdrop-filter:blur(10px);
}

th{
    background:#00c6ff;
    padding:15px;
}

td{
    padding:15px;
    text-align:center;
}

button{
    padding:6px 12px;
    border:none;
    border-radius:6px;
    cursor:pointer;
}

.add-btn{
    display:inline-block;
    padding:12px 22px;
    background:linear-gradient(135deg,#00c6ff,#0072ff);
    color:white;
    text-decoration:none;
    border-radius:12px;
    font-weight:600;
    letter-spacing:0.5px;
    box-shadow:0 8px 20px rgba(0,198,255,0.3);
    transition:0.3s ease;
    position:relative;
    overflow:hidden;
}

.add-btn:hover{
    transform:translateY(-2px);
    box-shadow:0 12px 25px rgba(0,198,255,0.5);
}

/* glowing animation */
.add-btn::after{
    content:"";
    position:absolute;
    top:0;
    left:-100%;
    width:100%;
    height:100%;
    background:rgba(255,255,255,0.3);
    transform:skewX(-25deg);
    transition:0.5s;
}

.add-btn:hover::after{
    left:120%;
}

.delete{ background:red; color:white; }

.edit{ background:orange; color:white; }

a{
    color:white;
}

</style>

</head>

<body>

<h1>Employee Dashboard</h1>

<div style="margin:20px 0; text-align:right;">

    <a href="register.html" class="add-btn">
        + Add Employee
    </a>

</div>

<table>

<tr>
<th>ID</th>
<th>Name</th>
<th>Salary</th>
<th>Actions</th>
</tr>

<%
List<Employee> list =
(List<Employee>) request.getAttribute("elist");

if(list != null){

for(Employee e : list){
%>

<tr>

<td><%=e.getEmpno()%></td>
<td><%=e.getName()%></td>
<td><%=e.getSalary()%></td>

<td>

<!-- EDIT -->
<form action="edit.jsp" method="get" style="display:inline;">
<input type="hidden" name="empno" value="<%=e.getEmpno()%>">
<input type="hidden" name="name" value="<%=e.getName()%>">
<input type="hidden" name="salary" value="<%=e.getSalary()%>">
<button class="edit">Edit</button>
</form>

<!-- DELETE -->
<form action="delete.jsp" method="get" style="display:inline;">
    <input type="hidden" name="empno" value="<%=e.getEmpno()%>">
    <input type="hidden" name="name" value="<%=e.getName()%>">
    <input type="hidden" name="salary" value="<%=e.getSalary()%>">

    <button class="btn delete">Delete</button>
</form>

</td>

</tr>

<%
}
}
%>

</table>

</body>
</html>