package com.schoolbus.controller;

import com.schoolbus.dao.DriverDAO;
import com.schoolbus.dao.ParentDAO;
import com.schoolbus.model.Driver;
import com.schoolbus.model.Parent;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import jakarta.servlet.http.HttpSession;

@Controller
public class UnifiedLoginController {

    @Autowired private ParentDAO parentDAO;
    @Autowired private DriverDAO driverDAO;

    // ===== SHOW UNIFIED LOGIN PAGE =====
    @GetMapping("/login")
    public String showLogin() {
        return "user-login";
    }

    // ===== PROCESS UNIFIED LOGIN — detect role by email =====
    @PostMapping("/login")
    public String processLogin(@RequestParam("email")    String email,
                               @RequestParam("password") String password,
                               HttpSession session,
                               Model model) {

        String e = email.trim();
        String p = password;

        // 1. Try Parent login
        Parent parent = parentDAO.loginParent(e, p);
        if (parent != null) {
            session.setAttribute("loggedInParent", parent);
            return "redirect:/parent/dashboard";
        }

        // 2. Try Driver login
        Driver driver = driverDAO.loginDriver(e, p);
        if (driver != null) {
            session.setAttribute("loggedDriver", driver);
            return "redirect:/driver/dashboard";
        }

        // 3. Neither matched
        model.addAttribute("error", "Invalid email or password. Please check your credentials.");
        return "user-login";
    }
}
