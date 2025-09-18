package com.xworkz.petapp.entity;


import com.xworkz.petapp.enums.Gender;
import lombok.Data;

import javax.persistence.*;

@Entity
@Data
@Table(name = "users_table")
@NamedQueries({
        @NamedQuery(name = "getEmail", query = "select entity from UserEntity entity where entity.email=:mail"),
        @NamedQuery(name = "getPhone", query = "select entity from UserEntity entity where entity.phoneNumber=:phone")
})
public class UserEntity {

    @Id
    //inorder to auto increment the primary key in database
    //@GeneratedValue(strategy = GenerationType.IDENTITY)
    private int id;

    @Column(name = "first_name")
    private String firstName;
    @Column(name = "last_name")
    private String lastName;
    @Column(unique = true)
    private String email;
    @Column(name = "phone_number",unique = true)
    private String phoneNumber;
    private String dob;
    @Enumerated(EnumType.STRING)
    private Gender gender;
    private String country;
    private String state;
    private String city;
    private String pincode;
    private String password;

}
