import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tgp_farm_app_flutter_backend/core/config/app_constants.dart';
import 'package:tgp_farm_app_flutter_backend/core/layout/size_config.dart';
import 'package:tgp_farm_app_flutter_backend/core/layout/spacing.dart';
import 'package:tgp_farm_app_flutter_backend/providers/login_provider.dart';
import 'package:tgp_farm_app_flutter_backend/screens/auth/register_page.dart';
import 'package:tgp_farm_app_flutter_backend/screens/customer/customer_home_page.dart';
import 'package:tgp_farm_app_flutter_backend/screens/farmer/farm_home_page.dart';
import 'package:tgp_farm_app_flutter_backend/widgets/clickables/custom_button.dart';
import 'package:tgp_farm_app_flutter_backend/widgets/text_fields/custom_text_field.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController(
    text: kDebugMode ? "sami@gmail.com" : "",
  );
  final TextEditingController passwordController = TextEditingController(
    text: kDebugMode ? "1234" : "",
  );

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final authProvider = Provider.of<LoginProvider>(context);

    return Scaffold(
      resizeToAvoidBottomInset: true,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const VerticalSpace(15),
              Text('Login', style: kHeadingStyle),
              const VerticalSpace(2),
              Text('Login Page', style: kSubHeadingStyle),
              const VerticalSpace(6),
              CustomFormField(
                controller: emailController,
                hintText: 'Email',
                suffixIcon: Icons.email,
                inputType: TextInputType.emailAddress,
              ),
              const VerticalSpace(2),
              CustomFormField(
                controller: passwordController,
                hintText: 'Password',
                suffixIcon: Icons.lock,
                isPassword: true,
              ),
              const VerticalSpace(5),
              CustomButton(
                text: authProvider.isLoading ? 'Loading...' : 'Login',
                onTap: () async {
                  if (emailController.text.isEmpty ||
                      passwordController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Fill all fields")),
                    );
                    return;
                  }

                  final result = await authProvider.loginUser(
                    emailController.text,
                    passwordController.text,
                  );

                  if (result.status && result.user != null) {
                    if (result.user!.role == 'farmer') {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const FarmHomePage()),
                      );
                    } else {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const CustomerHomePage(),
                        ),
                      );
                    }
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(result.message ?? "Login Failed")),
                    );
                  }
                },
              ),
              const VerticalSpace(3),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Don't have an account? "),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const RegisterPage()),
                      );
                    },
                    child: const Text(
                      "Register Now",
                      style: TextStyle(
                        color: kMainColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
