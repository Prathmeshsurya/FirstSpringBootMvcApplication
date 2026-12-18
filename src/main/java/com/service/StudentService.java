package com.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.entity.Student;
import com.repository.IstudentRepo;


@Service
public class StudentService {

	@Autowired
	private  IstudentRepo repository;

	public StudentService(IstudentRepo repository) {
		super();
		this.repository = repository;
	}
	
	public Student insertStudent(Student student) {
		return repository.save(student);
	}
	public List<Student> getAllStudents() {
        return repository.findAll();
    }

    public Optional<Student> getStudent(int id) {
        return repository.findById(id);
    }

    public Student updateStudent(Student student) {
        return repository.save(student);
    }
    public void deleteStudent(int id) {
        repository.deleteById(id);
    }
}
