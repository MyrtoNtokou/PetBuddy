<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="model.User, model.Ad, dao.AdDAO, java.util.List, java.util.ArrayList" %>
<%
    User currentUser = (User) session.getAttribute("user");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }

   List<Ad> ads = new ArrayList<Ad>();
    String dbError = null;
    try {
        AdDAO adDAO = new AdDAO();
        ads = adDAO.getOpenAds();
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

    <style>
       .listings-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: var(--spacing-md);
            margin-top: var(--spacing-md);
        }
        .listings-grid .card {
            margin-bottom: 0;
            padding: var(--spacing-md);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .listing-header-row {
            display: flex;
            gap: var(--spacing-md);
            align-items: flex-start;
        }
        .listing-photo {
            width: 110px;
            height: 110px;
            aspect-ratio: 1 / 1;
            object-fit: cover;
            border-radius: var(--radius-sm);
            flex-shrink: 0;
        }
        .listing-summary {
            flex: 1;
            min-width: 0;
        }
        .listing-summary h3 {
            margin: 0 0 4px 0;
            font-size: 1.15rem;
        }
        .listing-summary p {
            margin: 0 0 4px 0;
            font-size: 0.9rem;
            line-height: 1.35;
        }
        .listing-description {
            margin: var(--spacing-sm) 0 0 0;
            font-size: 0.9rem;
            line-height: 1.45;
        }
        @media (max-width: 768px) {
            .listings-grid {
                grid-template-columns: 1fr;
            }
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

            <a href="createAd.jsp" class="nav-link">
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
                <a href="profile.jsp">
                    <span class="material-symbols-outlined" style="font-size: 1.15rem;">person</span>
                    <span>Το προφίλ μου</span>
                </a>

                <div class="dropdown-divider"></div>

                <!-- 2. Logout -->
                <a href="logout.jsp" class="logout-link">
                    <span class="material-symbols-outlined" style="font-size: 1.15rem;">logout</span>
                    <span>Αποσύνδεση</span>
                </a>
            </div>
        </div>
    </header>

    <main class="container">
        <h1>Εύρεση Αγγελιών</h1>

        <!-- 1. Search Bar -->
        <div class="card">
            <form onsubmit="event.preventDefault(); applyFilters();">
                <div class="card-header">
                    <div class="form-group" style="margin-bottom: 0; flex: 2; padding-right: var(--spacing-sm);">
                        <label for="location">Περιοχή</label>
                        <input type="text" id="location" name="location" placeholder="Περιοχή (π.χ. Παγκράτι)" onkeyup="applyFilters()">
                    </div>

                    <div class="form-group" style="margin-bottom: 0; flex: 1; padding-right: var(--spacing-sm);">
                        <label for="date-from">Από</label>
                        <input type="date" id="date-from" name="date_from" onchange="applyFilters()">
                    </div>

                    <div class="form-group" style="margin-bottom: 0; flex: 1; padding-right: var(--spacing-sm);">
                        <label for="date-to">Έως</label>
                        <input type="date" id="date-to" name="date_to" onchange="applyFilters()">
                    </div>

                    <div style="align-self: flex-end;">
                        <button type="submit" class="btn btn-primary badge">
                            Αναζήτηση
                        </button>
                    </div>
                </div>
            </form>
        </div>

        <!-- 2. Filters -->
        <div class="button-group" style="margin-top: var(--spacing-sm); margin-bottom: var(--spacing-lg);">
            <button type="button" class="filter-chip" onclick="toggleServiceFilter('WALKING', 'Βόλτα', this)">
                Βόλτα
            </button>

            <button type="button" class="filter-chip" onclick="toggleServiceFilter('BOARDING', 'Φιλοξενία', this)">
                Φιλοξενία
            </button>

            <select class="filter-chip" id="pet-type" name="pet_type" onchange="applyFilters()">
                <option value="">Όλα τα κατοικίδια</option>
                <option value="dog">Σκύλος</option>
                <option value="cat">Γάτα</option>
                <option value="other">Άλλο</option>
            </select>
        </div>

        <!-- 3. Ads -->
        <h2>Αγγελίες Ιδιοκτητών</h2>

        <% if (dbError != null) { %>
            <div class="card" style="margin-bottom: var(--spacing-lg);">
                <p style="color: #b00020;"><%= dbError %></p>
            </div>
        <% } %>

        <div class="listings-grid">
            <% if (ads.isEmpty()) { %>
                <div class="card">
                    <p class="muted">Δεν υπάρχουν διαθέσιμες αγγελίες αυτή τη στιγμή.</p>
                </div>
            <% } else {
                for (Ad ad : ads) {
                    String breedLabel = (ad.getBreed() != null && !ad.getBreed().trim().isEmpty())
                            ? " (" + ad.getBreed() + ")" : "";
                    String petTypeLower = (ad.getPetType() != null) ? ad.getPetType().toLowerCase() : "";
                    String photo = (ad.getPhotoUrl() != null && !ad.getPhotoUrl().trim().isEmpty())
                            ? ad.getPhotoUrl()
                            : ("cat".equals(petTypeLower)
                                ? "https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?w=350&auto=format&fit=crop"
                                : "https://images.unsplash.com/photo-1543466835-00a7907e9de1?w=350&auto=format&fit=crop");
            %>
                <div class="card listing-card"
                     data-service="<%= ad.getServiceType() %>"
                     data-pet="<%= petTypeLower %>"
                     data-location="<%= ad.getLocation() %>"
                     data-start="<%= ad.getStartDate() != null ? ad.getStartDate().toString() : "" %>"
                     data-end="<%= ad.getEndDate() != null ? ad.getEndDate().toString() : "" %>">
                    <div>
                        <div class="listing-header-row">
                            <img class="listing-photo" src="<%= photo %>" alt="<%= ad.getPetName() %>">
                            <div class="listing-summary">
                                <h3><%= ad.getPetName() %><%= breedLabel %></h3>
                                <p class="muted"><strong><%= ad.getServiceLabel() %></strong> • <%= ad.getLocation() %></p>
                                <p class="muted"><span class="material-symbols-outlined" style="font-size: 1.2rem; vertical-align: middle; position: relative; top: -2px;">calendar_today</span><strong> <%= ad.getFormattedDates() %></strong></p>
                            </div>
                        </div>
                        <p class="listing-description"><%= ad.getDescription() != null ? ad.getDescription() : "" %></p>
                    </div>
                    <div class="button-group" style="margin-top: var(--spacing-sm); margin-bottom: 0; justify-content: flex-end;">
                        <a href="selectedAd.jsp?id=<%= ad.getAdId() %>" target="_blank" class="profile-btn" title="Προβολή λεπτομερειών" style="padding: 6px 10px;">
                            <span class="material-symbols-outlined">arrow_forward</span>
                        </a>
                    </div>
                </div>
            <%  }
            } %>
        </div>

    </main>

    <footer class="footer" style="text-align:center; padding:18px;">
        <p>PetBuddy &copy; 2026 — Πλατφόρμα Φροντίδας & Φιλοξενίας Κατοικιδίων</p>
    </footer>

    <script>
        let activeService = "";

        function toggleServiceFilter(serviceCode, label, btn) {
            if (activeService === serviceCode) {
                activeService = "";
                btn.classList.remove("active");
                btn.innerHTML = label;
            } else {
                document.querySelectorAll(".button-group button.filter-chip").forEach(b => {
                    b.classList.remove("active");
                    b.innerHTML = b.innerHTML.replace(" ×", "");
                });
                activeService = serviceCode;
                btn.classList.add("active");
                btn.innerHTML = label + " &times;";
            }
            applyFilters();
        }

        function applyFilters() {
            const locQuery = document.getElementById("location").value.toLowerCase().trim();
            const petQuery = document.getElementById("pet-type").value.toLowerCase();
            const dateFrom = document.getElementById("date-from").value;
            const dateTo = document.getElementById("date-to").value;
            const cards = document.querySelectorAll(".listing-card");

            cards.forEach(card => {
                const cardLoc = (card.getAttribute("data-location") || "").toLowerCase();
                const cardService = card.getAttribute("data-service") || "";
                const cardPet = (card.getAttribute("data-pet") || "").toLowerCase();
                const cardStart = card.getAttribute("data-start") || "";
                const cardEnd = card.getAttribute("data-end") || "";

                const matchLoc = !locQuery || cardLoc.includes(locQuery);
                const matchService = !activeService || cardService === activeService;
                const matchPet = !petQuery || cardPet.includes(petQuery);
                const matchFrom = !dateFrom || !cardEnd || cardEnd >= dateFrom;
                const matchTo = !dateTo || !cardStart || cardStart <= dateTo;

                card.style.display = (matchLoc && matchService && matchPet && matchFrom && matchTo) ? "" : "none";
            });
        }
    </script>

    </body>
</html>