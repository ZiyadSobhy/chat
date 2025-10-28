import 'package:flutter/cupertino.dart';

class OnboardingModel {
  final String title;

  final String body;
  final Widget? image;

  OnboardingModel({
    required this.title,
    required this.body,
     this.image,
  });
}
