import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart'; // <-- needed for SvgPicture
import 'package:quizzia/core/sizing/sizes.dart';
import 'package:quizzia/core/spacing/spacing.dart';
import 'package:quizzia/core/theme/appcolors.dart';

class GenericCategoryCard extends StatelessWidget {
  final String? label, image, svg;
  final Color? color;
  final double? width, height;
  final void Function()? onTap;

  const GenericCategoryCard({
    super.key,
    required this.label,
    this.image,
    this.svg,
    this.color,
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
        width: width ?? Sizes.width(context, 0.174),
        height: height,
        decoration: BoxDecoration(
          color: color ?? quizziaOrange,
          borderRadius: BorderRadius.circular(Sizes.height(context, 0.012)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (image != null)
              Image.asset(image!, fit: BoxFit.contain)
            else if (svg != null)
              SvgPicture.asset(svg!, fit: BoxFit.contain)
            else
              const Icon(Icons.category, color: Colors.white, size: 40), 

            Space.height(context, 0.010),

            Text(
              label ?? '',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: quizziaBlack,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
