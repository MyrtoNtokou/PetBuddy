package servlet;

import dao.Ad; // (Αν το μετακινήσεις στο package model, άλλαξέ το σε import model.Ad;)
import dao.DB;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class AdServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        String ownerUsername = (session != null && session.getAttribute("username") != null) 
                               ? (String) session.getAttribute("username") 
                               : "guest_user";

        try {
            int petId = Integer.parseInt(request.getParameter("petId"));
            String serviceType = request.getParameter("serviceType");
            String title = request.getParameter("adTitle");
            String cityArea = request.getParameter("cityArea");
            Date adDate = Date.valueOf(request.getParameter("adDate"));
            String notes = request.getParameter("notes");

            Ad newAd = new Ad(petId, ownerUsername, serviceType, title, cityArea, adDate, notes);
            saveAdToDatabase(newAd);

            response.sendRedirect("applications.jsp?success=true");

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Αποτυχία δημοσίευσης αγγελίας: " + e.getMessage());
            request.getRequestDispatcher("jsp/createAd.jsp").forward(request, response);
        }
    }

    // --- Βοηθητικές μέθοδοι Βάσης Δεδομένων ---

    private void saveAdToDatabase(Ad ad) throws Exception {
        String sql = "INSERT INTO ads (pet_id, owner_username, service_type, title, city_area, ad_date, notes, status) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        DB db = new DB();

        try (Connection conn = db.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            
            ps.setInt(1, ad.getPetId());
            ps.setString(2, ad.getOwnerUsername());
            ps.setString(3, ad.getServiceType());
            ps.setString(4, ad.getTitle());
            ps.setString(5, ad.getCityArea());
            ps.setDate(6, ad.getAdDate());
            ps.setString(7, ad.getNotes());
            ps.setString(8, ad.getStatus());

            ps.executeUpdate();
        }
    }

    private List<Ad> getAllOpenAds() throws Exception {
        List<Ad> ads = new ArrayList<>();
        String sql = "SELECT * FROM ads WHERE status = 'OPEN' ORDER BY ad_date ASC";
        DB db = new DB();

        try (Connection conn = db.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Ad ad = new Ad();
                ad.setAdId(rs.getInt("ad_id"));
                ad.setPetId(rs.getInt("pet_id"));
                ad.setOwnerUsername(rs.getString("owner_username"));
                ad.setServiceType(rs.getString("service_type"));
                ad.setTitle(rs.getString("title"));
                ad.setCityArea(rs.getString("city_area"));
                ad.setAdDate(rs.getDate("ad_date"));
                ad.setNotes(rs.getString("notes"));
                ad.setStatus(rs.getString("status"));
                ads.add(ad);
            }
        }
        return ads;
    }

    private void deleteAd(int adId) throws Exception {
        String sql = "DELETE FROM ads WHERE ad_id = ?";
        DB db = new DB();

        try (Connection conn = db.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, adId);
            ps.executeUpdate();
        }
    }
}