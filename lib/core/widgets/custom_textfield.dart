import 'package:flutter/material.dart';
import 'package:quizzia/core/theme/appcolors.dart';

class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String? label;
  final String? hint;
  final String? Function(String?)? validator;
  final int maxLines;
  final bool alignLabelWithHint;
  final Icon? icon;
  final Color? color;

  const CustomTextFormField({
    super.key,
    required this.controller,
    this.label,
    this.hint,
    this.validator,
    this.maxLines = 1,
    this.alignLabelWithHint = false,
    this.icon, this.color,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      validator: validator,
      decoration: customInputDecoration(
        label: label,
        hint: hint,
        maxLines: maxLines,
        alignLabelWithHint: alignLabelWithHint,
      ),
    );
  }

  InputDecoration customInputDecoration({
    String? label,
    String? hint,
    required int maxLines,
    required bool alignLabelWithHint,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: BorderSide(color: quizziaInactive),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: BorderSide(color: quizziaOrange),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: BorderSide(color: quizziaErrorRed, width: 2.0),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.0),
        borderSide: BorderSide(color: quizziaErrorRed),
      ),
      contentPadding: EdgeInsets.symmetric(
        horizontal: 12.0,
        vertical: maxLines > 1 ? 16.0 : 12.0,
      ),
      alignLabelWithHint: alignLabelWithHint,
    );
  }
}
