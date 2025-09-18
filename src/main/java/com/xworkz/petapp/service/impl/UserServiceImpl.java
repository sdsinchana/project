package com.xworkz.petapp.service.impl;

import com.xworkz.petapp.dto.LoginDto;
import com.xworkz.petapp.dto.UserDto;
import com.xworkz.petapp.entity.UserEntity;
import com.xworkz.petapp.repo.UserRepository;
import com.xworkz.petapp.service.UserService;
import org.springframework.beans.BeanUtils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import javax.persistence.Entity;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    UserRepository userRepository;

    @Override
    public boolean createUser(UserDto userDto) {
        System.out.println("Service"+userDto);


        if(!userDto.getPassword().equals(userDto.getConfirmPassword())){
            System.out.println("Service password");
            return false;
        }
        UserEntity entity = new UserEntity();
        BeanUtils.copyProperties(userDto,entity);
        System.out.println(entity);
        return userRepository.saveUser(entity);
    }

    @Override
    public UserDto findEmailRegister(String email) {
        UserDto dto = new UserDto();

        BeanUtils.copyProperties(userRepository.findEmail(email),dto);
        System.out.println(dto);
        System.out.println(userRepository.findEmail(email));
        return dto;
    }

    @Override
    public UserDto findPhoneRegister(String phone) {
        UserDto dto = new UserDto();

        BeanUtils.copyProperties(userRepository.findPhone(phone),dto);
        System.out.println(userRepository.findPhone(phone));
        return dto;
    }

    @Override
    public LoginDto findByEmailOrPhone(String emailOrPhone, String password) {
        return null;
    }

    @Override
    public LoginDto userLogin(LoginDto loginDto) {
        return null;
    }
}
