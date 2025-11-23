package com.example.pactjvmexample.provider.controller;

import com.example.pactjvmexample.provider.repository.StudentRepository;
import com.example.pactjvmexample.provider.model.Student;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Optional;

@RestController
@RequestMapping("/students")
public class StudentController {

    Logger logger = LoggerFactory.getLogger(StudentController.class);

    @Autowired
    StudentRepository studentRepository;

    @GetMapping
    public List<Student> getStudents() {
        logger.info("FIND ALL");
        return studentRepository.findAll();
    }

    @PostMapping(consumes = MediaType.APPLICATION_JSON_VALUE)
    public Student createStudent(@RequestBody Student student) {
        logger.info("SAVE STUDENT");
        return studentRepository.save(student);
    }

    @GetMapping(value = "/{id}")
    public Optional<Student> getStudent(@PathVariable String id) {
        logger.info("GET STUDENT BY ID");
        return studentRepository.findById(id);
    }

    @PutMapping(consumes = MediaType.APPLICATION_JSON_VALUE)
    public void updateStudent(@RequestBody Student student) {
        logger.info("UPDATE STUDENT");
        studentRepository.save(student);
    }

    @DeleteMapping(value = "/{id}")
    public void deleteStudent(@PathVariable String id) {
        logger.info("DELETE STUDENT");
        Student st = new Student();
        st.setId(id);
        studentRepository.delete(st);
    }
}
