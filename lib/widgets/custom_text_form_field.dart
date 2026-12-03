import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool obseucre;
  final TextEditingController controller;

  const CustomTextFormField({
    super.key,
    required this.icon,
    required this.label,
    required this.obseucre,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        fillColor: Colors.grey[300],
        filled: true,
        border: OutlineInputBorder(
          borderRadius: .circular(40),
          borderSide: .none,
        ),
        labelText: label,
      ),
      controller: controller,
      validator: (value) {
        if (value!.isEmpty) {
          return "Enter valid Data";
        }
        if (label == "Email" && !value.contains("@")) {
          return "Enter valid Email";
        }
        return null;
      },
      obscureText: obseucre,
    );
  }
}
