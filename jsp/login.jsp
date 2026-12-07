<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="el">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PetBuddy - Σύνδεση & Εγγραφή</title>

    <!-- Font -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <!-- CSS Variables & Components -->
    <link rel="stylesheet" href="../css/base.css">
    <link rel="stylesheet" href="../css/components.css">
    <link rel="stylesheet" href="../css/style.css">

    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">    

    <style>
        .auth-layout {
            display: grid;
            grid-template-columns: 1fr 1.3fr;
            gap: var(--spacing-lg);
            margin-top: var(--spacing-lg);
            align-items: start;
        }

        .brand-card {
            background-color: var(--primary-color);
            color: var(--white);
            padding: var(--spacing-lg);
            border-radius: var(--radius-md);
            box-shadow: var(--box-shadow);
        }

        .brand-card h2, .brand-card h3 {
            color: var(--white);
            margin-top: 0;
        }

        .feature-box {
            background-color: rgba(255, 255, 255, 0.18);
            padding: var(--spacing-sm) var(--spacing-md);
            border-radius: var(--radius-sm);
            margin-bottom: var(--spacing-sm);
            font-weight: bold;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: var(--spacing-md);
        }

        .alert-msg {
            padding: 10px 14px;
            border-radius: var(--radius-sm);
            margin-bottom: var(--spacing-md);
            font-weight: 500;
        }

        .alert-error {
            background-color: #fdecea;
            color: #b71c1c;
            border: 1px solid #f5c6cb;
        }

        .alert-success {
            background-color: #e8f5e9;
            color: #1b5e20;
            border: 1px solid #c3e6cb;
        }

        /* Radio buttons to be able to change tabs */
        .tab-radio {
            display: none;
        }

        .tab-controls {
            display: flex;
            gap: var(--spacing-sm);
            margin-bottom: var(--spacing-md);
        }

        .tab-label {
            flex: 1;
            text-align: center;
            padding: var(--spacing-sm) var(--spacing-md);
            border-radius: var(--radius-md);
            font-size: 1rem;
            cursor: pointer;
            background-color: var(--secondary-color);
            color: var(--text-dark);
            transition: all 0.2s ease;
            user-select: none;
        }

        #pane-login, #pane-signup {
            display: none;
        }

        #radio-login:checked ~ .tab-controls label[for="radio-login"] {
            background-color: var(--primary-color);
            color: var(--white);
            font-weight: bold;
        }
        #radio-login:checked ~ #pane-login {
            display: block;
        }

        #radio-signup:checked ~ .tab-controls label[for="radio-signup"] {
            background-color: var(--primary-color);
            color: var(--white);
            font-weight: bold;
        }
        #radio-signup:checked ~ #pane-signup {
            display: block;
        }

        @media (max-width: 768px) {
            .auth-layout, .form-row {
                grid-template-columns: 1fr;
            }
        }
    </style>
