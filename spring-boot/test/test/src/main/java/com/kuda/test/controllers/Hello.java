package com.kuda.test.controllers;

import com.kuda.test.test.objects.User;

import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import java.util.HashMap;
import java.util.ArrayList;




@RestController
public class Hello{

HashMap <String, String> json  = new HashMap <String, String>();



@GetMapping("/")
public HashMap<String, String> hello (){
    json.put("name","Kuda");
    return json;
}

@GetMapping("/users")

public ArrayList <User> getUsers (){

    User kuda = new User("kuda",5);
    System.out.println(kuda.getName());

    ArrayList <User> list = new ArrayList <User > ();

    list.add(kuda);

    return list ;

}


}