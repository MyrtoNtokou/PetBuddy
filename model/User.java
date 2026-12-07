package model;

public class User{
    private int userId;
    private String username;
    private String password;
    private String fullName;
    private String email;
    private String phone;
    private String address;
    private String areaOfService;
    private int sitterProfile;
    private String bio;
    private double experience;

    public User() {
    }

    public User(int userId, String username, String password, 
        String fullName, String email, String phone, 
        String address, String areaOfService, int sitterProfile, 
        String bio, double experience) {
        
        this.userId = userId;
        this.username = username;
        this.password = password;
        this.fullName = fullName;
        this.email = email;
        this.phone = phone;
        this.address = address;
        this.areaOfService = areaOfService;
        this.sitterProfile = sitterProfile;
        this.bio = bio;
        this.experience = experience;
    }

    public int getUserId() {
        return userId;
    }
    public void setUserId(int userId) {
        this.userId = userId;
    }
    public String getUsername() {
        return username;
    }
    public void setUsername(String username) {
        this.username = username;
    }
    public String getPassword() {
        return password;
    }
    public void setPassword(String password) {
        this.password = password;
    }
    public String getFullName() {
        return fullName;
    }
    public void setFullName(String fullName) {
        this.fullName = fullName;
    }
    public String getEmail() {
        return email;
    }
    public void setEmail(String email) {
        this.email = email;
    }
    public String getPhone() {
        return phone;
    }
    public void setPhone(String phone) {
        this.phone = phone;
    }
    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }
    public String getAreaOfService() {
        return areaOfService;
    }
    public void setAreaOfService(String areaOfService) {
        this.areaOfService = areaOfService;
    }
    public int getSitterProfile() {
        return sitterProfile;
    }
    public void setSitterProfile(int sitterProfile) {
        this.sitterProfile = sitterProfile;
    }
    public String getBio() {
        return bio;
    }
    public void setBio(String bio) {
        this.bio = bio;
    }
    public double getExperience() {
        return experience;
    }
    public void setExperience(double experience) {
        this.experience = experience;
    }
    

    public String toString() {
        return "User{" +
                "userId=" + userId +
                ", username='" + username + '\'' +
                ", password='" + password + '\'' +
                ", fullName='" + fullName + '\'' +
                ", email='" + email + '\'' +
                ", phone='" + phone + '\'' +
                ", address='" + address + '\'' +
                ", areaOfService='" + areaOfService + '\'' +
                ", sitterProfile='" + sitterProfile + '\'' +
                ", bio='" + bio + '\'' +
                ", experience=" + experience +
                '}';
    }
}