import 'package:flutter/material.dart';
import 'package:quizzia/core/sizing/sizes.dart';
import 'package:quizzia/core/theme/appcolors.dart';
import 'package:quizzia/core/theme/apptheme.dart';

class GenericAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String label;
  final String? image;
  final VoidCallback? onBackPressed;
  final List<Widget>? actions;
  final bool showBackButton;
  final Color? backgroundColor;
  final Color? textColor;

  const GenericAppbar({
    super.key,
    required this.label,
    this.image,
    this.onBackPressed,
    this.actions,
    this.showBackButton = true,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
     TextTheme appTextTheme = AppTheme.lightTheme.textTheme; 
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: backgroundColor ?? Colors.transparent,
      elevation: 0,
      titleSpacing: 0.5,
      leading: showBackButton
          ? IconButton(
              icon: Icon(Icons.arrow_back, color: textColor ?? quizziaBlack),
              onPressed: onBackPressed ?? () => Navigator.pop(context),
            )
          : null,
      title: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            if (image != null) ...[
              CircleAvatar(
                radius: 15,
                backgroundColor: quizziaInactive,
                child: ClipOval(
                  child: Image.asset(
                    image!,
                    width: Sizes.width(context, 0.40),
                    height: Sizes.height(context, 0.40),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: Sizes.width(context, 0.012)),
            ],
            Expanded(
              child: Text(
                label,
                style: appTextTheme.bodyMedium?.copyWith(
                  color: textColor ?? quizziaBlack,
                  fontWeight: FontWeight.w600,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
      actions: actions,
      centerTitle: false,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
