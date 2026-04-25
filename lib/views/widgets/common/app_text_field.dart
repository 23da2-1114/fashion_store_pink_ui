import 'package:flutter/material.dart';
class AppTextField extends StatelessWidget {
  final String hintText; final IconData prefixIcon; final bool obscureText; final String? Function(String?)? validator;
  const AppTextField({super.key, required this.hintText, required this.prefixIcon, this.obscureText = false, this.validator});
  @override
  Widget build(BuildContext context) => TextFormField(
    obscureText: obscureText, validator: validator,
    decoration: InputDecoration(hintText: hintText, prefixIcon: Icon(prefixIcon)),
  );
}
