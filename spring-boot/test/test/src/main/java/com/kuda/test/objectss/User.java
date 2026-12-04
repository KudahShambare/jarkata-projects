package com.kuda.test.test.objects;

public class User {

private String name;
private int id;

public User (String name, int id){

     setName(name);
     setID(id);

}

public void setName(String name){

    this.name = name;
}

public String getName(){
    return this.name;
}

public void setID (int id){

    this.id = id;
}

public int getID(){
    return this.id;
}

}