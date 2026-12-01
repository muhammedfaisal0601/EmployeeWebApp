<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="com.model.Employee, java.util.List" %>

<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Report Result | EMS</title>

<!-- Bootstrap -->

<link
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
rel="stylesheet">

<!-- Font Awesome -->

<link
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"
rel="stylesheet">

<!-- Custom CSS -->

<link rel="stylesheet" href="css/style.css">

</head>

<body>

<!-- NAVBAR -->

<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">

    <div class="container-fluid">

        <a class="navbar-brand fw-bold"
           href="index.jsp">

            <i class="fa fa-users"></i> EMS

        </a>

        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#navbarNav">

            <span class="navbar-toggler-icon"></span>

        </button>

        <div class="collapse navbar-collapse"
             id="navbarNav">

            <ul class="navbar-nav ms-auto">

                <li class="nav-item">
                    <a class="nav-link"
                       href="empadd.jsp">

                        Add

                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="UpdateEmployee">

                        Update

                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="DeleteEmployee">

                        Delete

                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link"
                       href="DisplayEmployeeServlet">

                        Display

                    </a>
                </li>

                <li class="nav-item">
                    <a class="nav-link active"
                       href="report_form.jsp">

                        Reports

                    </a>
                </li>

            </ul>

        </div>

    </div>

</nav>

<!-- MAIN CONTENT -->

<div class="container mt-5">

    <div class="card shadow-lg border-0">

        <div class="card-body p-4">

            <h2 class="text-center text-primary mb-4">

                <i class="fa fa-chart-column"></i>
                Report Result

            </h2>

            <!-- ERROR MESSAGE -->

            <%
                String reportError =
                        (String) request.getAttribute("reportError");

                if (reportError != null) {
            %>

            <div class="alert alert-danger">

                <%= reportError %>

            </div>

            <%
                }
            %>

            <%
                @SuppressWarnings("unchecked")

                List<Employee> results =
                        (List<Employee>) request.getAttribute("results");

                String reportTitle =
                        (String) request.getAttribute("reportTitle");

                String reportType =
                        (String) request.getAttribute("reportType");

                if (results != null) {
            %>

            <!-- REPORT TITLE -->

            <div class="mb-3">

                <h4 class="text-success">

                    <%= reportTitle %>

                </h4>

                <p>

                    <strong>
                        <%= results.size() %>
                    </strong>

                    record<%= results.size() != 1 ? "s" : "" %> found

                </p>

            </div>

            <%
                if (results.isEmpty()) {
            %>

            <div class="alert alert-warning">

                No employees found.

            </div>

            <%
                } else {
            %>

            <!-- TABLE -->

            <div class="table-responsive">

                <table class="table table-bordered table-hover">

                    <thead class="table-dark">

                        <tr>

                            <th>#</th>
                            <th>Emp No</th>
                            <th>Name</th>
                            <th>Date of Joining</th>
                            <th>Gender</th>
                            <th>Salary</th>

                            <% if ("byYears".equals(reportType)) { %>

                                <th>Years</th>

                            <% } %>

                        </tr>

                    </thead>

                    <tbody>

                    <%
                        int i = 1;

                        java.time.LocalDate today =
                                java.time.LocalDate.now();

                        for (Employee e : results) {
                    %>

                        <tr>

                            <td>
                                <%= i++ %>
                            </td>

                            <td>
                                <%= e.getEmpno() %>
                            </td>

                            <td>
                                <%= e.getEmpName() %>
                            </td>

                            <td>
                                <%= e.getDoj() %>
                            </td>

                            <td>
                                <%= e.getGender() %>
                            </td>

                            <td>
                                ₹<%= String.format("%,.2f",
                                        e.getBsalary()) %>
                            </td>

                            <% if ("byYears".equals(reportType)) {

                                long years = 0;

                                try {

                                    java.time.LocalDate doj =
                                            java.time.LocalDate.parse(
                                                    e.getDoj().toString());

                                    years =
                                            java.time.temporal.ChronoUnit
                                            .YEARS
                                            .between(doj, today);

                                } catch (Exception ex) {

                                    years = 0;
                                }
                            %>

                            <td>

                                <%= years %>

                            </td>

                            <% } %>

                        </tr>

                    <%
                        }
                    %>

                    </tbody>

                </table>

            </div>

            <%
                }
            %>

            <!-- BUTTONS -->

            <div class="mt-4 text-center">

                <a href="report_form.jsp"
                   class="btn btn-primary">

                    <i class="fa fa-chart-column"></i>
                    New Report

                </a>

                <a href="index.jsp"
                   class="btn btn-secondary">

                    <i class="fa fa-arrow-left"></i>
                    Back Home

                </a>

            </div>

            <%
                }
            %>	

        </div>

    </div>

</div>

<!-- FOOTER -->

<footer class="text-center text-muted py-3 mt-5 border-top">

    &copy; 2026 Employee Salary Management
    | Muhammed Faisal | 4AL24CS128

</footer>

<!-- Bootstrap JS -->

<script
src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js">
</script>

</body>
</html>