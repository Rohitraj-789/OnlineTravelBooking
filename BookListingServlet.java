package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Date;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import util.DBConnection;

@WebServlet("/bookListing")
public class BookListingServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session = req.getSession();

        if (session.getAttribute("role") == null ||
            !session.getAttribute("role").equals("TRAVELER")) {
            res.sendRedirect("login.jsp");
            return;
        }

        int userId = (int) session.getAttribute("userId");
        int listingId = Integer.parseInt(req.getParameter("id"));

        try {
            Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(
            	    "INSERT INTO bookings(user_id, listing_id, booking_date, status) VALUES (?,?,?,?)"
            	);

            	ps.setInt(1, userId);
            	ps.setInt(2, listingId);
            	ps.setDate(3, new Date(System.currentTimeMillis()));
            	ps.setString(4, "CONFIRMED");


            ps.setInt(1, userId);
            ps.setInt(2, listingId);
            ps.setDate(3, new Date(System.currentTimeMillis()));

            ps.executeUpdate();

            res.sendRedirect("traveler/myBookings.jsp");

        } catch (Exception e) {
            e.printStackTrace();
            res.sendRedirect("traveler/viewListings.jsp");
        }
    }
}
