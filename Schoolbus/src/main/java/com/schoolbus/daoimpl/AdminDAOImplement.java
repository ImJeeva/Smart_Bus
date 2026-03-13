package com.schoolbus.daoimpl;

import com.schoolbus.dao.AdminDAO;
import com.schoolbus.model.Admin;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

@Repository
@Transactional
public class AdminDAOImplement implements AdminDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public Admin login(String username, String password) {
        List<Admin> results = sessionFactory.getCurrentSession()
                .createQuery("FROM Admin WHERE username = :u AND password = :p", Admin.class)
                .setParameter("u", username)
                .setParameter("p", password)
                .getResultList();
        return results.isEmpty() ? null : results.get(0);
    }

    @Override
    public Admin getByEmail(String email) {
        List<Admin> results = sessionFactory.getCurrentSession()
                .createQuery("FROM Admin WHERE email = :e", Admin.class)
                .setParameter("e", email)
                .getResultList();
        return results.isEmpty() ? null : results.get(0);
    }

    @Override
    public void updatePassword(int adminId, String newPassword) {
        Admin admin = sessionFactory.getCurrentSession().get(Admin.class, adminId);
        if (admin != null) {
            admin.setPassword(newPassword);
            sessionFactory.getCurrentSession().update(admin);
        }
    }
}
