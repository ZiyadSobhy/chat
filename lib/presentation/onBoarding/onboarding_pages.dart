import 'package:chat/core/resources/route_manger/route_manger.dart';
import 'package:chat/presentation/onBoarding/onboarding_model.dart';
import 'package:chat/presentation/onBoarding/storage/local_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'onboarding_page.dart';

class OnboardingPages extends StatelessWidget {
  const OnboardingPages({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingPage(
      done: () {
        OnboardingStorage.saveOnboardingCompleted();
        Navigator.pushNamed(context, RouteManger.register);
      },
      pages: [
        OnboardingModel(
          title: 'Welcome',
          body:
              'Welcome to ChatConnect, your go-to app for seamless and secure communication. Connect with friends, family, and colleagues effortlessly.',
          image: Center(
            child: Icon(
              Icons.mobile_friendly,
              size: 120.sp,
              color: Colors.purple,
            ),
          ),
        ),
        OnboardingModel(
          title: 'Create Groups',
          body:
              'Start group chats, share updates, and stay connected with your community in real-time.',
          image: Center(
            child: Icon(Icons.group, size: 120.sp, color: Colors.purple),
          ),
        ),
        OnboardingModel(
          title: 'Privacy First',
          body:
              'Your chats are end-to-end encrypted, ensuring your conversations remain private and secure.',
          image: Center(
            child: Icon(Icons.lock, size: 120.sp, color: Colors.purple),
          ),
        ),
      ],
    );
  }
}
