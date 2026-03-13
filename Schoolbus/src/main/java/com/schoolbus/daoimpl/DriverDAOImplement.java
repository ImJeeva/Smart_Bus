package com.schoolbus.daoimpl;

import com.schoolbus.dao.DriverDAO;
import com.schoolbus.model.Driver;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
@Transactional
public class DriverDAOImplement implements DriverDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void saveDriver(Driver driver) {
        sessionFactory.getCurrentSession().save(driver);
    }

    @Override
    public void updateDriver(Driver driver) {
        sessionFactory.getCurrentSession().update(driver);
    }

    @Override
    public void deleteDriver(int driverId) {
        Driver d = getDriverById(driverId);
        if (d != null) sessionFactory.getCurrentSession().delete(d);
    }

    @Override
    public Driver getDriverById(int driverId) {
        return sessionFactory.getCurrentSession().get(Driver.class, driverId);
    }

    @Override
    public Driver getDriverByEmail(String email) {
        List<Driver> results = sessionFactory.getCurrentSession()
                .createQuery("FROM Driver WHERE email = :email", Driver.class)
                .setParameter("email", email)
                .getResultList();
        return results.isEmpty() ? null : results.get(0);
    }

    @Override
    public Driver loginDriver(String email, String password) {
        List<Driver> results = sessionFactory.getCurrentSession()
                .createQuery("FROM Driver WHERE email = :email AND password = :password", Driver.class)
                .setParameter("email", email)
                .setParameter("password", password)
                .getResultList();
        return results.isEmpty() ? null : results.get(0);
    }

    @Override
    public List<Driver> getAllDrivers() {
        return sessionFactory.getCurrentSession()
                .createQuery("FROM Driver", Driver.class)
                .getResultList();
    }
}
