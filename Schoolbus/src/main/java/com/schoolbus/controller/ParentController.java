package com.schoolbus.controller;

import java.util.ArrayList;
import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.schoolbus.dao.AttendaceDAO;
import com.schoolbus.dao.ParentDAO;
import com.schoolbus.dao.StudentDAO;
import com.schoolbus.model.Attendace;
import com.schoolbus.model.Parent;
import com.schoolbus.model.Student;

import jakarta.servlet.http.HttpSession;

@Controller
public class ParentController {

    @Autowired private ParentDAO    parentDAO;
    @Autowired private StudentDAO   studentDAO;
    @Autowired private AttendaceDAO attendaceDAO;

    // ===== LOGIN =====
    @GetMapping("/parent/login")
    public String showLoginPage() {
        return "parent-login";
    }

    @PostMapping("/parent/login")
    public String processLogin(@RequestParam("email")    String email,
                               @RequestParam("password") String password,
                               HttpSession session,
                               Model model) {
        Parent parent = parentDAO.loginParent(email, password);
        if (parent != null) {
            session.setAttribute("loggedInParent", parent);
            return "redirect:/parent/dashboard";
        } else {
            model.addAttribute("error", "Invalid email or password. Please try again.");
            return "parent-login";
        }
    }

    // ===== PARENT DASHBOARD =====
    @GetMapping("/parent/dashboard")
    public String parentDashboard(HttpSession session, Model model) {
        Parent parent = (Parent) session.getAttribute("loggedInParent");
        if (parent == null) return "redirect:/";

        List<Student> children = studentDAO.getStudentsByParentId(parent.getParentId());
        model.addAttribute("parent", parent);
        model.addAttribute("children", children);

        // Get last attendance event for each child
        for (Student child : children) {
            Attendace last = attendaceDAO.getLastEventByStudentId(child.getStudentId());
            child.setLastEvent(last); // We'll add a transient field for this
        }

        return "parent-dashboard";
    }

    // ===== LOGOUT =====
    @GetMapping("/parent/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }

    // ===== ADMIN: Manage Parents =====
    @GetMapping("/admin/parent/list")
    public String listParents(Model model) {
        model.addAttribute("parents", parentDAO.getAllParents());
        return "parent-list";
    }

    @GetMapping("/admin/parent/add")
    public String showAddForm(Model model) {
        model.addAttribute("parent", new Parent());
        return "parent-form";
    }

    @PostMapping("/admin/parent/save")
    public String saveParent(@ModelAttribute("parent") Parent parent) {
        parentDAO.saveParent(parent);
        return "redirect:/admin/parent/list";
    }

    @GetMapping("/admin/parent/edit/{id}")
    public String showEditForm(@PathVariable("id") int id, Model model) {
        model.addAttribute("parent", parentDAO.getParentById(id));
        return "parent-form";
    }

    @PostMapping("/admin/parent/update")
    public String updateParent(@ModelAttribute("parent") Parent parent) {
        parentDAO.updateParent(parent);
        return "redirect:/admin/parent/list";
    }

    @GetMapping("/admin/parent/delete/{id}")
    public String deleteParent(@PathVariable("id") int id) {
        parentDAO.deleteParent(id);
        return "redirect:/admin/parent/list";
    }
  
   
    @GetMapping("/parent/attendance")
    public String parentAttendanceHistory(HttpSession session, Model model) {
        Parent sessionParent = (Parent) session.getAttribute("loggedInParent");
        if (sessionParent == null) {
            return "redirect:/";
        }

        // Re-fetch parent with children eagerly loaded
        Parent parent = parentDAO.getParentWithChildren(sessionParent.getParentId());
        
        List<Student> children = parent.getStudents();
        
        List<Attendace> allRecords = new ArrayList<>();
        for (Student child : children) {
            List<Attendace> childRecords = attendaceDAO.getAttendanceByStudentId(child.getStudentId());
            allRecords.addAll(childRecords);
        }

        allRecords.sort((a1, a2) -> a2.getScanTime().compareTo(a1.getScanTime()));

        model.addAttribute("parent", parent);
        model.addAttribute("children", children);
        model.addAttribute("attendanceList", allRecords);
        
        return "parent-attendance-history";
    }

    // ===== VIEW SPECIFIC CHILD'S ATTENDANCE =====
    @GetMapping("/child/{studentId}/attendance")
    public String childAttendanceDetail(@PathVariable("studentId") int studentId,
                                        HttpSession session,
                                        Model model) {
        Parent parent = (Parent) session.getAttribute("loggedInParent");
        if (parent == null) {
            return "redirect:/";
        }

        Student student = studentDAO.getStudentById(studentId);
        
        // Security check: verify this child belongs to logged-in parent
        if (student.getParent() == null || 
            student.getParent().getParentId() != parent.getParentId()) {
            model.addAttribute("error", "Access denied");
            return "redirect:/parent/dashboard";
        }

        List<Attendace> records = attendaceDAO.getAttendanceByStudentId(studentId);

        model.addAttribute("parent", parent);
        model.addAttribute("student", student);
        model.addAttribute("attendanceList", records);
        
        return "child-attendance";
    }
    
    
    
    
    
    
    
    
    
    
    
 // ===== PARENT: Profile Settings =====
    @GetMapping("/parent/profile")
    public String parentProfile(HttpSession session, Model model) {
        Parent parent = (Parent) session.getAttribute("loggedInParent");
        if (parent == null) {
            return "redirect:/";
        }
        
        // Re-fetch to get latest data
        Parent freshParent = parentDAO.getParentById(parent.getParentId());
        
        // Get children
        List<Student> children = studentDAO.getStudentsByParentId(parent.getParentId());
        
        model.addAttribute("parent", freshParent);
        model.addAttribute("children", children);
        
        return "parent-profile-settings";
    }

    @PostMapping("/parent/profile/update")
    public String updateParentProfile(@RequestParam("parentId") int parentId,
                                      @RequestParam("name") String name,
                                      @RequestParam("phone") String phone,
                                      @RequestParam("email") String email,
                                      @RequestParam(value = "password", required = false) String password,
                                      @RequestParam(value = "currentPassword", required = false) String currentPassword,
                                      HttpSession session,
                                      Model model) {
        Parent parent = (Parent) session.getAttribute("loggedInParent");
        if (parent == null) {
            return "redirect:/";
        }
        
        // Security: verify parentId matches logged-in parent
        if (parent.getParentId() != parentId) {
            model.addAttribute("error", "Access denied");
            return "redirect:/parent/dashboard";
        }
        
        // Get current parent from DB
        Parent dbParent = parentDAO.getParentById(parentId);
        
        // If changing password, verify current password first
        if (password != null && !password.trim().isEmpty()) {
            if (currentPassword == null || !currentPassword.equals(dbParent.getPassword())) {
                model.addAttribute("error", "❌ Current password is incorrect");
                model.addAttribute("parent", dbParent);
                model.addAttribute("children", studentDAO.getStudentsByParentId(parentId));
                return "parent-profile-settings";
            }
            dbParent.setPassword(password);
        }
        
        // Update other fields
        dbParent.setName(name);
        dbParent.setPhone(phone);
        dbParent.setEmail(email);
        
        parentDAO.updateParent(dbParent);
        
        // Update session
        session.setAttribute("loggedInParent", dbParent);
        
        model.addAttribute("success", "✅ Profile updated successfully!");
        model.addAttribute("parent", dbParent);
        model.addAttribute("children", studentDAO.getStudentsByParentId(parentId));
        
        return "parent-profile-settings";
    }
}