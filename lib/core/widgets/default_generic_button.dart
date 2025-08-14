import 'package:flutter/material.dart';
import 'package:quizzia/core/sizing/sizes.dart';
import 'package:quizzia/core/theme/appcolors.dart';


class DefaultGenericButton extends StatelessWidget {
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
  const DefaultGenericButton({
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
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      // ! button functionality
      onTap: isActive ? onTap : null,
      child: Container(
        height: height ?? Sizes.height(context, 0.06),
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          color: isActive ? color ?? quizziaOrange : quizziaInactive,
          borderRadius: BorderRadius.circular(
            Sizes.height(context, borderRadius ?? 0.0006),
          ),
          border: hasBorder
              ? Border.all(color: borderColor ?? quizziaInactive)
              : null,
        ),
        child: Center(
          child: Text(label, 
          style: width != null
          ? Theme.of(context).textTheme.displaySmall!.copyWith(
            color: textColor ??quizziaWhite,
            fontSize: height != null ? 14:16,
            fontWeight: FontWeight.w500
          )
          :Theme.of(context).textTheme.displayMedium!.copyWith(
            color: textColor ?? quizziaWhite,
            fontWeight: FontWeight.w500
          )
          ) 
        ),
      ),
    );
  }
}
