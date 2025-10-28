import 'package:chat/chat.dart';
import 'package:chat/core/resources/route_manger/route_manger.dart';
import 'package:chat/core/services/provider/config_provider.dart';
import 'package:chat/presentation/onBoarding/storage/local_storage.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'core/services/presence_service.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  ConfigProvider configProvider = ConfigProvider();
  await configProvider.getTheme();

  String initialRoute = RouteManger.onboarding;


  bool onboardingCompleted = await OnboardingStorage.isOnboardingCompleted();
  if (onboardingCompleted) {
    initialRoute = RouteManger.login;
  }
  final token = await ConfigProvider.getToken();
  if (token.isNotEmpty) {
    initialRoute = RouteManger.home;
  }

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseAuth.instance.authStateChanges().listen((user) {
    if (user != null) {
      PresenceService.initPresence();
    }
  });

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => ConfigProvider()),
      ],
      builder: (context, child) =>ChatApp(initialRoute: initialRoute) ,
    ),
  );
}
