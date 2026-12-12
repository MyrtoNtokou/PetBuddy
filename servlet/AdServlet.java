package servlet;

import dao.DB;  
import model.Ad;
import model.Pet;
import model.User;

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
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;

public class AdServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("user") : null;

        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/PetBuddy/jsp/login.jsp");
            return;
        }

        try {
            List<Pet> userPets = getPetsByOwnerId(currentUser.getUserId());
            request.setAttribute("userPets", userPets);
            request.setAttribute("defaultLocation", currentUser.getAddress() != null ? currentUser.getAddress() : "");
            request.getRequestDispatcher("/PetBuddy/jsp/createAd.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Σφάλμα κατά τη φόρτωση των στοιχείων: " + e.getMessage());
            request.getRequestDispatcher("/PetBuddy/jsp/createAd.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);
        User currentUser = (session != null) ? (User) session.getAttribute("user") : null;

        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/PetBuddy/jsp/login.jsp");
            return;
        }

        String petIdStr = request.getParameter("petId");
        String serviceType = request.getParameter("serviceType");
        String title = request.getParameter("adTitle");
        String location = request.getParameter("location");
        String walkDateStr = request.getParameter("walkDate");
        String walkTimeStr = request.getParameter("walkTime");
        String startDateStr = request.getParameter("startDate");
        String endDateStr = request.getParameter("endDate");
        String notes = request.getParameter("notes");

        try {
            // 1. Έλεγχος υποχρεωτικών πεδίων
            if (petIdStr == null || petIdStr.trim().isEmpty()) {
                throw new IllegalArgumentException("Πρέπει να επιλέξετε κατοικίδιο.");
            }
            int petId;
            try {
                petId = Integer.parseInt(petIdStr.trim());
            } catch (NumberFormatException e) {
                throw new IllegalArgumentException("Μη έγκυρη επιλογή κατοικιδίου.");
            }

            if (!petBelongsToUser(petId, currentUser.getUserId())) {
                throw new IllegalArgumentException("Το επιλεγμένο κατοικίδιο δεν βρέθηκε στον λογαριασμό σας.");
            }

            if (serviceType == null || (!serviceType.equals("WALKING") && !serviceType.equals("BOARDING"))) {
                throw new IllegalArgumentException("Παρακαλώ επιλέξτε έγκυρο τύπο υπηρεσίας.");
            }

            if (title == null || title.trim().isEmpty() || title.trim().length() > 120) {
                throw new IllegalArgumentException("Ο τίτλος της αγγελίας είναι υποχρεωτικός (έως 120 χαρακτήρες).");
            }

            if (location == null || location.trim().isEmpty() || location.trim().length() > 100) {
                throw new IllegalArgumentException("Η περιοχή είναι υποχρεωτική (έως 100 χαρακτήρες).");
            }

            // 2. Έλεγχος ημερομηνιών & ώρας ανάλογα με τον τύπο υπηρεσίας
            LocalDate today = LocalDate.now();
            Date sqlStartDate;
            Date sqlEndDate;
            String finalDescription = (notes != null) ? notes.trim() : "";

            if ("WALKING".equals(serviceType)) {
                if (walkDateStr == null || walkDateStr.trim().isEmpty()) {
                    throw new IllegalArgumentException("Παρακαλώ επιλέξτε ημερομηνία για τη βόλτα.");
                }
                if (walkTimeStr == null || walkTimeStr.trim().isEmpty()) {
                    throw new IllegalArgumentException("Παρακαλώ επιλέξτε ώρα για τη βόλτα.");
                }

                LocalDate walkDate;
                try {
                    walkDate = LocalDate.parse(walkDateStr.trim());
                } catch (Exception e) {
                    throw new IllegalArgumentException("Μη έγκυρη μορφή ημερομηνίας.");
                }

                if (walkDate.isBefore(today)) {
                    throw new IllegalArgumentException("Δεν μπορείτε να επιλέξετε παλαιότερη ημερομηνία από τη σημερινή.");
                }

                try {
                    LocalTime.parse(walkTimeStr.trim());
                } catch (Exception e) {
                    throw new IllegalArgumentException("Μη έγκυρη μορφή ώρας.");
                }

                sqlStartDate = Date.valueOf(walkDate);
                sqlEndDate = Date.valueOf(walkDate);

                finalDescription = "[Ώρα βόλτας: " + walkTimeStr.trim() + "]"
                        + (finalDescription.isEmpty() ? "" : "\n" + finalDescription);

            } else { // BOARDING
                if (startDateStr == null || startDateStr.trim().isEmpty()
                        || endDateStr == null || endDateStr.trim().isEmpty()) {
                    throw new IllegalArgumentException("Παρακαλώ συμπληρώστε ημερομηνία έναρξης και λήξης φιλοξενίας.");
                }

                LocalDate startDate;
                LocalDate endDate;
                try {
                    startDate = LocalDate.parse(startDateStr.trim());
                    endDate = LocalDate.parse(endDateStr.trim());
                } catch (Exception e) {
                    throw new IllegalArgumentException("Μη έγκυρη μορφή ημερομηνιών.");
                }

                if (startDate.isBefore(today)) {
                    throw new IllegalArgumentException("Η ημερομηνία έναρξης δεν μπορεί να είναι παλαιότερη από τη σημερινή.");
                }
                if (endDate.isBefore(startDate)) {
                    throw new IllegalArgumentException("Η ημερομηνία λήξης δεν μπορεί να είναι πριν από την ημερομηνία έναρξης.");
                }

                sqlStartDate = Date.valueOf(startDate);
                sqlEndDate = Date.valueOf(endDate);
            }

            // 3. Αποθήκευση στη βάση δεδομένων
            Ad newAd = new Ad(
                    currentUser.getUserId(),
                    petId,
                    title.trim(),
                    serviceType,
                    location.trim(),
                    sqlStartDate,
                    sqlEndDate,
                    finalDescription
            );
            saveAdToDatabase(newAd);

            // 4. Επιστροφή στη σελίδα με μήνυμα επιτυχίας
            List<Pet> userPets = getPetsByOwnerId(currentUser.getUserId());
            request.setAttribute("userPets", userPets);
            request.setAttribute("defaultLocation", currentUser.getAddress() != null ? currentUser.getAddress() : "");
            request.setAttribute("successMessage", "Η αγγελία σας δημοσιεύτηκε με επιτυχία!");
            request.getRequestDispatcher("/PetBuddy/jsp/createAd.jsp").forward(request, response);

        } catch (Exception e) {
            try {
                request.setAttribute("userPets", getPetsByOwnerId(currentUser.getUserId()));
            } catch (Exception ignored) {}

            request.setAttribute("errorMessage", e.getMessage());
            request.setAttribute("selectedPetId", petIdStr);
            request.setAttribute("selectedServiceType", serviceType);
            request.setAttribute("prevTitle", title);
            request.setAttribute("prevLocation", location);
            request.setAttribute("prevWalkDate", walkDateStr);
            request.setAttribute("prevWalkTime", walkTimeStr);
            request.setAttribute("prevStartDate", startDateStr);
            request.setAttribute("prevEndDate", endDateStr);
            request.setAttribute("prevNotes", notes);

            request.getRequestDispatcher("/PetBuddy/jsp/createAd.jsp").forward(request, response);
        }
    }

    // --- Βοηθητικές μέθοδοι Βάσης Δεδομένων ---

    private List<Pet> getPetsByOwnerId(int ownerId) throws Exception {
        List<Pet> pets = new ArrayList<Pet>();
        String sql = "SELECT pet_id, owner_id, name, type, breed, age FROM pets WHERE owner_id = ?";
        DB db = new DB();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = db.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, ownerId);
            rs = ps.executeQuery();

            while (rs.next()) {
                Pet pet = new Pet();
                pet.setPetId(rs.getInt("pet_id"));
                pet.setOwnerId(rs.getInt("owner_id"));
                pet.setName(rs.getString("name"));
                pet.setType(rs.getString("type"));
                pet.setBreed(rs.getString("breed"));
                pet.setAge(rs.getInt("age"));
                pets.add(pet);
            }
            return pets;
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (ps != null) ps.close(); } catch (Exception ignored) {}
            try { if (conn != null) db.close(); } catch (Exception ignored) {}
        }
    }

    private boolean petBelongsToUser(int petId, int ownerId) throws Exception {
        String sql = "SELECT 1 FROM pets WHERE pet_id = ? AND owner_id = ?";
        DB db = new DB();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;

        try {
            conn = db.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, petId);
            ps.setInt(2, ownerId);
            rs = ps.executeQuery();
            return rs.next();
        } finally {
            try { if (rs != null) rs.close(); } catch (Exception ignored) {}
            try { if (ps != null) ps.close(); } catch (Exception ignored) {}
            try { if (conn != null) db.close(); } catch (Exception ignored) {}
        }
    }

    private void saveAdToDatabase(Ad ad) throws Exception {
        String sql = "INSERT INTO ads (owner_id, pet_id, title, service_type, location, start_date, end_date, description, status) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        DB db = new DB();
        Connection conn = null;
        PreparedStatement ps = null;

        try {
            conn = db.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, ad.getOwnerId());
            ps.setInt(2, ad.getPetId());
            ps.setString(3, ad.getTitle());
            ps.setString(4, ad.getServiceType());
            ps.setString(5, ad.getLocation());
            ps.setDate(6, ad.getStartDate());
            ps.setDate(7, ad.getEndDate());
            ps.setString(8, ad.getDescription());
            ps.setString(9, ad.getStatus());
            ps.executeUpdate();
        } finally {
            try { if (ps != null) ps.close(); } catch (Exception ignored) {}
            try { if (conn != null) db.close(); } catch (Exception ignored) {}
        }
    }
}