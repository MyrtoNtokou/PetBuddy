<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List, java.time.LocalDate, model.User, model.Pet" %>

<%
    User currentUser = (User) session.getAttribute("user");
    if (currentUser == null) {
        response.sendRedirect(request.getContextPath() + "/PetBuddy/jsp/login.jsp");
        return;
    }

    if (request.getAttribute("userPets") == null && request.getAttribute("errorMessage") == null) {
        response.sendRedirect(request.getContextPath() + "/servlet/AdServlet");
        return;
    }

    List<Pet> userPets = (List<Pet>) request.getAttribute("userPets");
    boolean hasPets = (userPets != null && !userPets.isEmpty());

    String defaultLocation = (String) request.getAttribute("defaultLocation");
    if (defaultLocation == null) {
        defaultLocation = (currentUser.getAddress() != null) ? currentUser.getAddress() : "";
    }

    String successMessage = (String) request.getAttribute("successMessage");
    String errorMessage = (String) request.getAttribute("errorMessage");

    String selectedPetId = (String) request.getAttribute("selectedPetId");
    String selectedServiceType = (String) request.getAttribute("selectedServiceType");
    if (selectedServiceType == null) selectedServiceType = "WALKING";

    String prevTitle = (String) request.getAttribute("prevTitle");
    String prevLocation = (String) request.getAttribute("prevLocation");
    String locationValue = (prevLocation != null) ? prevLocation : defaultLocation;

    String todayStr = LocalDate.now().toString();
    String prevWalkDate = (String) request.getAttribute("prevWalkDate");
    String prevWalkTime = (String) request.getAttribute("prevWalkTime");
    String prevStartDate = (String) request.getAttribute("prevStartDate");
    String prevEndDate = (String) request.getAttribute("prevEndDate");
    String prevNotes = (String) request.getAttribute("prevNotes");
%>
<!DOCTYPE html>
<html lang="el">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PetBuddy - Δημιουργία Αγγελίας</title>

    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <!-- CSS Variables & Components -->
    <link rel="stylesheet" href="<%= request.getContextPath() %>/PetBuddy/css/base.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/PetBuddy/css/components.css">
    <link rel="stylesheet" href="<%= request.getContextPath() %>/PetBuddy/css/style.css">

    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
    
    <style>
        .alert-box {
            padding: 12px 16px;
            border-radius: 8px;
            margin-bottom: 18px;
            font-weight: 500;
        }
        .alert-success {
            background-color: #e6f4ea;
            color: #1e7e34;
            border: 1px solid #b7dfbf;
        }
        .alert-error {
            background-color: #fce8e6;
            color: #c5221f;
            border: 1px solid #f5c2c0;
        }
        .date-row {
            display: flex;
            gap: 16px;
            flex-wrap: wrap;
        }
        .date-row .form-group {
            flex: 1;
            min-width: 200px;
        }

        #adForm select,
        #adForm input[type="text"],
        #adForm input[type="date"],
        #adForm input[type="time"],
        #adForm textarea {
            width: 100%;
            box-sizing: border-box;
            font-family: inherit;
            font-size: 0.95rem;
            padding: 10px 14px;
            border-radius: 8px;
        }

        #adForm select,
        #adForm input[type="text"],
        #adForm input[type="date"],
        #adForm input[type="time"] {
            height: 44px;
        }

        .no-pets-hint {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            min-height: 44px;
            box-sizing: border-box;
            padding: 10px 14px;
            border-radius: 8px;
            background-color: #fff4eb;
            border: 1px solid #f5cbb0;
            color: #9a4712;
            font-size: 0.92rem;
            margin-top: 6px;
        }

        .no-pets-hint a {
            color: #c25614;
            text-decoration: underline;
            text-underline-offset: 3px;
            font-weight: 600;
            white-space: nowrap;
            transition: opacity 0.15s ease;
        }

        .no-pets-hint a:hover {
            opacity: 0.8;
        }
    </style>
