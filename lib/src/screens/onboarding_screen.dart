import 'package:flutter/material.dart';
import 'package:quizzia/assets/images/image_name_constants.dart';
import 'package:quizzia/core/sizing/sizes.dart';
import 'package:quizzia/core/theme/appcolors.dart';
import 'package:quizzia/core/widgets/default_generic_button.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: Alignment.topCenter,
                child: Image.asset(
                  ImageNameConstants.quizziaLandingImage,
                  // width: Sizes.width(context, 0.8),
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(height: Sizes.height(context, 0.0237)),
              Text(
                'Quizzia helps you challenge and assess your knowledge in any field of study.',
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  color: quizziaBlack,
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: Sizes.height(context, 0.024)),
              Text(
                'We’ve got various categories of quizzes, including mathematics, science, anime, books, music and so much more. Let’s get started now.',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: quizziaBlack,
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: Sizes.height(context, 0.22)),

              GenericButton(
                onTap: () {},
                label: 'Get Started',
                fontWeight: FontWeight.bold,
                color: quizziaOrange,
                textColor: quizziaWhite,
                isActive: true,
                height: Sizes.height(context, 0.066),
                width: double.infinity,
                borderRadius: 10,
              ),

              SizedBox(height: Sizes.height(context, 0.02)),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: TextStyle(color: quizziaBlack, fontSize: 12),
                  children: [
                    TextSpan(
                      text: 'By clicking Get Started, you agree to our ',
                    ),
                    TextSpan(
                      text: 'Terms of Service',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: ' and '),
                    TextSpan(
                      text: 'Privacy Policy.',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
