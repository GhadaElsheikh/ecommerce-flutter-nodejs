import 'package:client/core/theme/text_styles.dart';
import 'package:flutter/material.dart';

class FormFieldLabel extends StatelessWidget {
  final String text;

  const FormFieldLabel({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          ' $text',
          style: TextStyles.heading6,
        ),
      ],
    );
  }
}
