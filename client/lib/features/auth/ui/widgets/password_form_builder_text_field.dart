import 'package:flutter/material.dart';
import 'package:flutter_form_builder/flutter_form_builder.dart';

class PasswordFormBuilderTextField extends StatefulWidget {
  const PasswordFormBuilderTextField({
    super.key,
    required this.name,
    required this.validator,
  });
  final String name;
  final String? Function(String?) validator;

  @override
  State<PasswordFormBuilderTextField> createState() =>
      _PasswordFormBuilderTextFieldState();
}

class _PasswordFormBuilderTextFieldState
    extends State<PasswordFormBuilderTextField> {
  bool isPasswordObscure = true;

  @override
  Widget build(BuildContext context) {
    return FormBuilderTextField(
      decoration: InputDecoration(
        suffixIcon: GestureDetector(
          onTap: () {
            setState(() {
              isPasswordObscure = !isPasswordObscure;
            });
          },
          child: Icon(
            isPasswordObscure
                ? Icons.visibility_off_outlined
                : Icons.visibility_outlined,
          ),
        ),
      ),
      name: widget.name,
      validator: widget.validator,
      obscureText: isPasswordObscure,
    );
  }
}
