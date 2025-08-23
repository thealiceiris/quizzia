import 'package:flutter/material.dart';
import 'package:quizzia/core/sizing/sizes.dart';
import 'package:quizzia/core/theme/appcolors.dart';
import 'package:quizzia/core/theme/apptheme.dart';

class GenericButton extends StatelessWidget {
  final String label;
  final Color? color;
  final bool isActive;
  final double? width;
  final double? height;
  final Color? textColor;
  final double? borderRadius;
  final void Function()? onTap;
  final bool hasBorder;
  final Color? borderColor;
  final FontWeight? fontWeight;

  const GenericButton({
    super.key,
    this.width,
    this.color,
    this.height,
    this.textColor,
    this.borderRadius,
    required this.onTap,
    required this.label,
    required this.isActive,
    this.hasBorder = false,
    this.borderColor,
    this.fontWeight,
  });

  @override
  Widget build(BuildContext context) {
    VoidCallback? buttonOnTap;
    if (isActive) {
      buttonOnTap = onTap;
    } else {
      buttonOnTap = null;
    }

    Color backgroundColor;
    if (isActive) {
      backgroundColor = color ?? quizziaOrange;
    } else {
      backgroundColor = quizziaInactive;
    }

    Border? containerBorder;
    if (hasBorder) {
      containerBorder = Border.all(color: borderColor ?? quizziaInactive);
    } else {
      containerBorder = null;
    }

    return GestureDetector(
      onTap: buttonOnTap,
      child: Container(
        height: height ?? Sizes.height(context, 0.06),
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(borderRadius ?? 8),
          border: containerBorder,
        ),
        child: Center(
          child: Text(
            label,
            style: AppTheme.lightTheme.textTheme.bodySmall!.copyWith(
              color: textColor ?? quizziaWhite,
              fontWeight: fontWeight ?? FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }
}
