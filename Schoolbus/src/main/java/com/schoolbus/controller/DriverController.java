package com.schoolbus.controller;

import com.schoolbus.dao.AttendaceDAO;
import com.schoolbus.dao.BusDAO;
import com.schoolbus.dao.DriverDAO;
import com.schoolbus.dao.StudentDAO;
import com.schoolbus.model.Attendace;
import com.schoolbus.model.Bus;
import com.schoolbus.model.Driver;
import com.schoolbus.model.Student;
import com.schoolbus.service.EmailService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import jakarta.servlet.http.HttpSession;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@Controller
public class DriverController {

    @Autowired private DriverDAO     driverDAO;
    @Autowired private BusDAO        busDAO;
    @Autowired private StudentDAO    studentDAO;
    @Autowired private AttendaceDAO  attendaceDAO;
    @Autowired private EmailService  emailService;

    // =============================================
    //  DRIVER LOGIN / LOGOUT
    // =============================================

    @GetMapping("/driver/login")
    public String showDriverLogin() {
        return "driver-login";
    }

    @PostMapping("/driver/login")
    public String processDriverLogin(@RequestParam("email")    String email,
                                     @RequestParam("password") String password,
                                     HttpSession session,
                                     Model model) {
        Driver driver = driverDAO.loginDriver(email, password);
        if (driver != null) {
            session.setAttribute("loggedDriver", driver);
            return "redirect:/driver/dashboard";
        }
        model.addAttribute("error", "Invalid email or password. Please try again.");
        return "driver-login";
    }

    @GetMapping("/driver/logout")
    public String driverLogout(HttpSession session) {
        session.removeAttribute("loggedDriver");
        return "redirect:/";
    }

    // =============================================
    //  DRIVER DASHBOARD
    // =============================================

    @GetMapping("/driver/dashboard")
    public String driverDashboard(HttpSession session, Model model) {
        Driver driver = (Driver) session.getAttribute("loggedDriver");
        if (driver == null) return "redirect:/";

        // Re-fetch to get latest bus info
        Driver fresh = driverDAO.getDriverById(driver.getDriverId());
        session.setAttribute("loggedDriver", fresh);

        // Get students on this driver's bus
        List<Student> students = null;
        List<Attendace> todayAttendance = null;
        if (fresh.getBus() != null) {
            students = studentDAO.getStudentsByBusId(fresh.getBus().getBusId());
            todayAttendance = attendaceDAO.getTodayAttendanceByBusId(fresh.getBus().getBusId());
        }

        model.addAttribute("driver", fresh);
        model.addAttribute("students", students);
        model.addAttribute("todayAttendance", todayAttendance);
        return "driver-dashboard";
    }

    // =============================================
    //  DRIVER SCAN PAGE  (replaces admin scan page)
    // =============================================

    @GetMapping("/driver/scan")
    public String driverScanPage(HttpSession session, Model model) {
        Driver driver = (Driver) session.getAttribute("loggedDriver");
        if (driver == null) return "redirect:/";

        Driver fresh = driverDAO.getDriverById(driver.getDriverId());
        model.addAttribute("driver", fresh);
        model.addAttribute("buses", busDAO.getAllBuses());
        return "driver-scan";
    }

    // QR Scan endpoint (same logic as before but now secured to driver session)
    @PostMapping("/driver/scan/process")
    @ResponseBody
    public String processDriverScan(@RequestParam("qrCode")    String qrCode,
                                    @RequestParam("busId")     int    busId,
                                    @RequestParam("eventType") String eventType,
                                    HttpSession session) {

        Driver driver = (Driver) session.getAttribute("loggedDriver");
        if (driver == null) return "ERROR: Not authenticated";

        Student student = studentDAO.getStudentByQrCode(qrCode);
        if (student == null) return "ERROR: Unknown QR Code - " + qrCode;

        Bus bus = busDAO.getBusById(busId);
        if (bus == null) return "ERROR: Bus not found";

        // Save attendance
        Attendace record = new Attendace(student, bus, eventType.toUpperCase(), new Date());
        attendaceDAO.saveAttendance(record);

        // Send email alert to parent
        if (student.getParent() != null && student.getParent().getEmail() != null) {
            String time        = new SimpleDateFormat("hh:mm a").format(new Date());
            String parentEmail = student.getParent().getEmail();
            if ("BOARDING".equalsIgnoreCase(eventType)) {
                emailService.sendBoardingAlert(parentEmail, student.getName(), bus.getBusNumber(), time);
            } else {
                emailService.sendDropoffAlert(parentEmail, student.getName(), bus.getBusNumber(), time);
            }
            record.setAlertSent(true);
            attendaceDAO.updateAttendance(record);
        }

        String time = new SimpleDateFormat("hh:mm a").format(new Date());
        return "SUCCESS|" + student.getName() + "|" + eventType + "|" + time;
    }

