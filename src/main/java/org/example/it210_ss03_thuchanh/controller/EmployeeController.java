package org.example.it210_ss03_thuchanh.controller;

import org.example.it210_ss03_thuchanh.model.Employee;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.ArrayList;
import java.util.List;

@Controller
public class EmployeeController {

    @GetMapping("/employees")
    public String getEmployees(Model model) {

        // Mock data
        List<Employee> list = new ArrayList<>();
        list.add(new Employee(1, "Nguyen Van A", "Đào tạo", 12000));
        list.add(new Employee(2, "Tran Thi B", "Đào tạo", 8000));
        list.add(new Employee(3, "Le Van C", "Đào tạo", 15000));

        // Đưa sang view
        model.addAttribute("employees", list);

        return "employee-list";
    }
}