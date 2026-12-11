package dao;

import java.sql.Date;

public class Ad {
    private int adId;
    private int ownerId;          // Ξένο κλειδί στο users.user_id
    private int petId;            // Ξένο κλειδί στο pets.pet_id
    private String title;
    private String serviceType;   // "WALKING" ή "BOARDING"
    private String location;
    private Date startDate;
    private Date endDate;
    private String description;
    private String status;        // π.χ. "OPEN"

    public Ad() {
    }

    public Ad(int ownerId, int petId, String title, String serviceType, String location, Date startDate, Date endDate, String description) {
        this.ownerId = ownerId;
        this.petId = petId;
        this.title = title;
        this.serviceType = serviceType;
        this.location = location;
        this.startDate = startDate;
        this.endDate = endDate;
        this.description = description;
        this.status = "OPEN";
    }

    // Getters & Setters
    public int getAdId() { return adId; }
    public void setAdId(int adId) { this.adId = adId; }

    public int getOwnerId() { return ownerId; }
    public void setOwnerId(int ownerId) { this.ownerId = ownerId; }

    public int getPetId() { return petId; }
    public void setPetId(int petId) { this.petId = petId; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getServiceType() { return serviceType; }
    public void setServiceType(String serviceType) { this.serviceType = serviceType; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public Date getStartDate() { return startDate; }
    public void setStartDate(Date startDate) { this.startDate = startDate; }

    public Date getEndDate() { return endDate; }
    public void setEndDate(Date endDate) { this.endDate = endDate; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}