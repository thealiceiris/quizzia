import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quizzia/core/sizing/sizes.dart';
import 'package:quizzia/core/theme/appcolors.dart';
import 'package:quizzia/core/theme/apptheme.dart';
import 'package:quizzia/core/widgets/default_generic_button.dart';
import 'package:quizzia/quiz_dialog_impl_outline/quizsettings_provider.dart';

class QuizDialog extends StatefulWidget {
  const QuizDialog({super.key});

  @override
  State<QuizDialog> createState() => _QuizDialogState();
}

class _QuizDialogState extends State<QuizDialog> {
  final List<String> difficulty = ["Easy", "Medium", "Hard"];
  int questionCount = 5;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: quizziaWhite,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      insetPadding: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Quiz Settings',
                  style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                InkWell(
                  onTap: () => Navigator.pop(context),
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      shape: const CircleBorder(),
                      side: const BorderSide(color: quizziaOrange),
                      padding: const EdgeInsets.all(4),
                      minimumSize: const Size(30, 30),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Icon(
                      Icons.close,
                      color: quizziaOrange,
                      size: 20,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: Sizes.height(context, 0.02)),

            Text(
              'How many questions would you like?',
              style: AppTheme.lightTheme.textTheme.bodySmall,
            ),
            SizedBox(height: Sizes.height(context, 0.02)),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: _counterButton(
                    icon: Icons.remove,
                    onPressed: () {
                      setState(() {
                        if (questionCount > 1) questionCount--;
                      });
                    },
                  ),
                ),
                Container(
                  width: Sizes.width(context, 0.25),
                  height: Sizes.height(context, 0.070),
                  alignment: Alignment.center,
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  decoration: BoxDecoration(
                    color: quizziaContainerWhite,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    "$questionCount",
                    style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: _counterButton(
                    icon: Icons.add,
                    onPressed: () {
                      setState(() {
                        questionCount++;
                      });
                    },
                  ),
                ),
              ],
            ),
            SizedBox(height: Sizes.height(context, 0.025)),

            Text(
              'Select Difficulty',
              style: AppTheme.lightTheme.textTheme.bodySmall,
            ),
            SizedBox(height: Sizes.height(context, 0.01)),
            DropdownButtonFormField<String>(
              value: context.watch<QuizSettings>().difficulty,
              items: difficulty.map((level) {
                return DropdownMenuItem(value: level, child: Text(level));
              }).toList(),
              onChanged: (value) {
                if (value != null) {
                  context.read<QuizSettings>().setDifficulty(value);
                }
              },
              decoration: InputDecoration(
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: quizziaContainerWhite,
                hintText: 'Select Difficulty',
                hintStyle: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: quizziaGrey,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
              ),
            ),

            SizedBox(height: Sizes.height(context, 0.048)),

            GenericButton(
              onTap: () {},
              label: 'Start Quiz',
              fontWeight: FontWeight.bold,
              color: quizziaOrange,
              textColor: quizziaWhite,
              isActive: true,
              height: Sizes.height(context, 0.066),
              width: double.infinity,
              borderRadius: 10,
            ),
          ],
        ),
      ),
    );
  }

  Widget _counterButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(90, 56),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        side: const BorderSide(color: quizziaOrange, width: 1.5),
      ),
      onPressed: onPressed,
      child: Icon(icon, size: 20, color: quizziaOrange),
    );
  }
}
