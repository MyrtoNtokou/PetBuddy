<!DOCTYPE html>
<html lang="el">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PetBuddy - Το Προφίλ μου</title>

    <!-- Font -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>

    <!-- CSS Variables -->
    <link rel="stylesheet" href="../css/base.css">
    <link rel="stylesheet" href="../css/components.css">
    <link rel="stylesheet" href="../css/style.css">

    <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Material+Symbols+Outlined:opsz,wght,FILL,GRAD@20..48,100..700,0..1,-50..200" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">    
    
    <style>
        .profile-page-container {
            max-width: 820px;
            margin: var(--spacing-lg) auto;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: var(--spacing-md);
        }

        @media (max-width: 768px) {
            .form-row {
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
            <a href="browse.jsp" class="nav-link">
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
            <a href="profile.jsp" class="profile-btn active" title="Λογαριασμός">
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
                <a href="login.jsp" class="logout-link">
                    <span class="material-symbols-outlined" style="font-size: 1.15rem;">logout</span>
                    <span>Αποσύνδεση</span>
                </a>
            </div>
        </div>
    </header>

    <div class="container profile-page-container">

        <h1 style="margin-bottom: 4px;">Διαχείριση Προφίλ</h1>
        <br>

        <div class="card">
            <form id="form-profile">
                
                <h3 style="margin-top: 0; margin-bottom: var(--spacing-sm); border-bottom: 2px solid var(--secondary-color); padding-bottom: 6px;">Προσωπικά Στοιχεία</h3>
                <div class="form-row">
                    <div class="form-group">
                        <label for="profile-firstname">Όνομα</label>
                        <input type="text" id="profile-firstname" required value="Νίκος">
                    </div>
                    <div class="form-group">
                        <label for="profile-lastname">Επώνυμο</label>
                        <input type="text" id="profile-lastname" required value="Παπαδόπουλος">
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="profile-username">Όνομα Χρήστη</label>
                        <input type="text" id="profile-username" value="nikos_p" disabled title="Το Username δεν μπορεί να αλλάξει">
                    </div>
                    <div class="form-group">
                        <label for="profile-phone">Τηλέφωνο</label>
                        <input type="tel" id="profile-phone" required value="6971234567">
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="profile-email">Email</label>
                        <input type="email" id="profile-email" required value="nikos.papadopoulos@email.com">
                    </div>
                    <div class="form-group">
                        <label for="profile-password">Περιοχή</label>
                        <input type="text" id="area" minlength="6" required value="Μαρούσι">
                    </div>
                </div>

               <!-- 3. Καταχωρημένα Κατοικίδια -->
                <div style="display: flex; justify-content: space-between; align-items: center; border-bottom: 2px solid var(--secondary-color); padding-bottom: 6px; margin-top: var(--spacing-lg); margin-bottom: var(--spacing-sm);">
                    <h3 style="margin: 0; color: var(--primary-color);">Τα Κατοικίδιά μου</h3>
                    <a href="#" class="profile-btn" title="Προσθήκη νέου κατοικιδίου" style="padding: 4px 8px; border: 1px solid var(--primary-color); color: var(--primary-color); text-decoration: none; display: inline-flex; align-items: center; justify-content: center; line-height: 1;">
                        <span class="material-symbols-outlined" style="font-size: 1.2rem;">add</span>
                    </a>
                </div>

                <!-- Κατοικίδιο 1: Μάξι / Ρεξ -->
                <div class="ad-highlight-banner">
                    <!-- Header με μικρή φωτογραφία και στοιχεία -->
                    <div style="display: flex; gap: var(--spacing-md); align-items: flex-start; margin-bottom: 8px;">
                        <img class="ad-fixed-photo" 
                            src="https://images.unsplash.com/photo-1543466835-00a7907e9de1?w=350&auto=format&fit=crop" 
                            alt="Ρεξ" 
                            style="width: 70px; height: 70px; border-radius: var(--radius-sm); object-fit: cover; flex-shrink: 0;">
                        
                        <div style="flex: 1;">
                            <div style="display: flex; justify-content: space-between; align-items: baseline; margin-bottom: 4px;">
                                <strong style="font-size: 1.15rem; color: var(--text-dark);">Ρεξ</strong>
                                <span class="muted" style="font-size: 0.85rem;">Σκύλος</span>
                            </div>
                            
                            <div class="form-row" style="font-size: 0.95rem;">
                                <div><strong>Ράτσα:</strong> Golden Retriever</div>
                                <div><strong>Ηλικία:</strong> 3 ετών</div>
                                <div><strong>Μέγεθος:</strong> Μεγάλο (28 kg)</div>
                                <div><strong>Στείρωση / Εμβόλια:</strong> Ναι / Πλήρως</div>
                            </div>
                        </div>
                    </div>

                    <hr style="border: 0; border-top: 1px dashed rgba(253, 105, 31, 0.25); margin: 8px 0;">

                    <!-- Συμπεριφορά & Ιδιαίτερες Ανάγκες -->
                    <div style="font-size: 0.95rem; margin-bottom: 4px;">
                        <p style="margin: 0 0 2px 0;"><strong>Συμπεριφορά & Χαρακτήρας:</strong></p>
                        <p class="muted" style="margin: 0; line-height: 1.4;">Κοινωνικός, εξοικειωμένος με παιδιά, δεν εμφανίζει επιθετικότητα σε άλλα ζώα.</p>
                    </div>

                    <div style="font-size: 0.95rem; margin-top: 6px;">
                        <p style="margin: 0 0 2px 0;"><strong>Ιδιαίτερες Ανάγκες:</strong></p>
                        <p class="muted" style="margin: 0; line-height: 1.4;">Καμία ιδιαίτερη ανάγκη ή φαρμακευτική αγωγή. Συνηθίζει να πίνει νερό αμέσως μετά το περπάτημα.</p>
                    </div>
                </div>

                <!-- Κατοικίδιο 2: Λούνα -->
                <div class="ad-highlight-banner">
                    <!-- Header με μικρή φωτογραφία και στοιχεία -->
                    <div style="display: flex; gap: var(--spacing-md); align-items: flex-start; margin-bottom: 8px;">
                        <img class="ad-fixed-photo" 
                            src="https://images.unsplash.com/photo-1514888286974-6c03e2ca1dba?w=350&auto=format&fit=crop" 
                            alt="Λούνα" 
                            style="width: 70px; height: 70px; border-radius: var(--radius-sm); object-fit: cover; flex-shrink: 0;">
                        
                        <div style="flex: 1;">
                            <div style="display: flex; justify-content: space-between; align-items: baseline; margin-bottom: 4px;">
                                <strong style="font-size: 1.15rem; color: var(--text-dark);">Λούνα</strong>
                                <span class="muted" style="font-size: 0.85rem;">Γάτα</span>
                            </div>
                            
                            <div class="form-row" style="font-size: 0.95rem;">
                                <div><strong>Ράτσα:</strong> Ημίαιμη</div>
                                <div><strong>Ηλικία:</strong> 1 έτους</div>
                                <div><strong>Μέγεθος:</strong> Μικρό (4 kg)</div>
                                <div><strong>Στείρωση / Εμβόλια:</strong> Ναι / Πλήρως</div>
                            </div>
                        </div>
                    </div>

                    <hr style="border: 0; border-top: 1px dashed rgba(253, 105, 31, 0.25); margin: 8px 0;">

                    <!-- Συμπεριφορά & Ιδιαίτερες Ανάγκες -->
                    <div style="font-size: 0.95rem; margin-bottom: 4px;">
                        <p style="margin: 0 0 2px 0;"><strong>Συμπεριφορά & Χαρακτήρας:</strong></p>
                        <p class="muted" style="margin: 0; line-height: 1.4;">Ήρεμη στο σπίτι, φιλική με ανθρώπους και ανεξάρτητη.</p>
                    </div>

    <div style="font-size: 0.95rem; margin-top: 6px;">
        <p style="margin: 0 0 2px 0;"><strong>Ιδιαίτερες Ανάγκες:</strong></p>
        <p class="muted" style="margin: 0; line-height: 1.4;">Φοβάται τους δυνατούς θορύβους (κεραυνοί, βεγγαλικά).</p>
    </div>
</div>

<!-- 4. Προφίλ Pet Sitter -->
<h3 style="margin-top: calc(var(--spacing-lg) * 1.5); margin-bottom: var(--spacing-sm); border-bottom: 2px solid var(--secondary-color); padding-bottom: 6px;">
    Στοιχεία Pet Sitter
</h3>


<label style="display: flex; align-items: center; justify-content: space-between; background-color: var(--secondary-color); border: 1.5px solid rgba(253, 105, 31, 0.35); border-radius: var(--radius-sm); padding: var(--spacing-sm) var(--spacing-md); margin-top: var(--spacing-md); margin-bottom: var(--spacing-lg); cursor: pointer;">
    <div style="display: flex; align-items: center; gap: 10px;">
        <span class="material-symbols-outlined" style="color: var(--primary-color); font-size: 1.4rem;">verified_user</span>
        <div>
            <span style="font-weight: bold; font-size: 1rem; color: var(--text-dark); display: block;">Ενεργοποίηση Προφίλ Pet Sitter</span>
            <span class="muted" style="font-size: 0.85rem; font-weight: normal;">Επιτρέψτε σε ιδιοκτήτες κατοικιδίων να σας βρίσκουν και να σας επιλέγουν</span>
        </div>
    </div>
    
    <input type="checkbox" id="is-sitter" checked style="width: 22px; height: 22px; accent-color: var(--primary-color); cursor: pointer;">
</label>

<div id="sitter-fields">
    <div class="form-row">
        <div class="form-group">
            <label for="profile-address">Περιοχή Παροχής Υπηρεσιών</label>
            <input type="text" id="profile-address" value="Μαρούσι, Αθήνα">
        </div>
        <div class="form-group">
            <label for="profile-exp">Έτη Εμπειρίας με Κατοικίδια</label>
            <input type="number" id="profile-exp" min="0" value="3">
        </div>
    </div>

    <div class="form-group">
        <label for="profile-bio">Σύντομο Βιογραφικό</label>
        <textarea id="profile-bio" rows="4">Μεγάλωσα με σκυλιά από μικρή ηλικία και έχω εμπειρία στη φιλοξενία μεσαίων και μεγάλων φυλών. Το διαμέρισμά μου έχει ασφαλές μπαλκόνι και βρίσκεται κοντά σε πάρκο.</textarea>
    </div>
</div>

                <!-- Action Buttons -->
                <div class="button-group" style="justify-content: flex-end; margin-top: var(--spacing-lg); margin-bottom: 0;">
                    <button type="button" class="btn" style="background-color: var(--secondary-color);">Ακύρωση</button>
                    <button type="submit" class="btn btn-primary">Αποθήκευση Αλλαγών</button>
                </div>
            </form>
        </div>
    </div>

    <footer>
        &copy; 2026 PetBuddy
    </footer>
</body>
</html>