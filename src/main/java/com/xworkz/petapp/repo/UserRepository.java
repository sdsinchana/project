package com.xworkz.petapp.repo;

import com.xworkz.petapp.entity.UserEntity;

public interface UserRepository {
    boolean saveUser(UserEntity entity);

    UserEntity findEmail(String email);

    UserEntity findPhone(String phone);
}
