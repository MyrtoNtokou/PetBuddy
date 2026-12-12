<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User, dao.AdDAO, java.util.Map, java.text.SimpleDateFormat, java.sql.Date" %>
<%!
    // Βοηθητική συνάρτηση που επιστρέφει την πρώτη διαθέσιμη τιμή από πιθανά ονόματα στηλών
    private String pick(Map<String, String> map, String fallback, String... keys) {
        if (map == null) return fallback;
        for (String k : keys) {
            String v = map.get(k.toLowerCase());
            if (v != null && !v.trim().isEmpty()) {
                return v.trim();
            }
        }
        return fallback;
    }

    private String formatDateGr(String isoDate) {
        if (isoDate == null || isoDate.trim().isEmpty()) return "-";
        try {
            Date d = Date.valueOf(isoDate.substring(0, 10));
            return new SimpleDateFormat("dd/MM/yyyy").format(d);
        } catch (Exception e) {
            return isoDate;
        }
    }
%>
<%
    User currentUser = (User) session.getAttribute("user");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String idParam = request.getParameter("id");
    int adId = 0;
    try {
        adId = Integer.parseInt(idParam);
    } catch (Exception e) {
        adId = 0;
    }

    Map<String, String> ad = null;
    String errorMsg = null;

    if (adId <= 0) {
        errorMsg = "Δεν επιλέχθηκε έγκυρη αγγελία.";
    } else {
        try {
            AdDAO adDAO = new AdDAO();
            ad = adDAO.getAdDetailsById(adId);
            if (ad == null) {
                errorMsg = "Η αγγελία που ζητήσατε δεν βρέθηκε.";
            }
        } catch (Exception e) {
            errorMsg = e.getMessage();
        }
    }

    // Εξαγωγή πεδίων Αγγελίας
    String title = pick(ad, "Αγγελία", "ads.title", "title");
    String serviceRaw = pick(ad, "", "ads.service_type", "service_type").toUpperCase();
    String serviceLabel = "WALKING".equals(serviceRaw) ? "Βόλτα"
                        : ("BOARDING".equals(serviceRaw) ? "Φιλοξενία" : serviceRaw);
    String location = pick(ad, "-", "ads.location", "location");
    String startDateStr = formatDateGr(pick(ad, "", "ads.start_date", "start_date"));
    String endDateStr = formatDateGr(pick(ad, "", "ads.end_date", "end_date"));
    String dateDisplay = startDateStr.equals(endDateStr) ? startDateStr : (startDateStr + " - " + endDateStr);
    String description = pick(ad, "Δεν υπάρχει διαθέσιμη περιγραφή.", "ads.description", "description");
    String ownerIdStr = pick(ad, "0", "ads.owner_id", "owner_id");
    boolean isOwnAd = String.valueOf(currentUser.getUserId()).equals(ownerIdStr);

    // Εξαγωγή πεδίων Κατοικιδίου
    String petName = pick(ad, title, "pets.name", "pets.pet_name", "name");
    String petTypeRaw = pick(ad, "", "pets.type", "pets.pet_type", "pets.species", "type").toLowerCase();
    String petTypeLabel = "dog".equals(petTypeRaw) || "σκύλος".equals(petTypeRaw) ? "Σκύλος"
                        : ("cat".equals(petTypeRaw) || "γάτα".equals(petTypeRaw) ? "Γάτα"
                        : (!petTypeRaw.isEmpty() ? petTypeRaw : "Κατοικίδιο"));
    String age = pick(ad, "-", "pets.age", "age");
    if (!"-".equals(age) && !age.contains("ετ") && !age.contains("μην")) {
        age = age + " ετών";
    }
    String breed = pick(ad, "-", "pets.breed", "breed");
    String size = pick(ad, "-", "pets.size", "pets.weight", "size");
    String vaccines = pick(ad, "-", "pets.vaccines", "pets.vaccinated", "vaccines");
    if ("1".equals(vaccines) || "true".equalsIgnoreCase(vaccines)) vaccines = "Πλήρως";
    if ("0".equals(vaccines) || "false".equalsIgnoreCase(vaccines)) vaccines = "Όχι";

    String neutered = pick(ad, "-", "pets.neutered", "pets.sterilized", "neutered");
    if ("1".equals(neutered) || "true".equalsIgnoreCase(neutered)) neutered = "Ναι";
    if ("0".equals(neutered) || "false".equalsIgnoreCase(neutered)) neutered = "Όχι";

    String behavior = pick(ad, "Δεν έχουν καταχωρηθεί σημειώσεις συμπεριφοράς.", "pets.behavior", "pets.temperament", "pets.character_notes", "behavior");
    String specialNeeds = pick(ad, "Καμία ιδιαίτερη ανάγκη.", "pets.special_needs", "pets.medical_notes", "pets.notes", "special_needs");

    String photo = pick(ad, "", "pets.photo_url", "pets.photo", "pets.image", "photo_url");
    if (photo.isEmpty()) {
        photo = ("cat".equals(petTypeRaw) || "γάτα".equals(petTypeRaw))
              ? "https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?w=400&auto=format&fit=crop"
              : "https://images.unsplash.com/photo-1543466835-00a7907e9de1?w=400&auto=format&fit=crop";
    }

    // Εξαγωγή πεδίων Ιδιοκτήτη
    String fullName = pick(ad, "", "users.full_name", "full_name");
    String firstName = pick(ad, "", "users.first_name", "users.name", "first_name");
    String lastName = pick(ad, "", "users.last_name", "users.surname", "last_name");
    if (firstName.isEmpty() && !fullName.isEmpty()) {
        String[] parts = fullName.split("\\s+", 2);
        firstName = parts[0];
        lastName = (parts.length > 1) ? parts[1] : "-";
    }
    if (firstName.isEmpty()) firstName = pick(ad, "Μέλος PetBuddy", "users.username", "username");
    if (lastName.isEmpty()) lastName = "-";

    String phone = pick(ad, "-", "users.phone", "users.telephone", "users.mobile", "phone");
    String email = pick(ad, "-", "users.email", "email");
