<%@ page import="java.net.*" %>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
int empno = Integer.parseInt(request.getParameter("empno"));
String name = request.getParameter("name");
double salary = Double.parseDouble(request.getParameter("salary"));
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Employee</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Segoe UI;
}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#141e30,#243b55);
}

/* Glass Card */
.card{
    width:420px;
    padding:30px;
    border-radius:18px;
    background:rgba(255,255,255,0.08);
    backdrop-filter:blur(15px);
    box-shadow:0 20px 60px rgba(0,0,0,0.5);
    color:white;
    animation:fadeIn 0.5s ease-in-out;
}

/* Title */
.card h2{
    text-align:center;
    margin-bottom:20px;
    letter-spacing:1px;
}

/* Input fields */
input{
    width:100%;
    padding:12px;
    margin-top:12px;
    border:none;
    border-radius:10px;
    outline:none;
    font-size:14px;
}

/* Readonly ID style */
.id-box{
    background:rgba(255,255,255,0.2);
    color:#fff;
    font-weight:bold;
}

/* Update button */
button{
    width:100%;
    padding:12px;
    margin-top:18px;
    border:none;
    border-radius:10px;
    cursor:pointer;
    font-weight:bold;
    color:white;
    background:linear-gradient(45deg,#00c6ff,#0072ff);
    transition:0.3s ease;
}

/* Hover effect */
button:hover{
    transform:scale(1.05);
    box-shadow:0 10px 25px rgba(0,198,255,0.4);
}

/* Back link */
.back{
    display:block;
    text-align:center;
    margin-top:15px;
    color:#aaa;
    text-decoration:none;
}

.back:hover{
    color:white;
}

/* animation */
@keyframes fadeIn{
    from{opacity:0; transform:translateY(20px);}
    to{opacity:1; transform:translateY(0);}
}

</style>

</head>

<body>

<div class="card">

<h2>✏️ Edit Employee</h2>

<form action="EmployeeServlet" method="post">

<input type="hidden" name="action" value="update">

<label>Employee ID</label>
<input class="id-box" type="text" name="empno" value="<%=empno%>" readonly>

<label>Name</label>
<input type="text" name="name" value="<%=name%>" required>

<label>Salary</label>
<input type="number" step="0.01" name="salary" value="<%=salary%>" required>

<button>Update Employee</button>

</form>

<a class="back" href="EmployeeServlet">← Back to Dashboard</a>

</div>

</body>
</html>