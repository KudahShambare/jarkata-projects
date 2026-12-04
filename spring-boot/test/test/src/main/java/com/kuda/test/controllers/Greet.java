package com.kuda.test.test.controllers;

import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RestController;

@RestController
class Greet{

@PostMapping("/greet")

public void greetUser (@RequestBody String body){

    System.out.println(body);

}
}