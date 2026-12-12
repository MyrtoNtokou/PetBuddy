package model;

import java.sql.Date;

public class Ad {
    private int adId;
    private int ownerId; // Ξένο κλειδί στο users.user_id
    private String ownerName;          
    private int petId;  // Ξένο κλειδί στο pets.pet_id
    private String petName;
    private String petType;   // π.χ. "dog", "cat", "other"          
    private String title;
    private String serviceType;   // "WALKING" ή "BOARDING"
    private String location;
    private Date startDate;
    private Date endDate;
    private String description;
    private String status;        // π.χ. "OPEN"
    private String breed;
    private String photoUrl;

    public Ad() {
    }

    public Ad(int ownerId, String ownerName, int petId, String petName, String petType, String title, String serviceType, String location, Date startDate, Date endDate, String description, String breed, String photoUrl) {
        this.ownerId = ownerId;
        this.ownerName = ownerName;
        this.petId = petId;
        this.petName = petName;
        this.petType = petType;
        this.title = title;
        this.serviceType = serviceType;
        this.location = location;
        this.startDate = startDate;
        this.endDate = endDate;
        this.description = description;
        this.status = "OPEN";
        this.breed = breed;
        this.photoUrl = photoUrl;
    }

    // Getters & Setters
    public int getAdId() { return adId; }
    public void setAdId(int adId) { this.adId = adId; }

    public int getOwnerId() { return ownerId; }
    public void setOwnerId(int ownerId) { this.ownerId = ownerId; }

    public String getOwnerName() { return ownerName; }
    public void setOwnerName(String ownerName) { this.ownerName = ownerName; }

    public int getPetId() { return petId; }
    public void setPetId(int petId) { this.petId = petId; }

    public String getPetName() { return petName; }
    public void setPetName(String petName) { this.petName = petName; }

    public String getPetType() { return petType; }
    public void setPetType(String petType) { this.petType = petType; }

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

    public String getBreed() { return breed; }
    public void setBreed(String breed) { this.breed = breed; }

    public String getPhotoUrl() { return photoUrl; }
    public void setPhotoUrl(String photoUrl) { this.photoUrl = photoUrl; }
    

    public String getServiceLabel() {
        if ("WALKING".equalsIgnoreCase(serviceType)) return "Βόλτα";
        if ("BOARDING".equalsIgnoreCase(serviceType)) return "Φιλοξενία";
        return serviceType != null ? serviceType : "";
    }

    public String getFormattedDates() {
        java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("dd/MM/yyyy");
        if (startDate == null) return "";
        if (endDate == null || startDate.equals(endDate)) {
            return sdf.format(startDate);
        }
        return sdf.format(startDate) + "–" + sdf.format(endDate);
    }
}