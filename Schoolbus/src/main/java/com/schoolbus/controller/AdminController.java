package com.schoolbus.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.schoolbus.dao.AdminDAO;
import com.schoolbus.dao.AttendaceDAO;
import com.schoolbus.dao.BusDAO;
import com.schoolbus.dao.DriverDAO;
import com.schoolbus.dao.ParentDAO;
import com.schoolbus.dao.StudentDAO;
import com.schoolbus.model.Admin;
import com.schoolbus.service.EmailService;

import jakarta.servlet.http.HttpSession;
import java.time.LocalDateTime;
import java.util.Random;

@Controller
public class AdminController {

    @Autowired private AdminDAO     adminDAO;
    @Autowired private StudentDAO   studentDAO;
    @Autowired private ParentDAO    parentDAO;
    @Autowired private BusDAO       busDAO;
    @Autowired private DriverDAO    driverDAO;
    @Autowired private AttendaceDAO attendaceDAO;
    @Autowired private EmailService emailService;

    // In-memory OTP store (no DB needed for OTP)
    private static String        otpCode      = null;
    private static LocalDateTime otpExpiry    = null;
    private static int           otpAdminId   = -1; // which admin requested OTP

    // ===== HOME =====
    @GetMapping("/")
    public String home() { return "index"; }

    // =============================================
    //  LOGIN / LOGOUT
    // =============================================

    @GetMapping("/admin/login")
    public String showAdminLogin() { return "admin-login"; }

    @PostMapping("/admin/login")
    public String processAdminLogin(@RequestParam("username") String username,
                                    @RequestParam("password") String password,
                                    HttpSession session, Model model) {
        Admin admin = adminDAO.login(username.trim(), password);
        if (admin != null) {
            session.setAttribute("adminLoggedIn", true);
            session.setAttribute("loggedAdmin", admin);
            return "redirect:/admin/dashboard";
        }
        model.addAttribute("error", "Invalid username or password.");
        return "admin-login";
    }

    @GetMapping("/admin/logout")
    public String adminLogout(HttpSession session) {
        session.removeAttribute("adminLoggedIn");
        session.removeAttribute("loggedAdmin");
        return "redirect:/";
    }

    // =============================================
    //  DASHBOARD
    // =============================================

    @GetMapping("/admin/dashboard")
    public String adminDashboard(HttpSession session, Model model) {
        if (session.getAttribute("adminLoggedIn") == null) return "redirect:/";
        model.addAttribute("totalStudents",   studentDAO.getAllStudents().size());
        model.addAttribute("totalParents",     parentDAO.getAllParents().size());
        model.addAttribute("totalBuses",       busDAO.getAllBuses().size());
        model.addAttribute("totalDrivers",     driverDAO.getAllDrivers().size());
        model.addAttribute("recentAttendance", attendaceDAO.getAllAttendance()
                .stream().limit(10).collect(java.util.stream.Collectors.toList()));
        return "admin-dashboard";
    }

    // =============================================
    //  STEP 1 — FORGOT PASSWORD: Enter email
    // =============================================

    @GetMapping("/admin/forgot-password")
    public String showForgotPassword() { return "admin-forgot-password"; }

    @PostMapping("/admin/forgot-password")
    public String processForgotPassword(@RequestParam("email") String email,
                                        HttpSession session, Model model) {
        // Look up admin by email from DB
        Admin admin = adminDAO.getByEmail(email.trim());
        if (admin == null) {
            model.addAttribute("error", "No admin account found with that email address.");
            return "admin-forgot-password";
        }

        // Generate 6-digit OTP
        String otp   = String.format("%06d", new Random().nextInt(999999));
        otpCode      = otp;
        otpExpiry    = LocalDateTime.now().plusMinutes(5);
        otpAdminId   = admin.getAdminId();

        // Send OTP email
        String subject = "SmartBus Admin - Password Reset OTP";
        String body    = "Hello " + admin.getFullName() + ",\n\n"
                       + "Your OTP to reset the SmartBus Admin password is:\n\n"
                       + "  >>> " + otp + " <<<\n\n"
                       + "This OTP is valid for 5 minutes only.\n"
                       + "Do not share this with anyone.\n\n- SmartBus System";
        emailService.sendEmail(admin.getEmail(), subject, body);

        session.setAttribute("otpEmail", email);
        model.addAttribute("success", "OTP sent to " + maskEmail(email));
        model.addAttribute("otpSent", true);
        return "admin-forgot-password";
    }

    // =============================================
    //  STEP 2 — VERIFY OTP
    // =============================================

    @GetMapping("/admin/verify-otp")
    public String showVerifyOtp(HttpSession session) {
        if (session.getAttribute("otpEmail") == null) return "redirect:/admin/forgot-password";
        return "admin-verify-otp";
    }

    @PostMapping("/admin/verify-otp")
    public String processVerifyOtp(@RequestParam("otp") String enteredOtp,
                                   HttpSession session, Model model) {
        if (session.getAttribute("otpEmail") == null) return "redirect:/admin/forgot-password";

        if (otpCode == null || otpExpiry == null || LocalDateTime.now().isAfter(otpExpiry)) {
            model.addAttribute("error", "OTP has expired. Please request a new one.");
            model.addAttribute("expired", true);
            return "admin-verify-otp";
        }
        if (!otpCode.equals(enteredOtp.trim())) {
            model.addAttribute("error", "Incorrect OTP. Please try again.");
            return "admin-verify-otp";
        }

        // OTP correct — consume it
        otpCode   = null;
        otpExpiry = null;
        session.setAttribute("otpVerified", true);
        session.setAttribute("resetAdminId", otpAdminId);
        otpAdminId = -1;
        return "redirect:/admin/reset-password";
    }

    // =============================================
    //  STEP 3 — RESET PASSWORD
    // =============================================

    @GetMapping("/admin/reset-password")
    public String showResetPassword(HttpSession session) {
        if (session.getAttribute("otpVerified") == null) return "redirect:/admin/forgot-password";
        return "admin-reset-password";
    }

    @PostMapping("/admin/reset-password")
    public String processResetPassword(@RequestParam("newPassword")     String newPassword,
                                       @RequestParam("confirmPassword") String confirmPassword,
                                       HttpSession session, Model model) {
        if (session.getAttribute("otpVerified") == null) return "redirect:/admin/forgot-password";

        if (newPassword.trim().length() < 6) {
            model.addAttribute("error", "Password must be at least 6 characters long.");
            return "admin-reset-password";
        }
        if (!newPassword.equals(confirmPassword)) {
            model.addAttribute("error", "Passwords do not match. Please try again.");
            return "admin-reset-password";
        }

        // Save new password to DB
        int adminId = (int) session.getAttribute("resetAdminId");
        adminDAO.updatePassword(adminId, newPassword);

        // Clean up session
        session.removeAttribute("otpVerified");
        session.removeAttribute("otpEmail");
        session.removeAttribute("resetAdminId");
        return "redirect:/admin/login?passwordReset=true";
    }

    // ===== HELPER =====
    private String maskEmail(String email) {
        int at = email.indexOf('@');
        if (at <= 2) return email;
        return email.charAt(0) + "***" + email.substring(at - 1);
    }
}
