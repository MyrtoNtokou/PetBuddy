package dao;

import java.sql.Date;

public class Ad {
    private int adId;
    private int petId;          // Ξένο κλειδί για το επιλεγμένο κατοικίδιο
    private String ownerUsername; // Το username του ιδιοκτήτη που ανεβάζει την αγγελία
    private String serviceType; // "WALKING" ή "BOARDING"
    private String title;
    private String cityArea;
    private Date adDate;
    private String notes;
    private String status;      // π.χ. "OPEN", "COMPLETED", "CANCELLED"

    public Ad() {
    }

    public Ad(int petId, String ownerUsername, String serviceType, String title, String cityArea, Date adDate, String notes) {
        this.petId = petId;
        this.ownerUsername = ownerUsername;
        this.serviceType = serviceType;
        this.title = title;
        this.cityArea = cityArea;
        this.adDate = adDate;
        this.notes = notes;
        this.status = "OPEN";
    }

    // Getters & Setters
    public int getAdId() { return adId; }
    public void setAdId(int adId) { this.adId = adId; }

    public int getPetId() { return petId; }
    public void setPetId(int petId) { this.petId = petId; }

    public String getOwnerUsername() { return ownerUsername; }
    public void setOwnerUsername(String ownerUsername) { this.ownerUsername = ownerUsername; }

    public String getServiceType() { return serviceType; }
    public void setServiceType(String serviceType) { this.serviceType = serviceType; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getCityArea() { return cityArea; }
    public void setCityArea(String cityArea) { this.cityArea = cityArea; }

    public Date getAdDate() { return adDate; }
    public void setAdDate(Date adDate) { this.adDate = adDate; }

    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}