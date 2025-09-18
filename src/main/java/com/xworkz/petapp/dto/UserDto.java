package com.xworkz.petapp.dto;

import com.xworkz.petapp.enums.Gender;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.validator.constraints.Email;
import org.hibernate.validator.constraints.NotBlank;

import javax.validation.constraints.NotNull;
import javax.validation.constraints.Pattern;

@Data
@NoArgsConstructor @AllArgsConstructor
public class UserDto {

    private int id;

    @NotBlank(message = "First Name should not be Blank")
    private String firstName;

    @NotBlank(message = "Last Name should not be Blank")
    private String lastName;

    @Email(message = "Please enter your Email")
    @NotBlank(message = "Email should not be Blank")
//    @Pattern(regexp = "^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\\\.[a-zA-Z]{2,6}$")
    private String email;

    @NotBlank(message = "Phone Number should not be Blank")
    @Pattern(regexp = "^[6-9]\\d{9}$")
    private String phoneNumber;

    @NotBlank(message = "DateOfBirth should not be Blank")
    private String dob;

    @NotNull(message = "Gender should not be Blank")  // NotBlank is used only for String
    private Gender gender;

    @NotBlank(message = "Country should not be Blank")
    private String country;

    @NotBlank(message = "State should not be Blank")
    private String state;

    @NotBlank(message = "City should not be Blank")
    private String city;

    @NotBlank(message = "Pincode should not be Blank")
    private String pincode;

    @NotBlank(message = "Password should not be Blank")
    @Pattern(regexp = "^(?=.*[A-Z])(?=.*[a-z])(?=.*\\d)(?=.*[@#$%^&+=])(?=\\S+$).{5,12}$",message = "Please provide valid password")
    private String password;

    @NotBlank(message = "Confirm Password should not be Blank")
    private String confirmPassword;

}
