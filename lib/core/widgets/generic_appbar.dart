import 'package:flutter/material.dart';
import 'package:quizzia/core/sizing/sizes.dart';
import 'package:quizzia/core/theme/appcolors.dart';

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
    return AppBar(
      backgroundColor: backgroundColor ?? Colors.transparent,
      elevation: 0,
      titleSpacing: 0.5,
      leading: showBackButton
          ? IconButton(
              icon: Icon(Icons.arrow_back, color: textColor ?? quizziaBlack),
              onPressed: onBackPressed ?? () => Navigator.pop(context),
            )
          : null,
      title: Row(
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
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: textColor ?? quizziaBlack,
                fontWeight: FontWeight.w600,
              ),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      actions: actions,
      centerTitle: false,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
