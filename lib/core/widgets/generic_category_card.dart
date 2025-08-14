import 'package:flutter/material.dart';
import 'package:quizzia/core/sizing/sizes.dart';
import 'package:quizzia/core/spacing/spacing.dart';


class GenericCategoryCard extends StatelessWidget {
  final String label, color, image;
  final double? width, height;
  final void Function()? onTap;

  const GenericCategoryCard({
    super.key,
    required this.label,
    required this.image,
    required this.color,
    this.width,
    this.height,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: Sizes.width(context, 0.016),
          vertical: Sizes.height(context, 0.016),
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(Sizes.height(context, 0.012)),
        ),
        width: Sizes.width(context, 0.174),
        child: Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(image),
                Space.height(context, 0.010),
                Column(crossAxisAlignment: CrossAxisAlignment.center),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
