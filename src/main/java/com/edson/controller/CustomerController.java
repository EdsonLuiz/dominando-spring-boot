package com.edson.controller;

import java.util.List;

import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestParam;



@RestController
@RequestMapping(path = {"v1/customers", "v1/customers/"})
public class CustomerController {
    public static final List<String> NAMES = List.of("Edson", "Luiz", "Ribeiro", "Rodrigues");

    @GetMapping()
    public List<String> list() {
        return NAMES;
    }
    
    @GetMapping("filter")
    public List<String> filter(@RequestParam(defaultValue = "") String name) {
        return NAMES.stream().filter(n -> n.equalsIgnoreCase(name)).toList();
    }

    @GetMapping("filterList")
    public List<String> filter(@RequestParam List<String> names) {
        return NAMES.stream().filter(names::contains).toList();
    }
    
    @GetMapping("{name}")
    public String findByName(@PathVariable String name) {
        return NAMES.stream().filter(n -> n.equalsIgnoreCase(name))
        .findFirst()
        .orElseGet(() -> "");
    }
    
    
}
