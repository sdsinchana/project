

document.addEventListener("DOMContentLoaded", function () {
    const registerForm = document.getElementById("registerForm");
    const submitBtn = document.getElementById("submitBtn");
    var isFirstName = false;
    var isLastName = false;
    var isEmail = false;
    var isPhoneNumber = false;
    var isDob = false;
    var isCountry = false;
    var isState = false;
    var isCity = false;
    var isPincode = false;
    var isPassword = false;
    var isConfirmPassword = false;

    const firstName = document.getElementById("firstname")

    firstName.addEventListener("blur", function () {
        const fname = firstName.value.trim();
        const errorSpam = document.getElementById("firstnameError");
        if (fname === "") {
            errorSpam.innerText = "First Name is Required";
            return false;
        }
        else if (fname.length < 3) {
            errorSpam.innerText = "First Name must have at least 3 characters";
            return false;
        }
        else {
            errorSpam.innerText = "";
            isFirstName = true;

            return true;
        }

    })


    const lastName = document.getElementById("lastname")

    lastName.addEventListener("blur", function () {
        const lname = lastName.value.trim();
        const errorSpan = document.getElementById("lastnameError");
        if (lname === "") {
            errorSpan.innerText = "Last Name is Required";
            return false;
        }
        else if (lname.length === 0) {
            errorSpan.innerText = "Last Name must have at least 1 character";
            return false;
        }
        else {
            errorSpan.innerText = "";
            isLastName = true;
           return true;
        }

        console.log(lname);
    })


    const email = document.getElementById("email")

    email.addEventListener("bl
    ur",async function () {
        const em = email.value.trim();
        const errorSpan = document.getElementById("emailError");
        if (em === "") {
            errorSpan.innerText = "Email is Required";
            return false;
        }
        else if (!em.includes("@") || !em.includes(".")) {
            errorSpan.innerText = "Invalid email format";
            return false;
        }
        else {

            isEmail = true;
            const result =await fetch(`http://localhost:8080/pet-shop/isEmailExist?email=${em}`);
            const value = await result.text();

            console.log(result)
            if(value==="Email Already Exists"){
                errorSpan.innerText = "Email Already Exists";
            }
            errorSpan.innerText = "";
            }
        return true;

    })


    const phNo = document.getElementById("phno")

    phNo.addEventListener("blur", function () {
        const phone = phNo.value.trim();
        const errorSpan = document.getElementById("phonenumberError");
        if (phone === "") {
            errorSpan.innerText = "Phone Number is Required";
            return false;
        }
        else if (phone.length != 10) {
            errorSpan.innerText = "Phone Number must be exactly 10 digits";
            return false;
        }
        else if (!/^\d+$/.test(phone)) {
            errorSpan.innerText = "Phone number must be digits only";
            return false;
        }
        else if (phone[0] < '6' || phone[0] > '9') {
            errorSpan.innerText = "Phone  Number must be starting with 6,7,8 or 9";
            return false;
        }
        else {
            errorSpan.innerText = "";
            isPhoneNumber = true;
            return true;
        }
    })


    const dob = document.getElementById("dob")

    const today = new Date();
    dob.setAttribute("max", today.toISOString().split("T")[0]);
    dob.addEventListener("input", function () {
        const db = dob.value.trim();
        const errorSpan = document.getElementById("dobError");

        if (!db) {
            errorSpan.innerText = "DOB is Required";
            return false;
        }



        else {
            errorSpan.innerText = "";
            isDob = true;
            return true;

        }
    })

    const coun = document.getElementById("country")

    coun.addEventListener("blur", function () {
        const country = coun.value.trim();
        const errorSpam = document.getElementById("countryError");
        if (country === "") {
            errorSpam.innerText = "Country is Required";
            return false;
        }
        else if (country.length < 3) {
            errorSpam.innerText = "Country must have at least 3 characters";
            return false;
        }
        else {
            errorSpam.innerText = "";
            isCountry = true;
           return true;
        }
    })

    const st = document.getElementById("state");

    st.addEventListener("blur", function () {
        const state = st.value.trim();
        const errorSpam = document.getElementById("stateError");
        if (state === "") {
            errorSpam.innerText = "State is Required";
            return false;
        }
        else if (state.length < 3) {
            errorSpam.innerText = "State must have at least 3 characters";
            return false;
        }
        else {
            errorSpam.innerText = "";
            isState = true;
            return true;
        }

    });


    const cty = document.getElementById("city")

    cty.addEventListener("blur", function () {
        const city = cty.value.trim();
        const errorSpam = document.getElementById("cityError");
        if (city === "") {
            errorSpam.innerText = "City is Required";
            return false;
        }
        else if (city.length < 3) {
            errorSpam.innerText = "City must have at least 3 characters";
            return false;
        }
        else {
            errorSpam.innerText = "";
            isCity = true;
            return true;
        }

    })


    const cde = document.getElementById("pincode")

    cde.addEventListener("blur", function () {
        const code = cde.value.trim();
        const errorSpam = document.getElementById("pincodeError");
        if (code === "") {
            errorSpam.innerText = "Pincode is Required";
            return false;
        }
        else if (code.length !== 6) {
            errorSpam.innerText = "Pincode must have exactly 6 digits";
            return false;
        }
        else {
            errorSpam.innerText = "";
            isPincode = true;
            return true;
        }

    })

    const pd = document.getElementById("password")

    pd.addEventListener("blur", function () {
        const password = pd.value.trim();
        const errorSpan = document.getElementById("passwordError");

        if (password === "") {
            errorSpan.innerText = "Password is required";
            return false;
        }
        else if (password.length < 6) {
            errorSpan.innerText = "Password must be at least 6 characters";
            return false;
        }
        else {
            errorSpan.innerText = "";
            isPassword = true;
            return true;
        }
    })

    const cpd = document.getElementById("confirmpassword")

    cpd.addEventListener("input", function () {
        const confirmPassword = cpd.value.trim();
        const errorSpan = document.getElementById("confirmpasswordError");

        if (confirmPassword === "") {
            errorSpan.innerText = "Please confirm your password";
            return false;
        }
        else if (pd.value.trim() !== confirmPassword) {
            errorSpan.innerText = "Password does not match with Confirm Password";
            return false;
        }
        else {
            errorSpan.innerText = "";
            isConfirmPassword = true;
           return true;
        }
    })


    registerForm.addEventListener("input", function () {
       var isValid = isFirstName && isLastName && isEmail && isPhoneNumber && isDob && isCountry && isState && isCity && isPincode && isPassword && isConfirmPassword;

        console.log(isValid);
        submitBtn.disabled = !isValid;

    });

});




