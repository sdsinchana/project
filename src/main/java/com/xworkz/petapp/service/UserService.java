package com.xworkz.petapp.service;

import com.xworkz.petapp.dto.LoginDto;
import com.xworkz.petapp.dto.UserDto;

public interface UserService {
    boolean createUser(UserDto userDto);

    UserDto findEmailRegister(String email);

    UserDto findPhoneRegister(String phone);

    LoginDto findByEmailOrPhone(String emailOrPhone, String password);

    LoginDto userLogin(LoginDto loginDto);
}
