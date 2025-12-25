package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import util.DBConnection;

@WebServlet("/approveListing")
public class ApproveListingServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {
    	
    	HttpSession session = req.getSession(false);

    	if (session == null ||
    	    !"ADMIN".equals(session.getAttribute("role"))) {

    	    res.sendRedirect("login.jsp");
    	    return;
    	}


        String id = req.getParameter("id");
        String action = req.getParameter("action");

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "UPDATE listings SET status=? WHERE id=?"
            );

            ps.setString(1, action);
            ps.setInt(2, Integer.parseInt(id));
            ps.executeUpdate();

            res.sendRedirect("admin/approveListings.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("admin/approveListings.jsp");
        }
    }
}
