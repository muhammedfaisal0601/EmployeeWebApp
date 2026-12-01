package com.dao;

import com.model.Employee;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class EmployeeDAO {

    private static final String URL =
            "jdbc:mysql://localhost:3306/employeedb";

    private static final String USER =
            "root";

    private static final String PASSWORD =
            "root"; // change if needed

    // LOAD DRIVER
    static {

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

        } catch (ClassNotFoundException e) {

            throw new RuntimeException(
                    "MySQL JDBC Driver not found", e);
        }
    }

    // CONNECTION
    private Connection getConnection() throws SQLException {

        return DriverManager.getConnection(
                URL, USER, PASSWORD);
    }

    // ─────────────────────────────────────────────────────────
    // GET NEXT AUTO EMPNO
    // ─────────────────────────────────────────────────────────

    public int getNextEmpno() {

        String sql =
                "SELECT COALESCE(MAX(Empno), 1000) + 1 " +
                "FROM Employee";

        try (Connection con = getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {

                return rs.getInt(1);
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return 1001;
    }

    // ─────────────────────────────────────────────────────────
    // ADD EMPLOYEE
    // ─────────────────────────────────────────────────────────

    public boolean addEmployee(Employee emp) {

        String sql =
                "INSERT INTO Employee " +
                "(Empno, EmpName, DoJ, Gender, Bsalary) " +
                "VALUES (?, ?, ?, ?, ?)";

        try (Connection con = getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql)) {

            ps.setInt(1, emp.getEmpno());

            ps.setString(2, emp.getEmpName());

            ps.setDate(3, emp.getDoj());

            ps.setString(4, emp.getGender());

            ps.setDouble(5, emp.getBsalary());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {

            e.printStackTrace();

            return false;
        }
    }

    // ─────────────────────────────────────────────────────────
    // UPDATE EMPLOYEE
    // ─────────────────────────────────────────────────────────

    public boolean updateEmployee(Employee emp) {

        String sql =
                "UPDATE Employee " +
                "SET EmpName=?, DoJ=?, Gender=?, Bsalary=? " +
                "WHERE Empno=?";

        try (Connection con = getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql)) {

            ps.setString(1, emp.getEmpName());

            ps.setDate(2, emp.getDoj());

            ps.setString(3, emp.getGender());

            ps.setDouble(4, emp.getBsalary());

            ps.setInt(5, emp.getEmpno());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {

            e.printStackTrace();

            return false;
        }
    }

    // ─────────────────────────────────────────────────────────
    // DELETE EMPLOYEE
    // ─────────────────────────────────────────────────────────

    public boolean deleteEmployee(int empno) {

        String sql =
                "DELETE FROM Employee WHERE Empno=?";

        try (Connection con = getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql)) {

            ps.setInt(1, empno);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {

            e.printStackTrace();

            return false;
        }
    }

    // ─────────────────────────────────────────────────────────
    // GET EMPLOYEE BY ID
    // ─────────────────────────────────────────────────────────

    public Employee getEmployeeById(int empno) {

        String sql =
                "SELECT * FROM Employee WHERE Empno=?";

        try (Connection con = getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql)) {

            ps.setInt(1, empno);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                return mapRow(rs);
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return null;
    }

    // ─────────────────────────────────────────────────────────
    // SEARCH EMPLOYEE
    // ─────────────────────────────────────────────────────────

    public Employee searchEmployee(int empno) {

        return getEmployeeById(empno);
    }

    // ─────────────────────────────────────────────────────────
    // GET ALL EMPLOYEES
    // ─────────────────────────────────────────────────────────

    public List<Employee> getAllEmployees() {

        List<Employee> list =
                new ArrayList<>();

        String sql =
                "SELECT * FROM Employee ORDER BY Empno";

        try (Connection con = getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql);
             ResultSet rs =
                     ps.executeQuery()) {

            while (rs.next()) {

                list.add(mapRow(rs));
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return list;
    }

    // ─────────────────────────────────────────────────────────
    // REPORT 1
    // EMPLOYEE NAME STARTS WITH LETTER
    // ─────────────────────────────────────────────────────────

    public List<Employee> getEmployeesByNameLetter(
            String letter) {

        List<Employee> list =
                new ArrayList<>();

        String sql =
                "SELECT * FROM Employee " +
                "WHERE EmpName LIKE ? " +
                "ORDER BY EmpName";

        try (Connection con = getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql)) {

            ps.setString(1,
                    letter.toUpperCase() + "%");

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                list.add(mapRow(rs));
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return list;
    }

    // ─────────────────────────────────────────────────────────
    // REPORT 2
    // YEARS OF SERVICE
    // ─────────────────────────────────────────────────────────

    public List<Employee> getEmployeesByYearsOfService(
            int years) {

        List<Employee> list =
                new ArrayList<>();

        String sql =
                "SELECT * FROM Employee " +
                "WHERE TIMESTAMPDIFF(YEAR, DoJ, CURDATE()) >= ? " +
                "ORDER BY DoJ";

        try (Connection con = getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql)) {

            ps.setInt(1, years);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                list.add(mapRow(rs));
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return list;
    }

    // ─────────────────────────────────────────────────────────
    // REPORT 3
    // EMPLOYEES ABOVE SALARY
    // ─────────────────────────────────────────────────────────

    public List<Employee> getEmployeesAboveSalary(
            double salary) {

        List<Employee> list =
                new ArrayList<>();

        String sql =
                "SELECT * FROM Employee " +
                "WHERE Bsalary > ? " +
                "ORDER BY Bsalary DESC";

        try (Connection con = getConnection();
             PreparedStatement ps =
                     con.prepareStatement(sql)) {

            ps.setDouble(1, salary);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                list.add(mapRow(rs));
            }

        } catch (SQLException e) {

            e.printStackTrace();
        }

        return list;
    }

    // ─────────────────────────────────────────────────────────
    // MAP RESULTSET TO EMPLOYEE OBJECT
    // ─────────────────────────────────────────────────────────

    private Employee mapRow(ResultSet rs)
            throws SQLException {

        Employee e = new Employee();

        e.setEmpno(rs.getInt("Empno"));

        e.setEmpName(rs.getString("EmpName"));

        e.setDoj(rs.getDate("DoJ"));

        e.setGender(rs.getString("Gender"));

        e.setBsalary(rs.getDouble("Bsalary"));

        return e;
    }
}