</head>
<body>

    <!-- Header -->
    <header>
        <a href="browse.jsp" class="logo">
            <span class="material-symbols-outlined">pets</span>
            <span>PetBuddy</span>
        </a>
    </header>

    <div class="container" style="max-width: 1000px; margin-bottom: var(--spacing-lg);">
        <div class="auth-layout">

            <!-- Left card: PetBuddy details -->
            <div class="brand-card">
                <h2>PetBuddy</h2>
                <p><strong>Ο καλύτερός σου φίλος, στα πιο έμπιστα χέρια.</strong></p>
                <p>Με έναν ενιαίο λογαριασμό μπορείς να δημοσιεύσεις αγγελίες για <strong>φιλοξενία</strong> ή <strong>βόλτα</strong> του κατοικιδίου σου, αλλά και να εκδηλώσεις ενδιαφέρον ως φροντιστής (Pet Sitter) σε αγγελίες άλλων μελών!</p>

                <div class="feature-box">🏠 Δημοσίευση & Αναζήτηση Φιλοξενίας</div>
                <div class="feature-box">🦮 Δημοσίευση & Αναζήτηση Βόλτας</div>

                <hr style="border: 0; border-top: 1px solid rgba(255,255,255,0.3); margin: var(--spacing-md) 0;">
                <p style="font-size: 0.9rem; margin: 0;">🛡️ Ασφαλής Κοινότητα Κατοικιδίων</p>
            </div>

            <!-- Right card -->
            <div class="card">

                <% 
                    String errorMessage = (String) request.getAttribute("errorMessage");
                    String errorParam = request.getParameter("error");
                    String registeredParam = request.getParameter("registered");
                    boolean openSignup = (errorMessage != null);
                %>

                <% if (errorMessage != null) { %>
                    <div class="alert-msg alert-error"><%= errorMessage %></div>
                <% } else if ("1".equals(errorParam)) { %>
                    <div class="alert-msg alert-error">Λάθος όνομα χρήστη ή κωδικός πρόσβασης.</div>
                <% } else if ("1".equals(registeredParam)) { %>
                    <div class="alert-msg alert-success">Η εγγραφή ολοκληρώθηκε! Μπορείς τώρα να συνδεθείς.</div>
                <% } %>
                
                <!-- 1. Hidden radio buttons -->
                <input type="radio" name="auth_tab" id="radio-login" class="tab-radio" <%= !openSignup ? "checked" : "" %>>
                <input type="radio" name="auth_tab" id="radio-signup" class="tab-radio" <%= openSignup ? "checked" : "" %>>

                <!-- 2. Κουμπιά (Labels) -->
                <div class="tab-controls">
                    <label for="radio-login" class="tab-label">Σύνδεση</label>
                    <label for="radio-signup" class="tab-label">Εγγραφή</label>
                </div>

                <!-- 3. Περιεχόμενο Σύνδεσης -->
                <div id="pane-login">
                    <h3 style="color: var(--primary-color); margin-top: 0;">Καλώς ήρθες ξανά!</h3>
                    <p class="muted">Συμπλήρωσε το όνομα χρήστη και τον κωδικό σου για είσοδο.</p>

                    <form action="<%= request.getContextPath() %>/servlet/servlet.loginHandlerServlet" method="post">
                        <input type="hidden" name="action" value="login">

                        <div class="form-group">
                            <label for="login-username">Όνομα Χρήστη</label>
                            <input type="text" id="login-username" name="username" placeholder="π.χ. nikos_p" required>
                        </div>

                        <div class="form-group">
                            <label for="login-password">Κωδικός Πρόσβασης</label>
                            <input type="password" id="login-password" name="password" required>
                        </div>

                        <div class="button-group" style="margin-top: var(--spacing-md); margin-bottom: 0;">
                            <button type="submit" class="btn btn-primary" style="width: 100%; font-weight: bold;">
                                Είσοδος στην Εφαρμογή
                            </button>
                        </div>
                    </form>
                </div>

                <!-- 4. Περιεχόμενο Εγγραφής -->
                <div id="pane-signup">
                    <h3 style="color: var(--primary-color); margin-top: 0;">Δημιουργία Λογαριασμού</h3>
                    <p class="muted">Συμπλήρωσε τα στοιχεία σου για να γίνεις μέλος του PetBuddy.</p>

                    <form action="<%= request.getContextPath() %>/servlet/servlet.loginHandlerServlet" method="post">
                        <input type="hidden" name="action" value="register">

                        <div class="form-row">
                            <div class="form-group">
                                <label for="signup-firstname">Όνομα</label>
                                <input type="text" id="signup-firstname" name="firstName" placeholder="π.χ. Νίκος" required>
                            </div>
                            <div class="form-group">
                                <label for="signup-lastname">Επώνυμο</label>
                                <input type="text" id="signup-lastname" name="lastName" placeholder="π.χ. Παπαδόπουλος" required>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label for="signup-username">Όνομα Χρήστη</label>
                                <input type="text" id="signup-username" name="username" placeholder="π.χ. nikos_p" required>
                            </div>
                            <div class="form-group">
                                <label for="signup-phone">Τηλέφωνο</label>
                                <input type="tel" id="signup-phone" name="phone" placeholder="π.χ. 6971234567" required>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label for="signup-email">Email</label>
                                <input type="email" id="signup-email" name="email" placeholder="nikos@example.gr" required>
                            </div>
                            <div class="form-group">
                                <label for="signup-area">Περιοχή / Διεύθυνση</label>
                                <input type="text" id="signup-area" name="address" placeholder="π.χ. Παγκράτι, Αθήνα" required>
                            </div>
                        </div>

                        <div class="form-row">
                            <div class="form-group">
                                <label for="signup-service-area">Περιοχή Εξυπηρέτησης (Sitter)</label>
                                <input type="text" id="signup-service-area" name="areaOfService" placeholder="π.χ. Κέντρο Αθήνας">
                            </div>
                            <div class="form-group">
                                <label for="signup-experience">Χρόνια Εμπειρίας</label>
                                <input type="number" step="0.5" min="0" id="signup-experience" name="experience" value="0">
                            </div>
                        </div>

                        <div class="form-group">
                            <select name="sitterProfile">
                                <option value="0">Όχι, αναζητώ μόνο φροντίδα (Ιδιοκτήτης)</option>
                                <option value="1">Ναι, θέλω να προσφέρω υπηρεσίες Pet Sitter</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label for="signup-bio">Βιογραφικό</label>
                            <textarea id="signup-bio" name="bio" rows="2" placeholder="Πες μας λίγα λόγια για σένα..."></textarea>
                        </div>

                        <div class="form-group">
                            <label for="signup-password">Κωδικός Πρόσβασης</label>
                            <input type="password" id="signup-password" name="password" placeholder="Τουλάχιστον 6 χαρακτήρες" required>
                        </div>

                        <div class="button-group" style="margin-top: var(--spacing-md); margin-bottom: 0;">
                            <button type="submit" class="btn btn-primary" style="width: 100%; font-weight: bold;">
                                Ολοκλήρωση Εγγραφής
                            </button>
                        </div>
                    </form>
                </div>

            </div>
        </div>
    </div>

    <footer>
        &copy; 2026 PetBuddy
    </footer>

</body>
</html>