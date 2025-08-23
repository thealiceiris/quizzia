import 'package:flutter/material.dart';
import 'package:quizzia/assets/images/image_name_constants.dart';
import 'package:quizzia/core/theme/appcolors.dart';


class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: quizziaOrange,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(ImageNameConstants.quizziaSplash),
            Text(
              'Quizzia',
              style: Theme.of(
                context,
              ).textTheme.displaySmall?.copyWith(color: quizziaBlack),
            ),
          ],
        ),
      ),
      bottomSheet: Container(
        color: quizziaOrange,
        padding: EdgeInsets.all(20),
        child: Text("Developed by Alice."),
        
      ),
    );
  }
}
