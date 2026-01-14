import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tgp_farm_app_flutter_backend/core/config/app_constants.dart';
import 'package:tgp_farm_app_flutter_backend/core/layout/spacing.dart';
import 'package:tgp_farm_app_flutter_backend/models/registerModel.dart';
import 'package:tgp_farm_app_flutter_backend/providers/register_provider.dart';
import 'package:tgp_farm_app_flutter_backend/widgets/clickables/custom_button.dart';
import 'package:tgp_farm_app_flutter_backend/widgets/text_fields/custom_text_field.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  bool isFarmer = true;

  final TextEditingController nameController = TextEditingController(
    text: kDebugMode ? "fafo" : "",
  );
  final TextEditingController emailController = TextEditingController(
    text: kDebugMode ? "fafo@mail.com" : "",
  );
  final TextEditingController phoneController = TextEditingController(
    text: kDebugMode ? "0921234567" : "",
  );
  final TextEditingController addressController = TextEditingController(
    text: kDebugMode ? "Benghazi" : "",
  );
  final TextEditingController passwordController = TextEditingController(
    text: kDebugMode ? "1234" : "",
  );
  final TextEditingController businessNameController = TextEditingController(
    text: kDebugMode ? "Orgname" : "",
  );

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    addressController.dispose();
    passwordController.dispose();
    businessNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final regProvider = Provider.of<RegisterProvider>(context);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const VerticalSpace(8),

              Text(
                'Create Account',
                style: kHeadingStyle.copyWith(fontSize: 32),
              ),
              const VerticalSpace(3),

              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => isFarmer = true),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: isFarmer ? kMainColor : kTextFieldBackground,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            "Farmer",
                            style: kButtonTextStyle.copyWith(
                              color: isFarmer ? Colors.white : kTextColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => isFarmer = false),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: !isFarmer ? kMainColor : kTextFieldBackground,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            "Customer",
                            style: kButtonTextStyle.copyWith(
                              color: !isFarmer ? Colors.white : kTextColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const VerticalSpace(4),

              CustomFormField(
                controller: nameController,
                hintText: 'Full Name',
                suffixIcon: Icons.person,
              ),
              const VerticalSpace(2),
              CustomFormField(
                controller: emailController,
                hintText: 'Email',
                suffixIcon: Icons.email,
                keyboardType: TextInputType.emailAddress,
              ),
              const VerticalSpace(2),
              CustomFormField(
                controller: phoneController,
                hintText: 'Phone Number',
                suffixIcon: Icons.phone,
                keyboardType: TextInputType.phone,
              ),
              const VerticalSpace(2),

              if (isFarmer) ...[
                CustomFormField(
                  controller: businessNameController,
                  hintText: 'Farm Name',
                  suffixIcon: Icons.agriculture,
                ),
                const VerticalSpace(2),
                CustomFormField(
                  controller: addressController,
                  hintText: 'Farm Location',
                  suffixIcon: Icons.location_on,
                ),
              ] else ...[
                CustomFormField(
                  controller: addressController,
                  hintText: 'Your Address',
                  suffixIcon: Icons.location_city,
                ),
              ],

              const VerticalSpace(2),
              CustomFormField(
                controller: passwordController,
                hintText: 'Password',
                suffixIcon: Icons.lock,
                isPassword: true,
              ),

              const VerticalSpace(5),

              CustomButton(
                text: regProvider.isLoading ? 'Processing...' : 'Register',
                onTap: () async {
                  if (nameController.text.isEmpty ||
                      emailController.text.isEmpty ||
                      passwordController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Please fill all required fields",
                          style: kButtonTextStyle.copyWith(color: Colors.white),
                        ),
                        backgroundColor: kWarning,
                      ),
                    );
                    return;
                  }

                  RegisterModel result;
                  if (isFarmer) {
                    result = await regProvider.registerFarmer({
                      'name': nameController.text.trim(),
                      'email': emailController.text.trim(),
                      'password': passwordController.text,
                      'phone': phoneController.text,
                      'address': addressController.text,
                      'business_name': businessNameController.text,
                      'has_delivery': "1",
                    });
                  } else {
                    result = await regProvider.registerCustomer({
                      'name': nameController.text.trim(),
                      'email': emailController.text.trim(),
                      'password': passwordController.text,
                      'phone': phoneController.text,
                      'address': addressController.text,
                    });
                  }

                  if (result.success) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          result.message.isNotEmpty
                              ? result.message
                              : "Registration successful",
                          style: kButtonTextStyle.copyWith(color: Colors.white),
                        ),
                        backgroundColor: kMainColor,
                      ),
                    );
                    Navigator.pop(context);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          result.message.isNotEmpty
                              ? result.message
                              : "Registration failed",
                          style: kButtonTextStyle.copyWith(color: Colors.white),
                        ),
                        backgroundColor: kWarning,
                      ),
                    );
                  }
                },
              ),

              const VerticalSpace(2),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: kSubHeadingStyle.copyWith(color: kGary),
                  ),
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Text(
                      "Login",
                      style: kButtonTextStyle.copyWith(
                        color: kMainColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const VerticalSpace(3),
            ],
          ),
        ),
      ),
    );
  }
}
