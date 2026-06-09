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
<title>Delete Employee</title>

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

/* Card */
.card{
    width:420px;
    padding:30px;
    border-radius:18px;
    background:rgba(255,255,255,0.08);
    backdrop-filter:blur(15px);
    box-shadow:0 20px 60px rgba(0,0,0,0.5);
    color:white;
    text-align:center;
    animation:fadeIn 0.4s ease-in-out;
}

/* Warning icon */
.icon{
    font-size:50px;
    margin-bottom:10px;
}

/* Buttons */
.btn{
    display:inline-block;
    width:45%;
    padding:12px;
    margin-top:20px;
    border:none;
    border-radius:10px;
    font-weight:bold;
    cursor:pointer;
    text-decoration:none;
    color:white;
}

/* Yes delete */
.yes{
    background:linear-gradient(45deg,#ff416c,#ff4b2b);
}

/* No cancel */
.no{
    background:linear-gradient(45deg,#00c6ff,#0072ff);
}

/* hover */
.btn:hover{
    transform:scale(1.05);
}

/* fade */
@keyframes fadeIn{
    from{opacity:0; transform:translateY(20px);}
    to{opacity:1; transform:translateY(0);}
}

</style>

</head>

<body>

<div class="card">

<div class="icon">⚠️</div>

<h2>Delete Employee?</h2>

<p style="margin-top:10px; color:#ddd;">
    Are you sure you want to delete this employee?
</p>

<br>

<p><b>ID:</b> <%=empno%></p>
<p><b>Name:</b> <%=name%></p>
<p><b>Salary:</b> ₹<%=salary%></p>

<!-- YES DELETE -->
<form action="EmployeeServlet" method="post" style="display:inline;">
    <input type="hidden" name="action" value="delete">
    <input type="hidden" name="empno" value="<%=empno%>">

    <button class="btn yes">Yes, Delete</button>
</form>

<!-- CANCEL -->
<a href="EmployeeServlet" class="btn no">Cancel</a>

</div>

</body>
</html>