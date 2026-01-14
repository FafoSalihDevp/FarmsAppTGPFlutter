import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:tgp_farm_app_flutter_backend/core/config/app_constants.dart';

class CustomFormField extends StatelessWidget {
  final String hintText;
  final IconData? suffixIcon;
  final bool isPassword;
  final TextInputType? keyboardType;
  final TextInputType? inputType;
  final TextEditingController? controller;

  const CustomFormField({
    super.key,
    required this.hintText,
    this.suffixIcon,
    this.isPassword = false,
    this.keyboardType,
    this.inputType,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      keyboardType: inputType,
      inputFormatters:
          inputType == TextInputType.number || inputType == TextInputType.phone
          ? [FilteringTextInputFormatter.digitsOnly]
          : null,
      decoration: InputDecoration(
        hintText: hintText,
        suffixIcon: suffixIcon != null
            ? Icon(suffixIcon, color: kMainColor)
            : null,
        filled: true,
        fillColor: kTextFieldBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 16,
        ),
      ),
      style: const TextStyle(fontFamily: 'Poppins', color: kTextColor),
    );
  }
}