%>
<!DOCTYPE html>
<html lang="el">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PetBuddy - Λεπτομέρειες Αγγελίας</title>

    <link rel="stylesheet" href="../css/base.css">
    <link rel="stylesheet" href="../css/components.css">
    <link rel="stylesheet" href="../css/style.css">

    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />

    <style>
        .listing-header-row {
            display: flex;
            gap: var(--spacing-md);
            align-items: flex-start;
        }
        .listing-photo {
            width: 130px;
            height: 130px;
            aspect-ratio: 1 / 1;
            object-fit: cover;
            border-radius: var(--radius-sm);
            flex-shrink: 0;
        }
        .listing-summary {
            flex: 1;
            min-width: 0;
        }
        .listing-highlight-banner {
            background-color: rgba(253, 105, 31, 0.06);
            border-left: 4px solid var(--primary-color);
            border-radius: var(--radius-sm);
            padding: var(--spacing-md);
            margin-bottom: var(--spacing-lg);
        }
    </style>
</head>

<body>

    <!-- Header -->
    <header>
        <!-- Logo -->
        <a href="browse.jsp" class="logo">
            <span class="material-symbols-outlined">pets</span>
            <span>PetBuddy</span>
        </a>

        <!-- Main Menu -->
        <nav>
            <a href="browse.jsp" class="nav-link active">
                <span class="material-symbols-outlined">search</span>
                <span>Αγγελίες</span>
            </a>

            <a href="../servlet/servlet.AdServlet" class="nav-link">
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
                <a href="profile.jsp">
                    <span class="material-symbols-outlined" style="font-size: 1.15rem;">person</span>
                    <span>Το προφίλ μου</span>
                </a>

                <div class="dropdown-divider"></div>

                <a href="logout.jsp" class="logout-link">
                    <span class="material-symbols-outlined" style="font-size: 1.15rem;">logout</span>
                    <span>Αποσύνδεση</span>
                </a>
            </div>
        </div>
    </header>

    <!-- Main Content -->
    <main class="container" style="padding-top: var(--spacing-lg); padding-bottom: var(--spacing-lg);">
        <% if (errorMsg != null) { %>
            <div class="card" style="max-width: 820px; margin: auto; text-align: center;">
                <p style="color: var(--danger); font-weight: bold;"><%= errorMsg %></p>
                <a href="browse.jsp" class="btn btn-primary" style="display: inline-block; margin-top: 12px; text-decoration: none;">Επιστροφή στις αγγελίες</a>
            </div>
        <% } else { %>
            <div class="card" style="max-width: 820px; margin: auto;">
                
                <!-- 1. Pet name and photo -->
                <div class="listing-header-row" style="border-bottom: 1px solid var(--secondary-color); padding-bottom: var(--spacing-md); margin-bottom: var(--spacing-md);">
                    <img class="listing-photo" src="<%= photo %>" alt="<%= petName %>">
                    <div class="listing-summary">
                        <h1 style="margin: 0 0 4px 0; font-size: 2rem;"><%= petName %></h1>
                        <p class="muted" style="font-size: 1.05rem; margin: 0 0 8px 0;"><%= petTypeLabel %></p>
                    </div>
                </div>

                <!-- 2. Ad info -->
                <div class="listing-highlight-banner">
                    <!-- Basic details -->
                    <div class="banner-meta-row">
                        <div class="banner-meta-item">
                            <p class="meta-label">Είδος Υπηρεσίας</p>
                            <p class="meta-value"><%= serviceLabel %></p>
                        </div>
                        <div class="banner-meta-item">
                            <p class="meta-label">Περιοχή</p>
                            <p class="meta-value"><%= location %></p>
                        </div>
                        <div class="banner-meta-item">
                            <p class="meta-label">Ημερομηνία</p>
                            <p class="meta-value" style="margin-top: 4px; line-height: 1.4;">
                                <span class="material-symbols-outlined" style="font-size: 1.15rem; vertical-align: middle; position: relative; top: -2px;">calendar_today</span>
                                <%= dateDisplay %>
                            </p>
                        </div>
                    </div>
                    <!-- Description -->
                    <div class="banner-description">
                        <strong>Περιγραφή Αγγελίας:</strong> <%= description %>
                    </div>
                </div>

                <!-- 3. Pet Info -->
                <h3 style="border-bottom: 2px solid var(--secondary-color); padding-bottom: 4px; margin-bottom: 12px;">Στοιχεία Κατοικιδίου</h3>

                <div class="details-row">
                    <div class="details-field">
                        <strong>Ηλικία:</strong>
                        <span><%= age %></span>
                    </div>
                    <div class="details-field">
                        <strong>Ράτσα:</strong>
                        <span><%= breed %></span>
                    </div>
                    <div class="details-field">
                        <strong>Μέγεθος:</strong>
                        <span><%= size %></span>
                    </div>
                </div>

                <div class="details-row">
                    <div class="details-field">
                        <strong>Εμβόλια:</strong>
                        <span><%= vaccines %></span>
                    </div>
                    <div class="details-field">
                        <strong>Στείρωση:</strong>
                        <span><%= neutered %></span>
                    </div>
                    <div class="details-field"></div>
                </div>

                <div class="details-notes" style="margin-top: 10px;">
                    <p><strong>Συμπεριφορά & Χαρακτήρας:</strong></p>
                    <p class="muted"><%= behavior %></p>
                </div>

                <div class="details-notes" style="margin-bottom: var(--spacing-lg);">
                    <p><strong>Ιδιαίτερες Ανάγκες:</strong></p>
                    <p class="muted"><%= specialNeeds %></p>
                </div>

                <!-- Owner Info -->
                <h3 style="border-bottom: 2px solid var(--secondary-color); padding-bottom: 4px; margin-bottom: 12px;">Στοιχεία Ιδιοκτήτη</h3>

                <div class="details-row">
                    <div class="details-field">
                        <strong>Όνομα:</strong>
                        <span><%= firstName %></span>
                    </div>
                    <div class="details-field">
                        <strong>Επώνυμο:</strong>
                        <span><%= lastName %></span>
                    </div>
                </div>

                <div class="details-row" style="margin-bottom: var(--spacing-lg);">
                    <div class="details-field">
                        <strong>Τηλέφωνο:</strong>
                        <span><%= phone %></span>
                    </div>
                    <div class="details-field">
                        <strong>Email:</strong>
                        <span><%= email %></span>
                    </div>
                </div>

                <!-- 6. Price and Booking -->
                <% if (!isOwnAd) { %>
                    <form action="../servlet/servlet.ApplicationServlet" method="post" style="border-top: 1px solid var(--secondary-color); padding-top: var(--spacing-md); display: flex; justify-content: flex-end; align-items: center; gap: var(--spacing-md); flex-wrap: wrap;">
                        <input type="hidden" name="ad_id" value="<%= adId %>">
                        <div style="display: flex; align-items: center; gap: 8px;">
                            <label for="price-offer" style="margin-bottom: 0;">Τιμή (€):</label>
                            <input type="number" id="price-offer" name="price_offer" placeholder="π.χ. 15" min="1" step="0.5" style="width: 110px; padding: 6px 10px; font-weight: bold; text-align: center;" required>
                        </div>

                        <button type="submit" class="btn btn-primary badge" style="padding: 10px 28px; font-size: 1rem; font-weight: bold;">
                            Ενδιαφέρομαι
                        </button>
                    </form>
                <% } else { %>
                    <div style="border-top: 1px solid var(--secondary-color); padding-top: var(--spacing-md); text-align: right;">
                        <span class="muted">Αυτή είναι δική σας αγγελία.</span>
                    </div>
                <% } %>

            </div>
        <% } %>
    </main>

    <!-- Footer -->
    <footer>
        &copy; 2026 PetBuddy
    </footer>

</body>
</html>