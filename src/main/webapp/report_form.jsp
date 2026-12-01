<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Generate Report | EmpSalary</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link href="https://fonts.googleapis.com/css2?family=DM+Serif+Display&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
  <link rel="stylesheet" href="css/style.css">
  <style>
    body {
      background: #eef2f7;
      font-family: 'DM Sans', sans-serif;
    }

    /* ── Dark Navbar ── */
    .navbar {
      background: #1e1e2e !important;
      box-shadow: none !important;
      height: 48px !important;
      padding: 0 1.4rem !important;
      display: flex !important;
      align-items: center !important;
      justify-content: flex-start !important;
    }
    .navbar-brand {
      font-size: .95rem !important;
      font-weight: 600 !important;
      color: #ffffff !important;
      letter-spacing: .03em !important;
      text-decoration: none !important;
      display: flex !important;
      align-items: center !important;
      gap: .45rem !important;
    }
    .navbar-brand span { color: #ffffff !important; }
    .brand-icon {
      display: inline-flex;
      align-items: center;
      gap: -2px;
    }
    .brand-icon svg {
      width: 22px;
      height: 22px;
      fill: #ffffff;
    }
    .nav-links { display: none !important; }

    /* ── Centered layout ── */
    .report-center {
      min-height: calc(100vh - 100px);
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 2rem 1rem;
    }

    .report-box {
      background: #fff;
      border-radius: 20px;
      box-shadow: 0 8px 40px rgba(26,60,110,.13);
      width: 100%;
      max-width: 500px;
      overflow: hidden;
    }

    /* ── Header banner ── */
    .report-header {
      background: linear-gradient(135deg, #1a3c6e 0%, #2563b0 100%);
      padding: 2rem 2.2rem 1.6rem;
      position: relative;
      overflow: hidden;
    }
    .report-header::before {
      content: '';
      position: absolute;
      top: -40px; right: -40px;
      width: 150px; height: 150px;
      border-radius: 50%;
      background: rgba(255,255,255,.07);
    }
    .report-header::after {
      content: '';
      position: absolute;
      bottom: -25px; left: 25px;
      width: 90px; height: 90px;
      border-radius: 50%;
      background: rgba(240,165,0,.1);
    }
    .report-header-icon { font-size: 2rem; display: block; margin-bottom: .5rem; }
    .report-header h1 {
      font-family: 'DM Serif Display', serif;
      font-size: 1.75rem;
      color: #fff;
      font-weight: 400;
      margin-bottom: .25rem;
      line-height: 1.2;
    }
    .report-header p { color: rgba(255,255,255,.65); font-size: .82rem; font-weight: 300; }

    /* ── Form body ── */
    .report-body { padding: 1.75rem 2.2rem 2rem; }

    .section-label {
      font-size: 10.5px;
      font-weight: 600;
      text-transform: uppercase;
      letter-spacing: .07em;
      color: #888;
      margin-bottom: .55rem;
    }

    /* ── Type cards ── */
    .type-list { display: flex; flex-direction: column; gap: 7px; margin-bottom: 1.2rem; }
    .type-card {
      display: flex;
      align-items: center;
      gap: 10px;
      padding: .72rem .9rem;
      border: 1.5px solid #e5e9f0;
      border-radius: 11px;
      cursor: pointer;
      transition: border-color .18s, background .18s;
      user-select: none;
    }
    .type-card:hover { border-color: #2563b0; background: #f4f8ff; }
    .type-card.selected { border-color: #1a3c6e; background: #eef3fb; }
    .type-card input[type="radio"] {
      accent-color: #1a3c6e;
      width: 15px; height: 15px;
      cursor: pointer; flex-shrink: 0;
    }
    .type-card-icon { font-size: 1.2rem; flex-shrink: 0; }
    .type-card-text strong { display: block; font-size: .85rem; font-weight: 600; color: #1a3c6e; }
    .type-card-text span  { font-size: .74rem; color: #999; }

    .divider { height: 1px; background: #e5e9f0; margin: 1.1rem 0; }

    /* ── Parameter ── */
    .param-wrap { margin-bottom: 1.4rem; }
    .param-label {
      font-size: 10.5px; font-weight: 600;
      text-transform: uppercase; letter-spacing: .07em;
      color: #888; display: block; margin-bottom: .42rem;
    }
    .param-input-row {
      display: flex; align-items: center;
      border: 1.5px solid #e5e9f0;
      border-radius: 10px; overflow: hidden;
      background: #f8fafc;
      transition: border-color .2s, box-shadow .2s;
    }
    .param-input-row:focus-within {
      border-color: #1a3c6e; background: #fff;
      box-shadow: 0 0 0 3px rgba(26,60,110,.09);
    }
    .param-prefix { padding: 0 .7rem; font-size: .95rem; color: #bbb; flex-shrink: 0; }
    #param {
      flex: 1; padding: .65rem .5rem .65rem 0;
      border: none; background: transparent;
      font-size: .9rem; font-family: 'DM Sans', sans-serif;
      color: #1a3c6e; outline: none;
    }
    #param:disabled { opacity: .45; cursor: not-allowed; }
    #paramHint { font-size: .72rem; color: #aaa; margin-top: .35rem; padding-left: .15rem; min-height: 13px; }
    #reportType { display: none; }

    /* ── Buttons ── */
    .btn-row { display: flex; gap: 8px; }
    .btn-back {
      padding: .65rem 1.1rem;
      border: 1.5px solid #e5e9f0;
      border-radius: 10px;
      background: #f8fafc;
      color: #1a3c6e;
      font-family: 'DM Sans', sans-serif;
      font-size: .85rem; font-weight: 600;
      text-decoration: none;
      display: flex; align-items: center; gap: 5px;
      cursor: pointer; transition: background .18s; white-space: nowrap;
    }
    .btn-back:hover { background: #e8edf5; }
    .btn-generate {
      flex: 1; padding: .65rem 1rem;
      background: linear-gradient(135deg, #1a3c6e, #2563b0);
      color: #fff; border: none; border-radius: 10px;
      font-family: 'DM Sans', sans-serif;
      font-size: .9rem; font-weight: 600; cursor: pointer;
      display: flex; align-items: center; justify-content: center; gap: 6px;
      transition: opacity .15s, transform .15s;
    }
    .btn-generate:hover { opacity: .92; transform: translateY(-1px); }

    /* ── Alert ── */
    .alert { padding: .75rem 1rem; border-radius: 10px; margin-bottom: 1rem; font-size: .84rem; font-weight: 500; }
    .alert-error { background: #fef2f2; color: #b91c1c; border: 1.5px solid #fecaca; }

    footer { text-align: center; padding: 1.2rem; color: #aaa; font-size: .78rem; }
  </style>
</head>
<body>

<nav class="navbar">
  <a class="navbar-brand" href="index.jsp">
    <span class="brand-icon">
      <!-- Three person group icon (SVG) — pure white, matches image 2 exactly -->
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="white">
        <path d="M12 12c2.7 0 4.8-2.1 4.8-4.8S14.7 2.4 12 2.4 7.2 4.5 7.2 7.2 9.3 12 12 12zm0 2.4c-3.2 0-9.6 1.6-9.6 4.8v2.4h19.2v-2.4c0-3.2-6.4-4.8-9.6-4.8zm-9.1-.7C1 14.2 0 15.2 0 16.5v2.7h6v-2.4c0-1.4.7-2.6 1.8-3.6-1-.3-2-.5-2.9-.5-1 0-2.1.2-3 .5zm18.2 0c-.9-.3-2-.5-3-.5s-1.9.2-2.9.5c1.1 1 1.8 2.2 1.8 3.6v2.4h6v-2.7c0-1.3-1-2.3-1.9-2.8zM4.8 12c1.9 0 3.6-1.7 3.6-3.6S6.7 4.8 4.8 4.8 1.2 6.5 1.2 8.4 2.9 12 4.8 12zm14.4 0c1.9 0 3.6-1.7 3.6-3.6s-1.7-3.6-3.6-3.6-3.6 1.7-3.6 3.6 1.7 3.6 3.6 3.6z"/>
      </svg>
    </span>
    <span>EMS</span>
  </a>
</nav>

<div class="report-center">
  <div class="report-box">

    <div class="report-header">
      <span class="report-header-icon">&#128202;</span>
      <h1>Generate Report</h1>
      <p>Choose a report type and enter your filter criteria</p>
    </div>

    <div class="report-body">

      <%
        String reportError = (String) session.getAttribute("reportError");
        if (reportError != null) {
            session.removeAttribute("reportError");
      %>
        <div class="alert alert-error">&#9888; <%= reportError %></div>
      <% } %>

      <form action="ReportCriteria" method="post" onsubmit="return validateReport()">
        <select id="reportType" name="reportType" required></select>

        <div class="section-label">Report type</div>
        <div class="type-list">

          <label class="type-card" onclick="selectType('byLetter', this)">
            <input type="radio" name="_rc" value="byLetter">
            <span class="type-card-icon">&#128292;</span>
            <div class="type-card-text">
              <strong>By Name Letter</strong>
              <span>Employees whose name starts with a given letter</span>
            </div>
          </label>

          <label class="type-card" onclick="selectType('byYears', this)">
            <input type="radio" name="_rc" value="byYears">
            <span class="type-card-icon">&#128197;</span>
            <div class="type-card-text">
              <strong>By Years of Service</strong>
              <span>Employees with N or more years of service</span>
            </div>
          </label>

          <label class="type-card" onclick="selectType('bySalary', this)">
            <input type="radio" name="_rc" value="bySalary">
            <span class="type-card-icon">&#128176;</span>
            <div class="type-card-text">
              <strong>By Salary</strong>
              <span>Employees earning more than a specified amount</span>
            </div>
          </label>

        </div>

        <div class="divider"></div>

        <div class="param-wrap">
          <label class="param-label" for="param" id="paramLabel">Parameter</label>
          <div class="param-input-row">
            <span class="param-prefix" id="paramPrefix">&#10022;</span>
            <input type="text" id="param" name="param" placeholder="Select a report type above" disabled>
          </div>
          <p id="paramHint"></p>
        </div>

        <div class="btn-row">
          <a href="reports.jsp" class="btn-back">&#8592; Back</a>
          <button type="submit" class="btn-generate">&#9654; Generate Report</button>
        </div>

      </form>
    </div>
  </div>
</div>

<footer>&copy; 2026 Employee Salary Management &mdash; Muhammed Faisal | 4AL24CS128</footer>

<script>
var cfg = {
  byLetter : { label:'Starting Letter',          placeholder:'e.g. A',     hint:'Enter a single letter A-Z',     prefix:'A'  },
  byYears  : { label:'Minimum Years of Service', placeholder:'e.g. 5',     hint:'Enter a positive whole number', prefix:'#'  },
  bySalary : { label:'Minimum Salary (Rs.)',      placeholder:'e.g. 30000', hint:'Enter a numeric salary value',  prefix:'Rs' }
};

function selectType(val, el) {
  var sel = document.getElementById('reportType');
  sel.innerHTML = '<option value="' + val + '" selected>' + val + '</option>';
  document.querySelectorAll('.type-card').forEach(function(c) { c.classList.remove('selected'); });
  el.classList.add('selected');
  var c = cfg[val];
  var inp = document.getElementById('param');
  document.getElementById('paramLabel').textContent  = c.label;
  document.getElementById('paramPrefix').textContent = c.prefix;
  document.getElementById('paramHint').textContent   = c.hint;
  inp.placeholder = c.placeholder;
  inp.disabled    = false;
  inp.focus();
}

function validateReport() {
  var type  = document.getElementById('reportType').value;
  var param = document.getElementById('param').value.trim();
  if (!type)  { alert('Please select a report type.');      return false; }
  if (!param) { alert('Please enter the parameter value.'); return false; }
  if (type === 'byLetter' && !/^[A-Za-z]$/.test(param)) {
    alert('Please enter a single letter (A-Z).'); return false;
  }
  if (type === 'byYears' && (isNaN(param) || parseInt(param) < 0)) {
    alert('Please enter a valid positive integer for years.'); return false;
  }
  if (type === 'bySalary' && (isNaN(param) || parseFloat(param) < 0)) {
    alert('Please enter a valid positive salary value.'); return false;
  }
  return true;
}
</script>
</body>
</html>