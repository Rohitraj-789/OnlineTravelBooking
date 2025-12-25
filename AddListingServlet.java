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

@WebServlet("/addListing")
public class AddListingServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        /* ===============================
           1. SESSION & ROLE SECURITY
           =============================== */
        HttpSession session = req.getSession(false);
        if (session == null || session.getAttribute("role") == null ||
            !"AGENT".equals(session.getAttribute("role"))) {
            res.sendRedirect("login.jsp");
            return;
        }

        /* ===============================
           2. READ COMMON PARAMETERS
           =============================== */
        String type = req.getParameter("type");
        String title = req.getParameter("title");
        String priceStr = req.getParameter("price");

        int agentId = (int) session.getAttribute("userId");

        if (type == null || title == null || priceStr == null ||
            type.trim().isEmpty() || title.trim().isEmpty() || priceStr.trim().isEmpty()) {

            res.sendRedirect("agent/addListing.jsp?error=missing");
            return;
        }

        /* ===============================
           3. READ TYPE-SPECIFIC PARAMETERS
           =============================== */
        String source = null;
        String destination = null;

        if ("FLIGHT".equals(type)) {
            source = req.getParameter("flightSource");
            destination = req.getParameter("flightDestination");

            if (source == null || destination == null ||
                source.trim().isEmpty() || destination.trim().isEmpty()) {

                res.sendRedirect("agent/addListing.jsp?error=flight");
                return;
            }
        }

        else if ("HOTEL".equals(type)) {
            source = req.getParameter("hotelLocation");

            if (source == null || source.trim().isEmpty()) {
                res.sendRedirect("agent/addListing.jsp?error=hotel");
                return;
            }

            destination = "N/A"; // Hotel does not need destination
        }

        else if ("CAR".equals(type)) {
            source = req.getParameter("carPickup");
            destination = req.getParameter("carDrop");

            if (source == null || destination == null ||
                source.trim().isEmpty() || destination.trim().isEmpty()) {

                res.sendRedirect("agent/addListing.jsp?error=car");
                return;
            }
        }

        else {
            res.sendRedirect("agent/addListing.jsp?error=type");
            return;
        }

        /* ===============================
           4. DATABASE INSERT
           =============================== */
        try {
            double price = Double.parseDouble(priceStr);

            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
                "INSERT INTO listings (type, title, source, destination, price, agent_id) " +
                "VALUES (?, ?, ?, ?, ?, ?)"
            );

            ps.setString(1, type);
            ps.setString(2, title);
            ps.setString(3, source);
            ps.setString(4, destination);
            ps.setDouble(5, price);
            ps.setInt(6, agentId);

            ps.executeUpdate();

            res.sendRedirect("agent/addListing.jsp?success=1");

        } catch (NumberFormatException e) {
            e.printStackTrace();
            res.sendRedirect("agent/addListing.jsp?error=price");
        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("agent/addListing.jsp?error=server");
        }
    }
}
