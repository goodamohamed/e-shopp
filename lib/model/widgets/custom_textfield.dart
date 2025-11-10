// widgets/custom_textfield.dart
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final IconData icon;
  final String? Function(String?)? validator; // أضفنا الـ validator

  const CustomTextField({
    super.key,
    required this.controller,
    required this.hintText,
    this.obscureText = false,
    required this.icon,
    this.validator, // جعلناه اختياري
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextFormField( // غيرنا لـ TextFormField علشان يدعم الـ validation
        controller: controller,
        obscureText: obscureText,
        validator: validator, // ربطنا الـ validator
        decoration: InputDecoration(
          hintText: hintText,
          hintStyle: TextStyle(
            color: Colors.grey[600],
            fontSize: 16,
          ),
          prefixIcon: Icon(
            icon,
            color: Colors.grey[600],
            size: 20,
          ),
          border: OutlineInputBorder(
            borderSide: BorderSide(
              color: Colors.grey[300]!,
              width: 1.0,
            ),
            borderRadius: BorderRadius.all(
              Radius.circular(12),
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Color(0xFF0066FF),
              width: 1.5,
            ),
            borderRadius: BorderRadius.all(
              Radius.circular(12),
            ),
          ),
          errorBorder: OutlineInputBorder( // حدود عند الخطأ
            borderSide: BorderSide(
              color: Colors.red,
              width: 1.5,
            ),
            borderRadius: BorderRadius.all(
              Radius.circular(12),
            ),
          ),
          focusedErrorBorder: OutlineInputBorder( // حدود عند التركيز مع خطأ
            borderSide: BorderSide(
              color: Colors.red,
              width: 1.5,
            ),
            borderRadius: BorderRadius.all(
              Radius.circular(12),
            ),
          ),
          contentPadding: EdgeInsets.all(16),
          filled: true,
          fillColor: Colors.grey[50],
        ),
        style: TextStyle(
          color: Colors.black87,
          fontSize: 16,
        ),
      ),
    );
  }
}