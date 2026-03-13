package com.schoolbus.model;

import jakarta.persistence.*;

@Entity
@Table(name = "driver")
public class Driver {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "driver_id")
    private int driverId;

    @Column(name = "name", nullable = false)
    private String name;

    @Column(name = "email", unique = true, nullable = false)
    private String email;

    @Column(name = "password", nullable = false)
    private String password;

    @Column(name = "phone")
    private String phone;

    @Column(name = "license_number")
    private String licenseNumber;

    // One driver is linked to one bus
    @OneToOne
    @JoinColumn(name = "bus_id")
    private Bus bus;

    // ===== Constructors =====
    public Driver() {}

    // ===== Getters & Setters =====
    public int getDriverId()                        { return driverId; }
    public void setDriverId(int driverId)           { this.driverId = driverId; }

    public String getName()                         { return name; }
    public void setName(String name)                { this.name = name; }

    public String getEmail()                        { return email; }
    public void setEmail(String email)              { this.email = email; }

    public String getPassword()                     { return password; }
    public void setPassword(String password)        { this.password = password; }

    public String getPhone()                        { return phone; }
    public void setPhone(String phone)              { this.phone = phone; }

    public String getLicenseNumber()                { return licenseNumber; }
    public void setLicenseNumber(String l)          { this.licenseNumber = l; }

    public Bus getBus()                             { return bus; }
    public void setBus(Bus bus)                     { this.bus = bus; }
}
