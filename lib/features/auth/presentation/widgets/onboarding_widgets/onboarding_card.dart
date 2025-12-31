import 'package:flutter/material.dart';
import 'package:flutter_scalify/responsive_scale/responsive_extensions.dart';
import 'onboarding_image.dart';
import 'onboarding_title.dart';
import 'onboarding_description.dart';

class OnboardingCard extends StatelessWidget {
  final String imagePath;
  final String title;
  final String description;

  const OnboardingCard({
    super.key,
    required this.imagePath,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          
          // Image
          OnboardingImage(imagePath: imagePath),
          
           SizedBox(height: 40..sbh),
          
          // Title
          OnboardingTitle(title: title),
          
          SizedBox(height: 8..sbh),
          
          // Description
          OnboardingDescription(description: description),


        ],
      ),
    );
  }
}
