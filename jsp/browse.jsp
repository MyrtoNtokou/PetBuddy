<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User, dao.UserDAO, java.util.List, java.util.ArrayList" %>
<%
    User currentUser = (User) session.getAttribute("user");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String displayName = (currentUser.getFullName() != null && !currentUser.getFullName().trim().isEmpty())
            ? currentUser.getFullName()
            : currentUser.getUsername();

    String userArea = (currentUser.getAreaOfService() != null && !currentUser.getAreaOfService().trim().isEmpty())
            ? currentUser.getAreaOfService()
            : "Όλες οι περιοχές";

    String userRole = (currentUser.getSitterProfile() == 1) ? "Pet Sitter" : "Μέλος PetBuddy";
    
    List<User> sitters = new ArrayList<User>();
    String dbError = null;
    try {
        UserDAO userDAO = new UserDAO();
        sitters = userDAO.getAllSitters(currentUser.getUserId());
    } catch (Exception e) {
        dbError = e.getMessage();
    }
  %>
<!DOCTYPE html>
<html lang="el">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>PetBuddy - Αγγελίες</title>

    <link rel="stylesheet" href="../css/base.css">
    <link rel="stylesheet" href="../css/components.css">
    <link rel="stylesheet" href="../css/style.css">

    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />
</head>

<body>

