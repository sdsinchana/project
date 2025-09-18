package com.xworkz.petapp.dto;

import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;
import org.hibernate.validator.constraints.Email;
import org.hibernate.validator.constraints.NotBlank;

import javax.validation.constraints.Pattern;
import java.time.LocalDate;
import java.time.LocalTime;

@Data
@AllArgsConstructor @NoArgsConstructor
public class LoginDto {

    @Email(message = "Please enter your Email")
    @NotBlank(message = "Email should not be Blank")
    private  String emailOrPhone;

    @NotBlank(message = "Password should not be Blank")
    @Pattern(regexp = "^(?=.*[A-Z])(?=.*[a-z])(?=.*\\d)(?=.*[@#$%^&+=])(?=\\S+$).{5,12}$",message = "Email should match the pattern")
    private String password;

    private LocalTime localTime;

    private LocalDate localDate;
}
