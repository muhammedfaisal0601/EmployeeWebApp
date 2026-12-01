<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.dao.EmployeeDAO" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Add Employee | EMS</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">
  <link rel="stylesheet" href="css/style.css">
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow">
  <div class="container-fluid">
    <a class="navbar-brand fw-bold" href="index.jsp">
      <i class="fa fa-users"></i> EMS
    </a>
    <div class="collapse navbar-collapse">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link" href="index.jsp"><i class="fa fa-home"></i> Home</a></li>
        <li class="nav-item"><a class="nav-link active" href="empadd.jsp"><i class="fa fa-plus"></i> Add</a></li>
        <li class="nav-item"><a class="nav-link" href="UpdateEmployee"><i class="fa fa-edit"></i> Update</a></li>
        <li class="nav-item"><a class="nav-link" href="DeleteEmployee"><i class="fa fa-trash"></i> Delete</a></li>
        <li class="nav-item"><a class="nav-link" href="DisplayEmployee"><i class="fa fa-list"></i> View</a></li>
        <li class="nav-item"><a class="nav-link" href="report_form.jsp"><i class="fa fa-chart-bar"></i> Reports</a></li>
      </ul>
    </div>
  </div>
</nav>

<!-- CONTENT -->
<div class="container mt-4">
  <h3 class="mb-4"><i class="fa fa-plus-circle text-primary"></i> Add Employee</h3>

  <%-- Session messages --%>
  <%
    String msg     = (String) session.getAttribute("msg");
    String msgType = (String) session.getAttribute("msgType");
    if (msg != null) {
        session.removeAttribute("msg");
        session.removeAttribute("msgType");
  %>
    <div class="alert alert-<%= "success".equals(msgType) ? "success" : "danger" %> alert-dismissible fade show">
      <%= msg %>
      <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
    </div>
  <% } %>

  <div class="card shadow-sm">
    <div class="card-body">
      <form action="AddEmployee" method="post" onsubmit="return validateForm()">

        <div class="row">

          <!-- AUTO EMPLOYEE NUMBER -->
          <div class="col-md-6 mb-3">
            <label class="form-label fw-semibold">Employee Number</label>
            <%
              EmployeeDAO dao = new EmployeeDAO();
              int nextEmpno = dao.getNextEmpno();
            %>
            <input type="number" class="form-control bg-light"
                   id="empno" name="empno"
                   value="<%= nextEmpno %>"
                   readonly>
            <small class="text-muted">Auto-generated</small>
          </div>

          <!-- EMPLOYEE NAME — LETTERS AND SPACES ONLY -->
          <div class="col-md-6 mb-3">
            <label class="form-label fw-semibold">Employee Name *</label>
            <input type="text" class="form-control"
                   id="empName" name="empName"
                   placeholder="Full name (letters only)"
                   required maxlength="100"
                   oninput="allowOnlyLetters(this)"
                   onkeydown="return blockNonLetters(event)"
                   onpaste="handlePaste(event)">
            <small class="text-danger" id="nameError" style="display:none;">
              <i class="fa fa-exclamation-circle"></i>
              Only alphabets and spaces are allowed.
            </small>
          </div>

        </div>

        <div class="row">

          <!-- DATE OF JOINING -->
          <div class="col-md-6 mb-3">
            <label class="form-label fw-semibold">Date of Joining *</label>
            <input type="date" class="form-control"
                   id="doj" name="doj" required>
          </div>

          <!-- GENDER -->
          <div class="col-md-6 mb-3">
            <label class="form-label fw-semibold">Gender *</label>
            <select class="form-select" id="gender" name="gender" required>
              <option value="">-- Select --</option>
              <option value="Male">Male</option>
              <option value="Female">Female</option>
              <option value="Other">Other</option>
            </select>
          </div>

        </div>

        <div class="row">

          <!-- BASIC SALARY -->
          <div class="col-md-6 mb-3">
            <label class="form-label fw-semibold">Basic Salary (&#8377;) *</label>
            <input type="number" class="form-control"
                   id="bsalary" name="bsalary"
                   placeholder="e.g. 35000.00"
                   required min="0" step="0.01">
          </div>

          <!-- SUBMIT BUTTON -->
          <div class="col-md-6 mb-3 d-flex align-items-end">
            <button type="submit" class="btn btn-primary w-100">
              <i class="fa fa-save"></i> Save Employee
            </button>
          </div>

        </div>

      </form>
    </div>
  </div>
</div>

<footer class="text-center text-muted mt-4 mb-3">
  &copy; 2026 Employee Salary Management &mdash; Muhammed Faisal | 4AL24CS128
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>

  // 1. BLOCK non-letter keys the moment they are pressed
  function blockNonLetters(event) {
    const key = event.key;

    // Always allow control/navigation keys
    const allowed = [
      'Backspace','Delete','ArrowLeft','ArrowRight',
      'ArrowUp','ArrowDown','Tab','Home','End'
    ];
    if (allowed.includes(key)) return true;

    // Allow only A-Z, a-z, and Space
    if (/^[a-zA-Z ]$/.test(key)) return true;

    // Block everything else — numbers, symbols, etc.
    event.preventDefault();
    showError();
    return false;
  }

  // 2. Strip any non-letter chars that somehow get through
  function allowOnlyLetters(input) {
    const cleaned = input.value.replace(/[^a-zA-Z ]/g, '');
    if (input.value !== cleaned) {
      input.value = cleaned;
      showError();
    } else {
      hideError();
    }
  }

  // 3. Block paste of numbers/symbols — keep only letters
  function handlePaste(event) {
    event.preventDefault();
    const pasted  = (event.clipboardData || window.clipboardData).getData('text');
    const cleaned = pasted.replace(/[^a-zA-Z ]/g, '');
    const inp     = document.getElementById('empName');
    const s = inp.selectionStart, e = inp.selectionEnd;
    inp.value = inp.value.substring(0, s) + cleaned + inp.value.substring(e);
    if (pasted !== cleaned) showError();
  }

  function showError() {
    document.getElementById('nameError').style.display = 'block';
    clearTimeout(window._nameTimer);
    window._nameTimer = setTimeout(hideError, 2000);
  }

  function hideError() {
    document.getElementById('nameError').style.display = 'none';
  }

  // 4. Final validation before form submit
  function validateForm() {
    const empName = document.getElementById('empName').value.trim();
    const doj     = document.getElementById('doj').value;
    const bsalary = document.getElementById('bsalary').value.trim();

    if (!empName || !doj || !bsalary) {
      alert('All fields are required.');
      return false;
    }
    if (!/^[A-Za-z ]+$/.test(empName)) {
      alert('Employee name must contain only letters and spaces.');
      document.getElementById('empName').focus();
      return false;
    }
    if (empName.length < 2) {
      alert('Employee name must be at least 2 characters.');
      return false;
    }
    if (parseFloat(bsalary) < 0) {
      alert('Basic salary cannot be negative.');
      return false;
    }
    const today = new Date().toISOString().split('T')[0];
    if (doj > today) {
      alert('Date of Joining cannot be a future date.');
      return false;
    }
    return true;
  }

</script>
</body>
</html>
