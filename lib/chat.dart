import 'package:chat/config/theme/theme_manger.dart';
import 'package:chat/core/resources/route_manger/route_manger.dart';
import 'package:chat/core/services/provider/config_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

class ChatApp extends StatelessWidget {
   const ChatApp({super.key, required this.initialRoute});
  final String initialRoute ;


  @override
  Widget build(BuildContext context) {
    ConfigProvider configProvider=Provider.of<ConfigProvider>(context);

    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          onGenerateRoute:RouteManger.router ,
          initialRoute: initialRoute,
          theme: ThemeManger.light,
          darkTheme: ThemeManger.dark,
          themeMode: configProvider.currentTheme ,




        );
      },

    );
  }
}