</head>
<body>
    <header>
        <a href="<%= request.getContextPath() %>/PetBuddy/jsp/browse.jsp" class="logo">
            <span class="material-symbols-outlined">pets</span>
            <span>PetBuddy</span>
        </a>

        <nav>
            <a href="<%= request.getContextPath() %>/PetBuddy/jsp/browse.jsp" class="nav-link">
                <span class="material-symbols-outlined">search</span>
                <span>Αγγελίες</span>
            </a>

            <a href="<%= request.getContextPath() %>/servlet/AdServlet" class="nav-link active">
                <span class="material-symbols-outlined">add_circle</span>
                <span>Νέα Αγγελία</span>
            </a>

            <a href="<%= request.getContextPath() %>/PetBuddy/jsp/applications.jsp" class="nav-link">
                <span class="material-symbols-outlined">mail</span>
                <span>Inbox</span>
            </a>
        </nav>

        <div class="profile-container">
            <a href="<%= request.getContextPath() %>/PetBuddy/jsp/profile.jsp" class="profile-btn" title="Λογαριασμός">
                <span class="material-symbols-outlined">account_circle</span>
            </a>

            <div class="profile-dropdown">
                <a href="<%= request.getContextPath() %>/PetBuddy/jsp/profile.jsp">
                    <span class="material-symbols-outlined" style="font-size: 1.15rem;">person</span>
                    <span>Το προφίλ μου</span>
                </a>

                <div class="dropdown-divider"></div>

                <a href="<%= request.getContextPath() %>/PetBuddy/jsp/login.jsp" class="logout-link">
                    <span class="material-symbols-outlined" style="font-size: 1.15rem;">logout</span>
                    <span>Αποσύνδεση</span>
                </a>
            </div>
        </div>
    </header>

    <main class="container">
        <h1>Δημιουργία Νέας Αγγελίας</h1>

        <div class="card">
            <% if (successMessage != null) { %>
                <div class="alert-box alert-success"><%= successMessage %></div>
            <% } %>
            <% if (errorMessage != null) { %>
                <div class="alert-box alert-error" id="serverErrorBox"><%= errorMessage %></div>
            <% } %>
            <div class="alert-box alert-error" id="clientErrorBox" style="display: none;"></div>

            <form id="adForm" action="<%= request.getContextPath() %>/servlet/AdServlet" method="POST" novalidate>

                <!-- 1. Επιλογή Κατοικιδίου -->
                <div class="form-group">
                    <label for="dogSelect"><strong>Επιλογή Κατοικιδίου</strong></label>
                    <% if (hasPets) { %>
                        <select id="dogSelect" name="petId" required>
                            <option value="">-- Επιλέξτε το κατοικίδιό σας --</option>
                            <% for (Pet pet : userPets) {
                                String pId = String.valueOf(pet.getPetId());
                                String pBreed = (pet.getBreed() != null && !pet.getBreed().isEmpty()) ? pet.getBreed() : pet.getType();
                                String selectedAttr = pId.equals(selectedPetId) ? "selected" : "";
                            %>
                                <option value="<%= pId %>" <%= selectedAttr %>>
                                    <%= pet.getName() %> (<%= pBreed %>, <%= pet.getAge() %> ετών)
                                </option>
                            <% } %>
                        </select>
                        <% } else { %>
                        <div class="no-pets-hint">
                            <span>Δεν βρέθηκαν καταχωρημένα κατοικίδια.</span>
                            <a href="<%= request.getContextPath() %>/PetBuddy/jsp/profile.jsp">+ Προσθήκη</a>
                        </div>
                    <% } %>
                </div>

                <!-- 2. Τύπος Υπηρεσίας -->
                <div class="form-group">
                    <label for="serviceType"><strong>Τύπος Υπηρεσίας</strong></label>
                    <select id="serviceType" name="serviceType" required>
                        <option value="WALKING" <%= "WALKING".equals(selectedServiceType) ? "selected" : "" %>>Βόλτα</option>
                        <option value="BOARDING" <%= "BOARDING".equals(selectedServiceType) ? "selected" : "" %>>Φιλοξενία</option>
                    </select>
                </div>

                <!-- 3. Τίτλος Αγγελίας -->
                <div class="form-group">
                    <label for="adTitle"><strong>Τίτλος Αγγελίας</strong></label>
                    <input type="text" id="adTitle" name="adTitle" maxlength="120"
                           placeholder="π.χ. Απογευματινή βόλτα στο πάρκο"
                           value="<%= prevTitle != null ? prevTitle : "" %>" required>
                </div>

                <!-- 4. Περιοχή -->
                <div class="form-group">
                    <label for="cityArea"><strong>Περιοχή</strong></label>
                    <input type="text" id="cityArea" name="location" maxlength="100"
                           placeholder="π.χ. Κολωνάκι, Αθήνα"
                           value="<%= locationValue %>" required>
                </div>

                <!-- 5α. Πεδία για ΒΟΛΤΑ -->
                <div id="walkingFields" class="date-row">
                    <div class="form-group">
                        <label for="walkDate"><strong>Ημερομηνία Βόλτας</strong></label>
                        <input type="date" id="walkDate" name="walkDate" min="<%= todayStr %>"
                               value="<%= prevWalkDate != null ? prevWalkDate : "" %>">
                    </div>
                    <div class="form-group">
                        <label for="walkTime"><strong>Ώρα Βόλτας</strong></label>
                        <input type="time" id="walkTime" name="walkTime"
                               value="<%= prevWalkTime != null ? prevWalkTime : "" %>">
                    </div>
                </div>

                <!-- 5β. Πεδία για ΦΙΛΟΞΕΝΙΑ -->
                <div id="boardingFields" class="date-row" style="display: none;">
                    <div class="form-group">
                        <label for="startDate"><strong>Από Ημερομηνία</strong></label>
                        <input type="date" id="startDate" name="startDate" min="<%= todayStr %>"
                               value="<%= prevStartDate != null ? prevStartDate : "" %>">
                    </div>
                    <div class="form-group">
                        <label for="endDate"><strong>Έως Ημερομηνία</strong></label>
                        <input type="date" id="endDate" name="endDate" min="<%= todayStr %>"
                               value="<%= prevEndDate != null ? prevEndDate : "" %>">
                    </div>
                </div>

                <!-- 6. Περιγραφή -->
                <div class="form-group">
                    <label for="notes"><strong>Περιγραφή</strong></label>
                    <textarea id="notes" name="notes" rows="4"
                              placeholder="Ειδικές ανάγκες, χαρακτήρας κατοικιδίου, λεπτομέρειες..."><%= prevNotes != null ? prevNotes : "" %></textarea>
                </div>

                <div class="button-group" style="justify-content: flex-end; margin-top: var(--spacing-lg); margin-bottom: 0;">
                    <button type="submit" class="btn btn-primary"
                            style="padding: 10px 24px; font-weight: bold; cursor: pointer;"
                            <%= !hasPets ? "disabled" : "" %>>
                        Δημοσίευση Αγγελίας
                    </button>
                </div>
            </form>
        </div>
    </main>

    <footer>
        &copy; 2026 PetBuddy
    </footer>

    <script>
        const serviceTypeSelect = document.getElementById("serviceType");
        const walkingFields = document.getElementById("walkingFields");
        const boardingFields = document.getElementById("boardingFields");
        const walkDateInput = document.getElementById("walkDate");
        const walkTimeInput = document.getElementById("walkTime");
        const startDateInput = document.getElementById("startDate");
        const endDateInput = document.getElementById("endDate");
        const adForm = document.getElementById("adForm");
        const clientErrorBox = document.getElementById("clientErrorBox");

        function toggleDateFields() {
            if (serviceTypeSelect.value === "WALKING") {
                walkingFields.style.display = "flex";
                boardingFields.style.display = "none";
                walkDateInput.required = true;
                walkTimeInput.required = true;
                startDateInput.required = false;
                endDateInput.required = false;
            } else {
                walkingFields.style.display = "none";
                boardingFields.style.display = "flex";
                walkDateInput.required = false;
                walkTimeInput.required = false;
                startDateInput.required = true;
                endDateInput.required = true;
            }
        }

        startDateInput.addEventListener("change", function () {
            if (startDateInput.value) {
                endDateInput.min = startDateInput.value;
                if (endDateInput.value && endDateInput.value < startDateInput.value) {
                    endDateInput.value = startDateInput.value;
                }
            }
        });

        serviceTypeSelect.addEventListener("change", toggleDateFields);
        toggleDateFields();

        function showError(msg) {
            clientErrorBox.textContent = msg;
            clientErrorBox.style.display = "block";
            clientErrorBox.scrollIntoView({ behavior: "smooth", block: "center" });
        }

        adForm.addEventListener("submit", function (e) {
            clientErrorBox.style.display = "none";

            const dogSelect = document.getElementById("dogSelect");
            if (!dogSelect || !dogSelect.value) {
                e.preventDefault();
                showError("Παρακαλώ επιλέξτε ένα κατοικίδιο.");
                return;
            }

            const title = document.getElementById("adTitle").value.trim();
            if (!title) {
                e.preventDefault();
                showError("Παρακαλώ συμπληρώστε τον τίτλο της αγγελίας.");
                return;
            }

            const location = document.getElementById("cityArea").value.trim();
            if (!location) {
                e.preventDefault();
                showError("Παρακαλώ συμπληρώστε την περιοχή.");
                return;
            }

            const today = new Date().toISOString().split("T")[0];

            if (serviceTypeSelect.value === "WALKING") {
                if (!walkDateInput.value) {
                    e.preventDefault();
                    showError("Παρακαλώ επιλέξτε ημερομηνία βόλτας.");
                    return;
                }
                if (walkDateInput.value < today) {
                    e.preventDefault();
                    showError("Δεν μπορείτε να επιλέξετε παλαιότερη ημερομηνία.");
                    return;
                }
                if (!walkTimeInput.value) {
                    e.preventDefault();
                    showError("Παρακαλώ επιλέξτε ώρα βόλτας.");
                    return;
                }
            } else {
                if (!startDateInput.value || !endDateInput.value) {
                    e.preventDefault();
                    showError("Παρακαλώ συμπληρώστε ημερομηνία έναρξης και λήξης φιλοξενίας.");
                    return;
                }
                if (startDateInput.value < today) {
                    e.preventDefault();
                    showError("Η ημερομηνία έναρξης δεν μπορεί να είναι παλαιότερη από τη σημερινή.");
                    return;
                }
                if (endDateInput.value < startDateInput.value) {
                    e.preventDefault();
                    showError("Η ημερομηνία λήξης δεν μπορεί να είναι πριν την ημερομηνία έναρξης.");
                    return;
                }
            }
        });
    </script>
</body>
</html>