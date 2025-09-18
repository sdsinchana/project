package com.xworkz.petapp.util;

import java.util.Random;

public class OtpGeneratorUtil implements OtpGenerator{



    @Override
    public String getOtp() {
        Random random = new Random();
        int randomOtp = random.nextInt(999999);
        return String.valueOf(randomOtp);

    }

}
