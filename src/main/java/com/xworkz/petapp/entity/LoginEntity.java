package com.xworkz.petapp.entity;

import lombok.Data;

import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.Id;
import javax.persistence.Table;
import java.time.LocalDate;
import java.time.LocalTime;

@Entity
@Data
@Table(name = "login_table")
public class LoginEntity {

    //No identifier specified for entity error if you don;t set id in entity
    @Id
    @Column(name = "id")
    private int id;

    @Column(unique = true)
    private  String emailOrPhone;

    private String password;

    @Column(name = "login_date")
    private LocalDate loginDate;

    @Column(name = "login_time")
    private LocalTime loginTime;
}
