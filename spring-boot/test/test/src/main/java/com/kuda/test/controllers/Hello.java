package com.kuda.test.controllers;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;




@RestController
public class Hello{

HashMap <String, String> json  = new HashMap <String, String>();



@GetMapping("/")
public HashMap<String, String> hello (){
    json.put("name","Kuda");
    return json;
}
}