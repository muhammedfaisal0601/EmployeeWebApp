<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">

<head>
<meta charset="UTF-8">
<title>EMS</title>

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<!-- Font Awesome -->
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

<style>

body{
    margin:0;
    background:#f4f6f9;
    font-family:Arial, sans-serif;
}

/* NAVBAR */

.navbar{
    padding:14px 20px;
}

.navbar-brand{
    font-size:28px;
    font-weight:bold;
}

/* FOOTER */

footer{
    position:fixed;
    bottom:0;
    width:100%;
    text-align:center;
    padding:15px;
    background:#ffffff;
    border-top:1px solid #ddd;
    font-size:16px;
}

</style>

</head>

<body>

<!-- NAVBAR -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">

    <div class="container-fluid">

        <a class="navbar-brand" href="index.jsp">
            <i class="fa fa-users"></i> EMS
        </a>

        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarNav">

            <span class="navbar-toggler-icon"></span>

        </button>

        <div class="collapse navbar-collapse" id="navbarNav">

            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a class="nav-link" href="index.jsp">Home</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="empadd.jsp">Add</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="empupdate.jsp">Update</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="empdelete.jsp">Delete</a>
                </li>

                <li class="nav-item">
                    <a class="nav-link" href="DisplayEmployeeServlet">View</a>
                </li>

            </ul>

        </div>

    </div>

</nav>

<!-- FOOTER -->

<footer>
    &copy; 2026 Employee Salary Management —
    Muhammed Faisal | 4AL24CS128
</footer>

<!-- Bootstrap JS -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>