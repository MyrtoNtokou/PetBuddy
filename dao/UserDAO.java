package dao;

import model.User;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {

    public List<User> getAllSitters(int excludeUserId) throws Exception {
        List<User> sitters = new ArrayList<User>();
        DB db = new DB();
        Connection con = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;

        String sql = "SELECT * FROM users WHERE user_id <> ? ORDER BY user_id DESC";

        try {
            con = db.getConnection();
            stmt = con.prepareStatement(sql);
            stmt.setInt(1, excludeUserId);
            rs = stmt.executeQuery();

            while (rs.next()) {
                User u = new User();
                u.setUserId(rs.getInt("user_id"));
                u.setUsername(rs.getString("username"));
                u.setFullName(rs.getString("full_name"));
                u.setEmail(rs.getString("email"));
                u.setPhone(rs.getString("phone"));
                u.setAddress(rs.getString("address"));
                u.setAreaOfService(rs.getString("area_of_service"));
                u.setSitterProfile(rs.getInt("sitter_profile"));
                u.setBio(rs.getString("bio"));
                u.setExperience(rs.getDouble("experience_years"));
                sitters.add(u);
            }
            return sitters;

        } catch (Exception e) {
            throw new Exception("Σφάλμα ανάκτησης sitters: " + e.getMessage());
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception e) {}
            try { if (stmt != null) stmt.close(); } catch (Exception e) {}
            try { if (con != null) db.close(); } catch (Exception e) {}
        }
    }
}