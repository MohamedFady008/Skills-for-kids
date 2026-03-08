import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../items.dart';
import '../login/login.dart';
import 'signup_controller.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    final SignupController controller = Get.put(SignupController());

    double screenWidth = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: const Color(0xff0a1d26),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Center(
            child: SingleChildScrollView(
              child: Form(
                key: controller.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Sign up',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 32,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Name
                    TextFormField(
                      controller: controller.nameController,
                      keyboardType: TextInputType.name,
                      cursorColor: Colors.white,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        fillColor: const Color(0xff1b4b62),
                        prefixIcon: const Icon(
                          Icons.person,
                          color: Color(0xff0a1d26),
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        labelText: "User Name",
                        labelStyle: const TextStyle(color: Colors.white),
                        alignLabelWithHint: false,
                        filled: true,
                      ),
                      textInputAction: TextInputAction.next,
                      validator: controller.validateName,
                    ),
                    const SizedBox(height: 20),
                    // Email
                    TextFormField(
                      controller: controller.emailController,
                      keyboardType: TextInputType.emailAddress,
                      cursorColor: Colors.white,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        fillColor: const Color(0xff1b4b62),
                        prefixIcon: const Icon(
                          Icons.email_rounded,
                          color: Color(0xff0a1d26),
                        ),
                        border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        labelText: "Email",
                        labelStyle: const TextStyle(color: Colors.white),
                        alignLabelWithHint: false,
                        filled: true,
                      ),
                      textInputAction: TextInputAction.next,
                      validator: controller.validateEmail,
                    ),
                    const SizedBox(height: 20),
                    // Password
                    Obx(
                      () => TextFormField(
                        controller: controller.passwordController,
                        obscureText: controller.passwordVisible.value,
                        cursorColor: Colors.white,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          fillColor: const Color(0xff1b4b62),
                          prefixIcon: const Icon(
                            Icons.key_rounded,
                            color: Color(0xff0a1d26),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          labelText: "Password",
                          labelStyle: const TextStyle(color: Colors.white),
                          suffixIcon: IconButton(
                            icon: Icon(
                              controller.passwordVisible.value
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: const Color(0xff0a1d26),
                            ),
                            onPressed: () {
                              controller.passwordVisible.value =
                                  !controller.passwordVisible.value;
                            },
                          ),
                          alignLabelWithHint: false,
                          filled: true,
                        ),
                        keyboardType: TextInputType.visiblePassword,
                        textInputAction: TextInputAction.next,
                        validator: controller.validatePassword,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Confirm Password
                    Obx(
                      () => TextFormField(
                        controller: controller.confirmPasswordController,
                        obscureText: controller.passwordVisible.value,
                        cursorColor: Colors.white,
                        style: const TextStyle(color: Colors.white),
                        decoration: InputDecoration(
                          fillColor: const Color(0xff1b4b62),
                          prefixIcon: const Icon(
                            Icons.key_rounded,
                            color: Color(0xff0a1d26),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(24),
                          ),
                          labelText: "Confirm Password",
                          labelStyle: const TextStyle(color: Colors.white),
                          suffixIcon: IconButton(
                            icon: Icon(
                              controller.passwordVisible.value
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: const Color(0xff0a1d26),
                            ),
                            onPressed: () {
                              controller.passwordVisible.value =
                                  !controller.passwordVisible.value;
                            },
                          ),
                          alignLabelWithHint: false,
                          filled: true,
                        ),
                        keyboardType: TextInputType.visiblePassword,
                        textInputAction: TextInputAction.done,
                        validator: controller.validateConfirmPassword,
                      ),
                    ),
                    const SizedBox(height: 20),
                    // Select City
                    Obx(
                      () => Container(
                        height: 58,
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(25),
                          color: const Color(0xff1b4b62),
                        ),
                        child: Center(
                          child: DropdownButton<String>(
                            value: controller.dropdownValue.value,
                            hint: const Text(
                              'Select City',
                              style: TextStyle(color: Colors.white),
                            ),
                            dropdownColor: const Color(0xff1b4b62),
                            isExpanded: true,
                            underline: const SizedBox(),
                            icon: const Icon(
                              Icons.arrow_drop_down,
                              color: Color(0xff0a1d26),
                            ),
                            onChanged: (String? newValue) {
                              controller.dropdownValue.value = newValue;
                            },
                            items: Item.cities
                                .map<DropdownMenuItem<String>>((String value) {
                              return DropdownMenuItem<String>(
                                value: value,
                                child: Text(
                                  value,
                                  style: const TextStyle(color: Colors.white),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),
                    // Sign Up Button
                    Obx(
                      () => Center(
                        child: Column(
                          children: [
                            TextButton(
                              onPressed: controller.isLoading.value
                                  ? null
                                  : controller.signUp,
                              child: Container(
                                height: screenWidth * 0.15,
                                width: screenWidth * 0.5,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(25),
                                  color: const Color(0xff2c799e),
                                ),
                                child: controller.isLoading.value
                                    ? const Center(
                                        child: CircularProgressIndicator(
                                            color: Colors.white),
                                      )
                                    : const Center(
                                        child: Text(
                                          'Sign up',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 20,
                                            fontWeight: FontWeight.w800,
                                          ),
                                        ),
                                      ),
                              ),
                            ),
                            const SizedBox(height: 20),
                            GestureDetector(
                              onTap: () {
                                Get.offAll(() => const Login());
                              },
                              child: const Text(
                                'Already have an account! Login',
                                style: TextStyle(color: Colors.white),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
