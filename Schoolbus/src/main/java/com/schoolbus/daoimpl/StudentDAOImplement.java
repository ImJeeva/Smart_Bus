package com.schoolbus.daoimpl;

import java.util.List;

import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import com.schoolbus.dao.StudentDAO;
import com.schoolbus.model.Parent;
import com.schoolbus.model.Student;

@Repository
@Transactional
public class StudentDAOImplement implements StudentDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public void saveStudent(Student student) {
        sessionFactory.getCurrentSession().save(student);
    }

    @Override
    public void updateStudent(Student student) {
        sessionFactory.getCurrentSession().update(student);
    }

    @Override
    public void deleteStudent(int studentId) {
        Session session = sessionFactory.getCurrentSession();
        Student student = session.get(Student.class, studentId);
        
        if (student != null) {
            // Step 1: Delete all attendance records for this student
            session.createQuery("DELETE FROM Attendace WHERE student.studentId = :sid")
                   .setParameter("sid", studentId)
                   .executeUpdate();
            
            // Step 2: Remove student from parent's list (break cascade)
            if (student.getParent() != null) {
                Parent parent = student.getParent();
                if (parent.getStudents() != null) {
                    parent.getStudents().remove(student);
                }
                student.setParent(null);
            }
            
            // Step 3: Remove student from bus (break relationship)
            if (student.getBus() != null) {
                student.setBus(null);
            }
            
            // Step 4: Now safe to delete the student
            session.delete(student);
            
            System.out.println("✅ Student deleted: " + studentId);
        }
    }

    @Override
    public Student getStudentById(int studentId) {
        return sessionFactory.getCurrentSession().get(Student.class, studentId);
    }

    // Called when driver scans QR code — finds student by their unique QR code value
    @Override
    public Student getStudentByQrCode(String qrCode) {
        List<Student> results = sessionFactory.getCurrentSession()
                .createQuery("FROM Student WHERE qrCode = :qr", Student.class)
                .setParameter("qr", qrCode)
                .getResultList();
        return results.isEmpty() ? null : results.get(0);
    }

    @Override
    public List<Student> getAllStudents() {
        return sessionFactory.getCurrentSession()
                .createQuery("FROM Student", Student.class)
                .getResultList();
    }

    @Override
    public List<Student> getStudentsByParentId(int parentId) {
        return sessionFactory.getCurrentSession()
                .createQuery("FROM Student WHERE parent.parentId = :pid", Student.class)
                .setParameter("pid", parentId)
                .getResultList();
    }

    @Override
    public List<Student> getStudentsByBusId(int busId) {
        return sessionFactory.getCurrentSession()
                .createQuery("FROM Student WHERE bus.busId = :bid", Student.class)
                .setParameter("bid", busId)
                .getResultList();
    }
}