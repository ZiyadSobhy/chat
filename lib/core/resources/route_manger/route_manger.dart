import 'package:chat/core/resources/color_manger/color_manger.dart';
import 'package:chat/core/resources/font_manger/font_manger.dart';
import 'package:chat/presentation/authentication/forget_password/forget_password.dart';
import 'package:chat/presentation/authentication/login/login.dart';
import 'package:chat/presentation/authentication/register/register.dart';
import 'package:chat/presentation/conversation/conversation_contact.dart';
import 'package:chat/presentation/conversation/conversation_group.dart';
import 'package:chat/presentation/conversation/create_group/create_group.dart';
import 'package:chat/presentation/main_layout/home.dart';
import 'package:chat/presentation/onBoarding/onboarding_pages.dart';
import 'package:flutter/material.dart';

class RouteManger {
  static const String home = '/home';
  static const String login = '/login';
  static const String register = '/register';
  static const String forgetPassword = '/forgetPassword';
  static const String onboarding = '/onboarding';
  static const String conversationContact='/conversationContact';
  static const String conversationGroup='/conversationGroup';
  static const String createGroup='/createGroup';

  static Route router(RouteSettings setting) {
    switch (setting.name) {
      case home:
        return MaterialPageRoute(builder: (context) => Home());

      case login:
        return MaterialPageRoute(builder: (context) => Login());
      case register:
        return MaterialPageRoute(builder: (context) => Register());

      case forgetPassword:
        return MaterialPageRoute(builder: (context) => ForgetPassword());
      case onboarding:
        return MaterialPageRoute(builder: (context) => OnboardingPages());
      case conversationContact:
        return MaterialPageRoute(builder: (context) => ConversationContact(),settings: setting);

      case conversationGroup:
        return MaterialPageRoute(builder: (context) => ConversationGroup(),settings: setting);
      case createGroup:
        return MaterialPageRoute(builder: (context) => CreateGroup(),);
      default:
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            body: Center(
              child: Text(
                'No Route Found',
                style: TextStyle(
                  color: ColorManager.red,
                  fontWeight: FontWeightManger.extraBold,
                  fontSize: FontSizeManger.fontSize22,
                ),
              ),
            ),
          ),
        );
    }
  }
}
