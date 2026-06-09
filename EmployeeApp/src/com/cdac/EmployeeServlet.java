package com.cdac;

import java.io.IOException;
import java.sql.*;
import java.util.*;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/EmployeeServlet")
public class EmployeeServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        loadEmployees(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {

            Connection con = DBUtil.getConnection();

            // INSERT
            if ("insert".equals(action)) {

                PreparedStatement ps =
                    con.prepareStatement(
                        "INSERT INTO employee(name,salary) VALUES(?,?)"
                    );

                ps.setString(1, request.getParameter("name"));
                ps.setDouble(2, Double.parseDouble(request.getParameter("salary")));

                ps.executeUpdate();
            }

            // DELETE
            else if ("delete".equals(action)) {

                PreparedStatement ps =
                    con.prepareStatement(
                        "DELETE FROM employee WHERE empno=?"
                    );

                ps.setInt(1, Integer.parseInt(request.getParameter("empno")));

                ps.executeUpdate();
            }

            // UPDATE
            else if ("update".equals(action)) {

                PreparedStatement ps =
                    con.prepareStatement(
                        "UPDATE employee SET name=?, salary=? WHERE empno=?"
                    );

                ps.setString(1, request.getParameter("name"));
                ps.setDouble(2, Double.parseDouble(request.getParameter("salary")));
                ps.setInt(3, Integer.parseInt(request.getParameter("empno")));

                ps.executeUpdate();
            }

            con.close();

        } catch (Exception e) {
            throw new ServletException(e);
        }

        loadEmployees(request, response);
    }

    private void loadEmployees(HttpServletRequest request,
                               HttpServletResponse response)
            throws ServletException, IOException {

        try {

            Connection con = DBUtil.getConnection();

            List<Employee> list = new ArrayList<>();

            ResultSet rs =
                con.prepareStatement("SELECT * FROM employee")
                   .executeQuery();

            while (rs.next()) {

                Employee e = new Employee();
                e.setEmpno(rs.getInt("empno"));
                e.setName(rs.getString("name"));
                e.setSalary(rs.getDouble("salary"));

                list.add(e);
            }

            request.setAttribute("elist", list);

            RequestDispatcher rd =
                request.getRequestDispatcher("view.jsp");

            rd.forward(request, response);

            con.close();

        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}