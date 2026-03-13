package com.schoolbus.dao;

import com.schoolbus.model.Driver;
import java.util.List;

public interface DriverDAO {
    void saveDriver(Driver driver);
    void updateDriver(Driver driver);
    void deleteDriver(int driverId);
    Driver getDriverById(int driverId);
    Driver getDriverByEmail(String email);
    Driver loginDriver(String email, String password);
    List<Driver> getAllDrivers();
}
