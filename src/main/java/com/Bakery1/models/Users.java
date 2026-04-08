package com.Bakery1.models;

public class Users {
    private String name;
    private String address;
    private String city;
    private int phone;
    private String email;
    private String password;

    public Users(String name, String address, String city, int phone, String email, String password) {
        this.name = name;
        this.address = address;
        this.city = city;
        this.phone = phone;
        this.email = email;
        this.password = password;
    }

    // Getters and Setters
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }

    public int getPhone() { return phone; }
    public void setPhone(int phone) { this.phone = phone; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    @Override
    public String toString() {
        return name + "," + address + "," + city +"," + phone + "," + email + "," + password;
    }
 // toCSV for saving to file
    public String toCSV() {
        return name + "," + address + "," + city + "," + phone + "," + email + "," + password;
    }

    public String toDataString() {
        return name + "," + address + "," + city + "," + phone + "," + email + "," + password;
    }

    public static Users fromDataString(String data) {
        String[] parts = data.split(",");
        if (parts.length == 6) {
            try {
                int phone = Integer.parseInt(parts[3]);
                return new Users(parts[0], parts[1], parts[2], phone, parts[4], parts[5]);
            } catch (NumberFormatException e) {
                return null;
            }
        }
        return null;
    }
}
