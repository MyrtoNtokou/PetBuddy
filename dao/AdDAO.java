package dao;

import model.Ad;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class AdDAO {

    public List<Ad> getOpenAds() throws Exception {
        List<Ad> ads = new ArrayList<Ad>();
        DB db = new DB();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String sql = "SELECT a.ad_id, a.owner_id, a.pet_id, a.title, a.service_type, " +
                     "a.location, a.start_date, a.end_date, a.description, a.status, " +
                     "p.name AS pet_name, p.type AS pet_type, p.breed, " +
                     "u.full_name, u.username " +
                     "FROM ads a " +
                     "LEFT JOIN pets p ON a.pet_id = p.pet_id " +
                     "LEFT JOIN users u ON a.owner_id = u.user_id " +
                     "WHERE UPPER(TRIM(a.status)) = 'OPEN' OR a.status IS NULL OR a.status = '' " +
                     "ORDER BY a.ad_id DESC";

        try {
            conn = db.getConnection();
            ps = conn.prepareStatement(sql);
            rs = ps.executeQuery();

            while (rs.next()) {
                Ad ad = new Ad();
                ad.setAdId(rs.getInt("ad_id"));
                ad.setOwnerId(rs.getInt("owner_id"));
                ad.setPetId(rs.getInt("pet_id"));
                ad.setTitle(rs.getString("title"));
                ad.setServiceType(rs.getString("service_type"));
                ad.setLocation(rs.getString("location"));
                ad.setStartDate(rs.getDate("start_date"));
                ad.setEndDate(rs.getDate("end_date"));
                ad.setDescription(rs.getString("description"));
                ad.setStatus(rs.getString("status"));

                // Στοιχεία κατοικιδίου
                ad.setPetName(rs.getString("pet_name"));
                ad.setPetType(rs.getString("pet_type"));
                ad.setBreed(rs.getString("breed"));

                // Όνομα ιδιοκτήτη
                String fullName = rs.getString("full_name");
                ad.setOwnerName((fullName != null && !fullName.trim().isEmpty())
                        ? fullName : rs.getString("username"));

                ads.add(ad);
            }
            return ads;

        } catch (Exception e) {
            throw new Exception("Σφάλμα κατά την ανάκτηση των αγγελιών: " + e.getMessage());
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (ps != null) ps.close(); } catch (Exception ignored) {}
            try { if (conn != null) db.close(); } catch (Exception ignored) {}
        }
    }

    public java.util.Map<String, String> getAdDetailsById(int adId) throws Exception {
        java.util.Map<String, String> data = new java.util.HashMap<String, String>();
        DB db = new DB();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        String sql = "SELECT a.*, p.*, u.* " +
                     "FROM ads a " +
                     "LEFT JOIN pets p ON a.pet_id = p.pet_id " +
                     "LEFT JOIN users u ON a.owner_id = u.user_id " +
                     "WHERE a.ad_id = ?";

        try {
            conn = db.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, adId);
            rs = ps.executeQuery();

            if (!rs.next()) {
                return null;
            }

            java.sql.ResultSetMetaData meta = rs.getMetaData();
            int colCount = meta.getColumnCount();
            for (int i = 1; i <= colCount; i++) {
                String table = meta.getTableName(i);
                String col = meta.getColumnLabel(i);
                String val = rs.getString(i);
                if (val != null) {
                    data.put(col.toLowerCase(), val);
                    if (table != null && !table.isEmpty()) {
                        data.put((table + "." + col).toLowerCase(), val);
                    }
                }
            }
            return data;

        } catch (Exception e) {
            throw new Exception("Σφάλμα κατά την ανάκτηση λεπτομερειών αγγελίας: " + e.getMessage());
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (ps != null) ps.close(); } catch (Exception ignored) {}
            try { if (conn != null) db.close(); } catch (Exception ignored) {}
        }
    }


}