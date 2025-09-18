package com.xworkz.petapp.controller;

import com.sun.org.apache.xpath.internal.operations.Mod;
import com.xworkz.petapp.dto.LoginDto;
import com.xworkz.petapp.dto.UserDto;
import com.xworkz.petapp.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.validation.ObjectError;
import org.springframework.web.bind.annotation.*;

import javax.validation.Valid;
import java.util.ArrayList;
import java.util.List;

@Controller
@RequestMapping("/")
public class UserController {

    @Autowired
    private UserService userService;

//    @GetMapping("userRegistration") //action name --> href
//    public String saveData(){
//        System.out.println("User Registration");
//        return "userRegister";  //jsp file
//    }

    @GetMapping("userRegistration")  //action
    public String showForm(Model model){
        model.addAttribute("userDto", new UserDto());  // empty dto for first time
        return "userRegister"; //jsp file
    }

    @GetMapping("/userRegister")
    public String userRegisterPage() {
        return "userRegister"; // This should match your JSP file name
    }

    @GetMapping("index")
    public String register(){
        return "index";
    }

    @PostMapping("userRegistration")
    public String saveUserDetails(@Valid @ModelAttribute("userDto") UserDto userDto, BindingResult result, Model model){
        System.out.println("Data to Database");
        List<String> errors = new ArrayList<>();
        if(result.hasErrors()){
            for (ObjectError objectError: result.getAllErrors()){
                errors.add(objectError.getDefaultMessage());
            }
            model.addAttribute("allErrors",errors);
            return "userRegister";
        }
        userService.createUser(userDto);
        model.addAttribute("successMessage", "Registered successfully!");
        model.addAttribute("userDto",userDto);
        return "userRegister";

        // enter a valid data

        //hibernate validation
        //service  --> error -- can;t register user +usernmae
        //repo exception occur -- can't register user

    }

    @GetMapping("isEmailExist")
    public ResponseEntity<String> emailExist(@RequestParam ("email") String email){
        if(email!=null){
         UserDto byEmailService =  userService.findEmailRegister(email);
            System.out.println(byEmailService == null);
         if(byEmailService.getId() !=0  ){
             return ResponseEntity.ok("Email Already Exists");
         }
        }
        return ResponseEntity.ok("Email does not Exists");
    }

    @GetMapping("isPhoneExist")
    public ResponseEntity<String> phoneExist(@RequestParam String phone){
        if(phone!= null){
            UserDto byPhoneService = userService.findPhoneRegister(phone);
            System.out.println(byPhoneService == null);
        if(byPhoneService.getId()!=0){
            return ResponseEntity.ok("Phone Number Already Exists ");
        }
        }
        return ResponseEntity.ok("Phone Number does not Exists");
    }


    @GetMapping("loginUser")
    public String loginUser(Model model){
        return "loginUser";
    }

    @PostMapping("loginUser")
    public ResponseEntity<String> userLogin(@RequestParam String emailOrPhone,
                                            @RequestParam String password ,Model model ){
        LoginDto loginDto = userService.findByEmailOrPhone(emailOrPhone,password);  //email exits or not

        //password
        if(loginDto==null){
            return ResponseEntity.ok("Email or Phone Number does not exists");
        }
        else{
            if(loginDto.getPassword().equals(password)){
                userService.userLogin(loginDto);

                model.addAttribute("user",loginDto);
                return ResponseEntity.ok("Success");
            }
            else{
                return ResponseEntity.ok("Password does not Exists");
            }
        }
    }

    @GetMapping("forgotPassword")
    public String forgotPass(Model model){
        return "forgotPassword";
    }


    @GetMapping("store")
    public String store(Model model){
        return "store";
    }




}
