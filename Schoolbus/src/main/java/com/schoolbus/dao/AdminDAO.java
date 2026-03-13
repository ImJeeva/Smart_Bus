package com.schoolbus.dao;

import com.schoolbus.model.Admin;

public interface AdminDAO {
    Admin login(String username, String password);
    Admin getByEmail(String email);
    void updatePassword(int adminId, String newPassword);
}
