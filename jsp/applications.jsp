<!DOCTYPE html>
<html lang="el">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PetBuddy - Inbox</title>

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
        /* CSS for tabs */
        .inbox-tab-radio {
            display: none;
        }

        .inbox-nav-controls {
            display: flex;
            gap: var(--spacing-lg);
            margin-top: var(--spacing-md);
            margin-bottom: var(--spacing-lg);
            border-bottom: 2px solid var(--secondary-color);
        }

        .inbox-tab-label {
            padding: var(--spacing-sm) 4px;
            font-size: 1.05rem;
            font-weight: 500;
            cursor: pointer;
            color: var(--text-muted);
            background: transparent;
            border-bottom: 3px solid transparent;
            margin-bottom: -2px; /* Εφάπτεται πάνω στη γραμμή του border-bottom */
            transition: color 0.2s ease, border-color 0.2s ease;
            user-select: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .inbox-tab-label:hover {
            color: var(--primary-color);
        }

        #panel-owner-ads, #panel-sitter-applications {
            display: none;
        }

        /* Pet owner tab - active */
        #tab-owner:checked ~ .inbox-nav-controls label[for="tab-owner"] {
            color: var(--primary-color);
            border-bottom-color: var(--primary-color);
            font-weight: bold;
        }
        #tab-owner:checked ~ #panel-owner-ads {
            display: block;
        }

        /* Pet sitter tab - active */
        #tab-sitter:checked ~ .inbox-nav-controls label[for="tab-sitter"] {
            color: var(--primary-color);
            border-bottom-color: var(--primary-color);
            font-weight: bold;
        }
        #tab-sitter:checked ~ #panel-sitter-applications {
            display: block;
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

        <nav>
            <a href="browse.jsp" class="nav-link">
                <span class="material-symbols-outlined">search</span>
                <span>Αγγελίες</span>
            </a>

            <a href="createAd.jsp" class="nav-link">
                <span class="material-symbols-outlined">add_circle</span>
                <span>Νέα Αγγελία</span>
            </a>

            <a href="applications.jsp" class="nav-link active">
                <span class="material-symbols-outlined">mail</span>
                <span>Inbox</span>
            </a>
        </nav>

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

                <a href="login.jsp" class="logout-link">
                    <span class="material-symbols-outlined" style="font-size: 1.15rem;">logout</span>
                    <span>Αποσύνδεση</span>
                </a>
            </div>
        </div>
    </header>

    <main class="container">
        <h1 style="margin-bottom: 4px;">Inbox</h1>

        <!-- CSS Radio Selectors -->
        <input type="radio" name="inbox_role_tab" id="tab-owner" class="inbox-tab-radio" checked>
        <input type="radio" name="inbox_role_tab" id="tab-sitter" class="inbox-tab-radio">

        <div class="inbox-nav-controls">
            <label for="tab-owner" class="inbox-tab-label">
                <span class="material-symbols-outlined" style="font-size: 1.25rem;">pets</span>
                <span>Οι Αγγελίες μου (Ιδιοκτήτης)</span>
            </label>
            <label for="tab-sitter" class="inbox-tab-label">
                <span class="material-symbols-outlined" style="font-size: 1.25rem;">assignment</span>
                <span>Οι Αιτήσεις μου (Pet Sitter)</span>
            </label>
        </div>

        <!-- Pet Owner view - my ads -->
        <div id="panel-owner-ads">

            <!-- Ad 1 - open -->
            <div class="card">
                <div style="display: flex; justify-content: space-between; align-items: center;">
                    <div>
                        <h3 style="margin: 0 0 8px 0;">Απογευματινή βόλτα στο πάρκο</h3>
                        <span class="muted">📍 Περιοχή: <strong>Μαρούσι, Αθήνα</strong></span>
                    </div>
                    <div>
                        <span class="badge badge-pending">Open</span>
                    </div>
                </div>

                <hr style="border: 0; border-top: 1px solid var(--secondary-color); margin: var(--spacing-md) 0;">

                <p><strong>Κατοικίδιο:</strong> Ρεξ (Golden Retriever) | <strong>Υπηρεσία:</strong> Βόλτα | <strong>Ημ/νία:</strong> 14/11/2026 | <strong> Ώρα:</strong> 17:30 - 18:30</p>

                <h4 style="margin-top: var(--spacing-md); margin-bottom: var(--spacing-sm);">Pet Sitters που εκδήλωσαν ενδιαφέρον:</h4>
                <table>
                    <thead>
                        <tr>
                            <th>Pet Sitter</th>
                            <th>Εμπειρία</th>
                            <th>Τιμή</th>
                            <th>Σύντομο Βιογραφικό</th>
                            <th>Ενέργεια</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><strong>Μαρία Παπαδοπούλου</strong></td>
                            <td>3 έτη</td>
                            <td><strong>15€</strong></td>
                            <td>Αγαπώ όλα τα κατοικίδια και είμαι πολύ εξοικειωμένη με μεγάλα σκυλιά.</td>
                            <td>
                                <div class="button-group" style="justify-content: center; margin: 0; gap: 6px;">
                                    <button type="button" class="btn btn-accept" style="padding: 6px 12px; font-size: 0.85rem;" title="Αποδοχή">
                                        <i class="bi bi-check-lg"></i>
                                    </button>
                                    <button type="button" class="btn btn-danger" style="padding: 6px 12px; font-size: 0.85rem;" title="Απόρριψη">
                                        <i class="bi bi-x-lg"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>Νίκος Γεωργίου</strong></td>
                            <td>2 έτη</td>
                            <td><strong>20€</strong></td>
                            <td>Έχω μεγάλη εμπειρία με Golden Retriever.</td>
                            <td>
                                <div class="button-group" style="justify-content: center; margin: 0; gap: 6px;">
                                    <button type="button" class="btn btn-accept" style="padding: 6px 12px; font-size: 0.85rem;" title="Αποδοχή">
                                        <i class="bi bi-check-lg"></i>
                                    </button>
                                    <button type="button" class="btn btn-danger" style="padding: 6px 12px; font-size: 0.85rem;" title="Απόρριψη">
                                        <i class="bi bi-x-lg"></i>
                                    </button>
                                </div>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <!-- Ad 2 - closed -->
            <div class="card">
                <div style="display: flex; justify-content: space-between; align-items: center;">
                    <div>
                        <h3 style="margin: 0 0 8px 0;">Φιλοξενία Σαββατοκύριακου</h3>
                        <span class="muted">📍 Περιοχή: <strong>Μαρούσι, Αθήνα</strong></span>
                    </div>
                    <div>
                        <span class="badge badge-danger">Closed</span>
                    </div>
                </div>

                <hr style="border: 0; border-top: 1px solid var(--secondary-color); margin: var(--spacing-md) 0;">

                <p><strong>Κατοικίδιο:</strong> Λούνα (Ημίαιμο) | <strong>Υπηρεσία:</strong> Φιλοξενία | <strong>Ημ/νία:</strong> 24/10/2026 έως 26/10/2026</p>

                <h4 style="margin-top: var(--spacing-md); margin-bottom: var(--spacing-sm);">Επιλεγμένος Pet Sitter:</h4>
                <table>
                    <thead>
                        <tr>
                            <th>Pet Sitter</th>
                            <th>Εμπειρία</th>
                            <th>Τιμή</th>
                            <th>Σύντομο Βιογραφικό</th>
                            <th>Κατάσταση</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><strong>Γιώργος Δημητρίου</strong></td>
                            <td>4 έτη</td>
                            <td><strong>35€</strong></td>
                            <td>Είμαι εκπαιδευτής τα τελευταία 7 χρόνια.</td>
                            <td><span class="badge badge-completed">Επιλέχθηκε</span></td>
                        </tr>
                    </tbody>
                </table>
            </div>

        </div>

        <!-- Pet sitter view -->
        <div id="panel-sitter-applications">

            <div class="card">
                <h3 style="margin-top: 0; margin-bottom: var(--spacing-sm);">Ιστορικό Εκδήλωσης Ενδιαφέροντος</h3>


                <table>
                    <thead>
                        <tr>
                            <th>Αγγελία / Κατοικίδιο</th>
                            <th>Ιδιοκτήτης</th>
                            <th>Ημερομηνία & Ώρα</th>
                            <th>Περιοχή</th>
                            <th>Προσφορά μου</th>
                            <th>Κατάσταση Αίτησης</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><strong>Βόλτα</strong> (Μάξι - Golden Retriever)</td>
                            <td>Κώστας Αναγνώστου</td>
                            <td>14/11/2026 (17:30)</td>
                            <td>Μαρούσι</td>
                            <td><strong>15€</strong></td>
                            <td><span class="badge badge-completed">Έγινε Αποδοχή</span></td>
                        </tr>
                        <tr>
                            <td><strong>Φιλοξενία</strong> (Μπάρνι - Beagle)</td>
                            <td>Ελένη Σταύρου</td>
                            <td>18–20/11/2026</td>
                            <td>Χαλάνδρι</td>
                            <td><strong>30€</strong></td>
                            <td><span class="badge badge-pending">Εκκρεμεί</span></td>
                        </tr>
                        <tr>
                            <td><strong>Βόλτα</strong> (Όσκαρ - Boxer)</td>
                            <td>Δημήτρης Βασιλείου</td>
                            <td>08/11/2026 (09:00)</td>
                            <td>Κηφισιά</td>
                            <td><strong>12€</strong></td>
                            <td><span class="badge badge-danger">Απορρίφθηκε</span></td>
                        </tr>
                    </tbody>
                </table>
            </div>

        </div>

    </main>

    <!-- Footer -->
    <footer>
        &copy; 2026 PetBuddy
    </footer>
</body>
</html>