package com.xworkz.petapp.repo.impl;

import com.xworkz.petapp.entity.UserEntity;
import com.xworkz.petapp.repo.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;
import javax.persistence.Query;

@Repository
public class UserRepositoryImpl implements UserRepository {

    @Autowired
     EntityManagerFactory factory;

    @Override
    public boolean saveUser(UserEntity entity) {

        EntityManager manager =factory.createEntityManager();
        System.out.println("Repository"+entity);
        try {
            manager.getTransaction().begin();
            manager.persist(entity);
            manager.getTransaction().commit();
            return true;
        }
        catch (Exception e){
            e.printStackTrace();
        }
        finally {
            manager.close();
        }
        return false;

    }

    @Override
    public UserEntity findEmail(String email) {
        EntityManager manager = factory.createEntityManager();
        System.out.println("Find Email");

        try{
         Query query =  manager.createNamedQuery("getEmail");
            System.out.println(email);
         query.setParameter("mail",email);
          UserEntity save=   (UserEntity) query.getSingleResult();

            System.out.println(save);
         return save;
        }catch (Exception e){
            e.printStackTrace();
        }finally {
            manager.close();
        }

        return new UserEntity();
    }

    @Override
    public UserEntity findPhone(String phone) {
        EntityManager manager = factory.createEntityManager();
        System.out.println("Phone Number");
        try{
            Query query = manager.createNamedQuery("getPhone");
            query.setParameter("Phone",phone);
            UserEntity savePhone = (UserEntity)query.getSingleResult();
            return savePhone;
        }catch (Exception e){
            e.printStackTrace();
        }finally {
            manager.close();
        }

        return new UserEntity();

    }
}