<!-- Header -->
    <header>
        <!-- Logo -->
        <a href="browser.html" class="logo">
            <span class="material-symbols-outlined">pets</span>
            <span>PetBuddy</span>
        </a>

        <!-- Main Menu -->
        <nav>
            <a href="browser.jsp" class="nav-link active">
                <span class="material-symbols-outlined">search</span>
                <span>Αγγελίες</span>
            </a>

            <a href="create-ad.jsp" class="nav-link">
                <span class="material-symbols-outlined">add_circle</span>
                <span>Νέα Αγγελία</span>
            </a>

            <a href="applications.jsp" class="nav-link">
                <span class="material-symbols-outlined">mail</span>
                <span>Inbox</span>
            </a>
        </nav>

        <!-- Profile Menu -->
        <div class="profile-container">
            <a href="javascript:void(0)" class="profile-btn" title="Λογαριασμός">
                <span class="material-symbols-outlined">account_circle</span>
            </a>

            <div class="profile-dropdown">
                <!-- 1. Go to profile -->
                <a href="profile.jsp" class="profile-link">
                    <span class="material-symbols-outlined" style="font-size: 1.15rem;">person</span>
                    <span>Το προφίλ μου</span>
                </a>


                <!-- 2. Logout -->
                <a href="logout.jsp" class="logout-link">
                    <span class="material-symbols-outlined" style="font-size: 1.15rem;">logout</span>
                    <span>Αποσύνδεση</span>
                </a>
            </div>
        </div>
    </header>

    <main class="container main-content" style="margin-top: 28px; margin-bottom: 48px;">

        <!-- Κάρτα καλωσορίσματος χρήστη -->
        <section class="card welcome-banner" style="padding: 24px; margin-bottom: 24px;">
            <div class="card-body">
                <h1>Καλώς ήρθες στο PetBuddy, <%= displayName %>!</h1>
                <p class="subtitle">Βρες αξιόπιστους pet sitters ή οργάνωσε τη φροντίδα των κατοικιδίων σου.</p>

                <div class="user-meta" style="display:flex; flex-wrap:wrap; gap:10px; margin-top:12px;">
                    <span class="badge">Περιοχή: <%= userArea %></span>
                    <span class="badge">Προφίλ: <%= userRole %></span>
                    <% if (currentUser.getExperience() > 0) { %>
                        <span class="badge">Εμπειρία: <%= currentUser.getExperience() %> έτη</span>
                    <% } %>
                </div>
            </div>
        </section>

        <!-- Μπάρα αναζήτησης & φίλτρων -->
        <section class="filters-section" style="display:flex; flex-wrap:wrap; gap:12px; margin-bottom: 24px;">
            <input type="text" id="searchInput" class="form-control" style="flex:1; min-width:220px;"
                   placeholder="Αναζήτηση ανά όνομα, περιοχή ή υπηρεσία..." onkeyup="filterCards()">

            <select id="typeFilter" class="form-control" style="width:auto; min-width:200px;" onchange="filterCards()">
                <option value="all">Όλες οι υπηρεσίες</option>
                <option value="dog">Βόλτα & Φύλαξη Σκύλου</option>
                <option value="cat">Φροντίδα Γάτας</option>
                <option value="hosting">Φιλοξενία στο σπίτι</option>
            </select>
        </section>

        <!-- get the list of sitters from MySQL via UserDAO -->
        <section>
            <h2 class="section-title" style="margin-bottom: 16px;">Διαθέσιμοι Pet Sitters & Υπηρεσίες</h2>

            <div class="cards-grid" id="cardsGrid" style="display:grid; grid-template-columns: repeat(auto-fill, minmax(290px, 1fr)); gap:20px;">
                <% if (dbError != null) { %>
                    <div class="alert alert-danger"><%= dbError %></div>
                <% } else if (sitters.isEmpty()) { %>
                    <p>Δεν υπάρχουν ακόμη διαθέσιμοι pet sitters.</p>
                <% } else { 
                    for (User sitter : sitters) { 
                        String sName = (sitter.getFullName() != null && !sitter.getFullName().trim().isEmpty())
                                ? sitter.getFullName() : sitter.getUsername();
                        String sArea = (sitter.getAreaOfService() != null && !sitter.getAreaOfService().trim().isEmpty())
                                ? sitter.getAreaOfService() : "Δεν ορίστηκε περιοχή";
                        String sProfile = (sitter.getSitterProfile() == 1) ? "Pet Sitter" : "Μέλος PetBuddy";
                        String sBio = (sitter.getBio() != null && !sitter.getBio().trim().isEmpty())
                                ? sitter.getBio() : "Διαθέσιμος/η για φροντίδα κατοικιδίων.";
                %>
                    <article class="card pet-card" data-type="<%= sProfile %>" style="padding:20px; display:flex; flex-direction:column; justify-content:space-between;">
                        <div class="card-body">
                            <div style="display:flex; justify-content:space-between; align-items:center; margin-bottom:10px;">
                                <h3 style="margin:0;"><%= sName %></h3>
                                <span class="badge"><%= sArea %></span>
                            </div>
                            <p><strong>Προφίλ:</strong> <%= sProfile %></p>
                            <p><%= sBio %></p>
                        </div>
                        <div class="card-footer" style="display:flex; justify-content:space-between; align-items:center; margin-top:16px; padding-top:12px;">
                            <span>Εμπειρία: <%= sitter.getExperience() %> έτη</span>
                            <a href="mailto:<%= sitter.getEmail() %>" class="btn btn-primary">Επικοινωνία</a>
                        </div>
                    </article>
                <%  } 
                } %>
            </div>
        </section>

    </main>

    <footer class="footer" style="text-align:center; padding:18px;">
        <p>PetBuddy &copy; 2026 — Πλατφόρμα Φροντίδας & Φιλοξενίας Κατοικιδίων</p>
    </footer>

    <script>
        function filterCards() {
            const query = document.getElementById('searchInput').value.toLowerCase();
            const type = document.getElementById('typeFilter').value;
            const cards = document.querySelectorAll('.pet-card');

            cards.forEach(card => {
                const text = card.innerText.toLowerCase();
                const cardType = card.getAttribute('data-type');
                const matchesText = text.includes(query);
                const matchesType = (type === 'all' || cardType.toLowerCase().includes(type));
                card.style.display = (matchesText && matchesType) ? 'flex' : 'none';
            });
        }
    </script>

</body>