import 'package:chat/core/resources/color_manger/color_manger.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/resources/font_manger/font_manger.dart';

class ThemeManger {
  static ThemeData light = ThemeData(

    scaffoldBackgroundColor: ColorManager.white,

    drawerTheme: DrawerThemeData(
      backgroundColor: ColorManager.white,

    ),

    appBarTheme: AppBarTheme(
      actionsIconTheme: IconThemeData(color: ColorManager.black, size: 22.sp),
      backgroundColor: ColorManager.white,

      elevation: 0,
      iconTheme: IconThemeData(color: ColorManager.black, size: 22.sp),
      titleTextStyle: TextStyle(
        color: ColorManager.black,
        fontSize: FontSizeManger.fontSize20,
        fontWeight: FontWeightManger.bold,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorManager.purple,
        foregroundColor: ColorManager.white,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: ColorManager.purpleB2),
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(
        color: ColorManager.black,
        fontSize: FontSizeManger.fontSize16,
        fontWeight: FontWeightManger.regular,
      ),
      bodySmall: TextStyle(
        color: ColorManager.white,
        fontSize: FontSizeManger.fontSize14,
        fontWeight: FontWeightManger.medium,
      ),
      displaySmall: TextStyle(
        color: ColorManager.purple,
        fontSize: FontSizeManger.fontSize14,
        fontWeight: FontWeightManger.medium,
      ),
      displayMedium: TextStyle(
        color: ColorManager.black,
        fontSize: FontSizeManger.fontSize14,
        fontWeight: FontWeightManger.regular,
      ),
      titleSmall: TextStyle(
        color: ColorManager.black,
        fontSize: FontSizeManger.fontSize12,
        fontWeight: FontWeightManger.regular,
      ),

      bodyLarge: TextStyle(
        color: ColorManager.black,
        fontSize: FontSizeManger.fontSize20,
        fontWeight: FontWeightManger.extraBold,
      ),
      titleMedium: TextStyle(
        color: ColorManager.black,
        fontSize: FontSizeManger.fontSize14,
        fontWeight: FontWeightManger.medium,
      ),
      displayLarge: TextStyle(
        color: ColorManager.black,
        fontSize: FontSizeManger.fontSize16,
        fontWeight: FontWeightManger.medium,
      ),
      labelSmall: TextStyle(
        color: ColorManager.white,
        fontSize: FontSizeManger.fontSize12,
        fontWeight: FontWeightManger.regular,),
      labelMedium: TextStyle(
        color: ColorManager.red,
        fontSize: FontSizeManger.fontSize16,
        fontWeight: FontWeightManger.regular,),
      headlineSmall: TextStyle(
        color: ColorManager.black,
        fontSize: FontSizeManger.fontSize12,
        fontWeight: FontWeightManger.regular,
      ),
        headlineLarge: TextStyle(
          color: ColorManager.white,
          fontSize: FontSizeManger.fontSize16,
          fontWeight: FontWeightManger.bold,),

      labelLarge: TextStyle(
        color: ColorManager.black,
        fontSize: FontSizeManger.fontSize18,
        fontWeight: FontWeightManger.regular,),
        headlineMedium: TextStyle(
          color: Colors.black,
          fontSize: FontSizeManger.fontSize16,
          fontWeight: FontWeightManger.bold,
        ),
      titleLarge: TextStyle(
        color: ColorManager.black,
        fontSize: FontSizeManger.fontSize12,
        fontWeight: FontWeightManger.bold,

    ),


    ),

    iconTheme: IconThemeData(color: ColorManager.purple, size: 22.sp),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(
        color: ColorManager.black,
        fontSize: FontSizeManger.fontSize14,
      ),

      border: InputBorder.none,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(32.r),
        borderSide: BorderSide(color: ColorManager.grey.withValues(alpha: 0.3)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(32.r),
        borderSide: BorderSide(color: ColorManager.grey.withValues(alpha: 0.3)),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(32.r),
        borderSide: BorderSide(color: ColorManager.red),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(32.r),
        borderSide: BorderSide(color: ColorManager.red),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        shadowColor: ColorManager.purple,
        backgroundColor: ColorManager.purple,
        foregroundColor: ColorManager.white,

      ),
    ),
    tabBarTheme: TabBarThemeData(

      labelColor: ColorManager.purple,
      unselectedLabelColor: ColorManager.grey,
      indicatorSize: TabBarIndicatorSize.tab,
      indicator: UnderlineTabIndicator(
        borderSide: BorderSide(color: ColorManager.purple, width: 2.w),

      ),
    ),
    snackBarTheme: SnackBarThemeData(
      backgroundColor: ColorManager.purple10,
      contentTextStyle: TextStyle(
        color: ColorManager.white,
        fontSize: FontSizeManger.fontSize14,
        fontWeight: FontWeightManger.regular,
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: ColorManager.white,

    ),
    dialogTheme: DialogThemeData(
      backgroundColor: ColorManager.white,

    ),



  );
  static ThemeData dark = ThemeData(
    scaffoldBackgroundColor: ColorManager.black,
    drawerTheme: DrawerThemeData(
      backgroundColor: ColorManager.black,
    ),
    appBarTheme: AppBarTheme(
      actionsIconTheme: IconThemeData(color: ColorManager.white, size: 22.sp),
      backgroundColor: ColorManager.black,
      elevation: 0,
      iconTheme: IconThemeData(color: ColorManager.white, size: 22.sp),
      titleTextStyle: TextStyle(
        color: ColorManager.white,
        fontSize: FontSizeManger.fontSize20,
        fontWeight: FontWeightManger.bold,
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorManager.purple,
        foregroundColor: ColorManager.white,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: ColorManager.purpleB2),
    ),
    textTheme: TextTheme(
      bodyMedium: TextStyle(
        color: ColorManager.white,
        fontSize: FontSizeManger.fontSize16,
        fontWeight: FontWeightManger.regular,
      ),
      bodySmall: TextStyle(
        color: ColorManager.white,
        fontSize: FontSizeManger.fontSize14,
        fontWeight: FontWeightManger.medium,
      ),
      displaySmall: TextStyle(
        color: ColorManager.purple,
        fontSize: FontSizeManger.fontSize14,
        fontWeight: FontWeightManger.medium,
      ),
      displayMedium: TextStyle(
        color: ColorManager.white,
        fontSize: FontSizeManger.fontSize14,
        fontWeight: FontWeightManger.regular,
      ),
      bodyLarge: TextStyle(
        color: ColorManager.white,
        fontSize: FontSizeManger.fontSize20,
        fontWeight: FontWeightManger.extraBold,
      ),
      titleMedium: TextStyle(
        color: ColorManager.white,
        fontSize: FontSizeManger.fontSize14,
        fontWeight: FontWeightManger.medium,
      ),
      displayLarge: TextStyle(
        color: ColorManager.white,
        fontSize: FontSizeManger.fontSize16,
        fontWeight: FontWeightManger.medium,
      ),
      titleSmall: TextStyle(
        color: ColorManager.white,
        fontSize: FontSizeManger.fontSize12,
        fontWeight: FontWeightManger.regular,),

      labelSmall: TextStyle(
        color: ColorManager.white,
        fontSize: FontSizeManger.fontSize12,
        fontWeight: FontWeightManger.regular,
      ),
      labelMedium: TextStyle(
        color: ColorManager.red,
        fontSize: FontSizeManger.fontSize16,
        fontWeight: FontWeightManger.regular,),
        headlineSmall: TextStyle(
          color: ColorManager.white,
          fontSize: FontSizeManger.fontSize12,
          fontWeight: FontWeightManger.regular,
        ),
        headlineLarge: TextStyle(
          color: ColorManager.white,
          fontSize: FontSizeManger.fontSize16,
          fontWeight: FontWeightManger.bold,),

      labelLarge: TextStyle(
        color: ColorManager.white,
        fontSize: FontSizeManger.fontSize18,
        fontWeight: FontWeightManger.regular,
      ),
      headlineMedium: TextStyle(
        color: Colors.black,
        fontSize: FontSizeManger.fontSize16,
        fontWeight: FontWeightManger.bold,
      ),
      titleLarge: TextStyle(
        color: ColorManager.black,
        fontSize: FontSizeManger.fontSize12,
        fontWeight: FontWeightManger.bold,

      ),



    ),
    iconTheme: IconThemeData(color: ColorManager.purple, size: 22.sp),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: TextStyle(
        color: ColorManager.white,
        fontSize: FontSizeManger.fontSize14,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(32.r),
        borderSide: BorderSide(
          color: ColorManager.white.withValues(alpha: 0.7),
        ),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        backgroundColor: ColorManager.purple,
        shadowColor: ColorManager.purple,
        foregroundColor: ColorManager.white,

      ),
    ),
    tabBarTheme: TabBarThemeData(
      labelColor: ColorManager.purple,
      unselectedLabelColor: ColorManager.grey,
      indicatorSize: TabBarIndicatorSize.tab,
      indicator: UnderlineTabIndicator(
        borderSide: BorderSide(color: ColorManager.purple, width: 2.w),

      ),),
    snackBarTheme: SnackBarThemeData(

      backgroundColor: ColorManager.purple10,
      contentTextStyle: TextStyle(
        color: ColorManager.white,
        fontSize: FontSizeManger.fontSize14,
        fontWeight: FontWeightManger.regular,
      ),
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: ColorManager.black
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: ColorManager.black
    )
  );
}