    // =============================================
    //  DRIVER PROFILE (update own password/phone)
    // =============================================

    @GetMapping("/driver/profile")
    public String driverProfile(HttpSession session, Model model) {
        Driver driver = (Driver) session.getAttribute("loggedDriver");
        if (driver == null) return "redirect:/";
        model.addAttribute("driver", driverDAO.getDriverById(driver.getDriverId()));
        return "driver-profile";
    }

    @PostMapping("/driver/profile/update")
    public String updateDriverProfile(@RequestParam("driverId")        int    driverId,
                                      @RequestParam("phone")           String phone,
                                      @RequestParam(value="password",  required=false) String password,
                                      @RequestParam(value="currentPassword", required=false) String currentPassword,
                                      HttpSession session,
                                      Model model) {
        Driver driver = (Driver) session.getAttribute("loggedDriver");
        if (driver == null) return "redirect:/";

        Driver db = driverDAO.getDriverById(driverId);

        if (password != null && !password.trim().isEmpty()) {
            if (currentPassword == null || !currentPassword.equals(db.getPassword())) {
                model.addAttribute("error", "❌ Current password is incorrect");
                model.addAttribute("driver", db);
                return "driver-profile";
            }
            db.setPassword(password);
        }
        db.setPhone(phone);
        driverDAO.updateDriver(db);
        session.setAttribute("loggedDriver", db);
        model.addAttribute("success", "✅ Profile updated successfully!");
        model.addAttribute("driver", db);
        return "driver-profile";
    }

    // =============================================
    //  ADMIN: DRIVER CRUD
    // =============================================

    @GetMapping("/admin/driver/list")
    public String listDrivers(Model model, HttpSession session) {
        if (session.getAttribute("adminLoggedIn") == null) return "redirect:/admin/login";
        model.addAttribute("drivers", driverDAO.getAllDrivers());
        return "driver-list";
    }

    @GetMapping("/admin/driver/add")
    public String showAddForm(Model model, HttpSession session) {
        if (session.getAttribute("adminLoggedIn") == null) return "redirect:/admin/login";
        model.addAttribute("driver", new Driver());
        model.addAttribute("buses",  busDAO.getAllBuses());
        return "driver-form";
    }

    @PostMapping("/admin/driver/save")
    public String saveDriver(@ModelAttribute("driver") Driver driver,
                             @RequestParam(value="busId", required=false) Integer busId,
                             HttpSession session) {
        if (session.getAttribute("adminLoggedIn") == null) return "redirect:/admin/login";
        if (busId != null && busId > 0) driver.setBus(busDAO.getBusById(busId));
        driverDAO.saveDriver(driver);
        return "redirect:/admin/driver/list";
    }

    @GetMapping("/admin/driver/edit/{id}")
    public String showEditForm(@PathVariable("id") int id, Model model, HttpSession session) {
        if (session.getAttribute("adminLoggedIn") == null) return "redirect:/admin/login";
        model.addAttribute("driver", driverDAO.getDriverById(id));
        model.addAttribute("buses",  busDAO.getAllBuses());
        return "driver-form";
    }

    @PostMapping("/admin/driver/update")
    public String updateDriver(@ModelAttribute("driver") Driver driver,
                               @RequestParam(value="busId", required=false) Integer busId,
                               HttpSession session) {
        if (session.getAttribute("adminLoggedIn") == null) return "redirect:/admin/login";
        Driver db = driverDAO.getDriverById(driver.getDriverId());
        db.setName(driver.getName());
        db.setEmail(driver.getEmail());
        db.setPhone(driver.getPhone());
        db.setLicenseNumber(driver.getLicenseNumber());
        if (driver.getPassword() != null && !driver.getPassword().trim().isEmpty())
            db.setPassword(driver.getPassword());
        if (busId != null && busId > 0) db.setBus(busDAO.getBusById(busId));
        else db.setBus(null);
        driverDAO.updateDriver(db);
        return "redirect:/admin/driver/list";
    }

    @GetMapping("/admin/driver/delete/{id}")
    public String deleteDriver(@PathVariable("id") int id, HttpSession session) {
        if (session.getAttribute("adminLoggedIn") == null) return "redirect:/admin/login";
        driverDAO.deleteDriver(id);
        return "redirect:/admin/driver/list";
    }
}
