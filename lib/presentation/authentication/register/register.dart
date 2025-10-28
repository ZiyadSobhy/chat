import 'dart:developer';

import 'package:chat/core/extensions/email_ex.dart';
import 'package:chat/core/extensions/password_ex.dart';
import 'package:chat/core/resources/color_manger/color_manger.dart';
import 'package:chat/core/resources/font_manger/font_manger.dart';
import 'package:chat/core/resources/route_manger/route_manger.dart';
import 'package:chat/presentation/authentication/register/services/register_service.dart';

import 'package:chat/presentation/authentication/widgets/upper_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../core/widgets/custom_elevated_button.dart';
import '../../../core/widgets/custom_text.dart';
import '../../../core/widgets/custom_text_form_field.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late TextEditingController confirmController;
  late GlobalKey<FormState> _formKey;
  late TextEditingController userNameController;
  bool isSecurePassword=false;
  bool isSecureRePassword=false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmController = TextEditingController();
    userNameController = TextEditingController();
    _formKey = GlobalKey<FormState>();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmController.dispose();
    userNameController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,

      appBar: AppBar(

        leading:InkWell(
          onTap: (){
            Navigator.pop(context);

          },
          child: Icon(
            Icons.arrow_back,

          ),
        ),
      ),
      body: Form(
        key: _formKey,
        child: SafeArea(
          child: Padding(
            padding: REdgeInsets.all(8.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  UpperRow(),
                  SizedBox(height: 8.h),
                  Container(
                    alignment: Alignment.topLeft,
                    decoration: BoxDecoration(
                      color: Theme.of(context).scaffoldBackgroundColor,
                      boxShadow: [
                        BoxShadow(
                          color: ColorManager.grey.withValues(alpha: 0.5),
                          spreadRadius: 2,
                          blurRadius: 5,
                          offset: const Offset(
                            0,
                            3,
                          ), // changes position of shadow
                        ),
                      ],
                      borderRadius: BorderRadius.circular(24.r),
                    ),
                    child: Padding(
                      padding: REdgeInsets.all(8.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
              
                        children: [
                          CustomText(
                            text: 'Username',
                            textStyle: Theme.of(context).textTheme.displayMedium,
              
                          ),
                          SizedBox(height: 8.h),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(32.r),
                              color: Theme.of(context).inputDecorationTheme.fillColor ?? Theme.of(context).scaffoldBackgroundColor,
              
                              boxShadow: [
                                BoxShadow(
                                  color: ColorManager.grey.withValues(alpha: 0.3),
                                  offset: Offset(0, 5),
                                  blurRadius: 6,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: CustomTextFormField(
                              controller: userNameController,
                              validator: (userName) {
                                if (userName == null || userName.isEmpty) {
                                  return 'UserName is required';
                                }
                                return null;
                              },
                              text: 'Enter your username',
                            ),
                          ),
                          SizedBox(height: 8.h),
              
                          CustomText(
                            text: 'Email',
                            textStyle: Theme.of(context).textTheme.displayMedium,
                          ),
                          SizedBox(height: 8.h),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(32.r),
                              color: Theme.of(context).inputDecorationTheme.fillColor ?? Theme.of(context).scaffoldBackgroundColor,
              
                              boxShadow: [
                                BoxShadow(
                                  color: ColorManager.grey.withValues(alpha: 0.3),
                                  offset: Offset(0, 5),
                                  blurRadius: 6,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: CustomTextFormField(
                              controller: emailController,
                              validator: (email) {
                                if (email == null || email.trim().isEmpty) {
                                  return 'Email is required';
                                }
                                if (!email.isValidEmail) {
                                  return 'Please enter a valid email';
                                }
                                return null;
                              },
              
                              text: 'Enter your Email',
                            ),
                          ),
                          SizedBox(height: 8.h),
              
                          CustomText(
                            text: 'Password',
                            textStyle: Theme.of(context).textTheme.displayMedium,
                          ),
                          SizedBox(height: 8.h),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(32.r),
                              color: Theme.of(context).inputDecorationTheme.fillColor ?? Theme.of(context).scaffoldBackgroundColor,
              
                              boxShadow: [
                                BoxShadow(
                                  color: ColorManager.grey.withValues(alpha: 0.3),
                                  offset: Offset(0, 5),
                                  blurRadius: 6,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: CustomTextFormField(
                              controller: passwordController,
                              validator: (password) {
                                if (password == null || password.trim().isEmpty) {
                                  return 'Password is required';
                                }
                                if (!password.trim().isValidPassword) {
                                  return 'Please enter a valid password';
                                }
                                return null;
                              },
                              obscureText: isSecurePassword,
                              suffixIcon: IconButton(

                                  onPressed: (){
                                    setState(() {
                                      isSecurePassword=!isSecurePassword;
                                    });
                                  }, icon: Icon( isSecurePassword ?Icons.visibility_off: Icons.visibility)),
                              text: 'Enter your Password',
                            ),
                          ),
                          SizedBox(height: 8.h),
                          CustomText(
                            text: 'Confirm Password',
                            textStyle: Theme.of(context).textTheme.displayMedium,
                          ),
                          SizedBox(height: 8.h),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(32.r),
                              color: Theme.of(context).inputDecorationTheme.fillColor ?? Theme.of(context).scaffoldBackgroundColor,
              
                              boxShadow: [
                                BoxShadow(
                                  color: ColorManager.grey.withValues(alpha: 0.3),
                                  offset: Offset(0, 5),
                                  blurRadius: 6,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: CustomTextFormField(
                              validator: (confirmPassword) {
                                if (confirmPassword == null ||
                                    confirmPassword.trim().isEmpty) {
                                  return 'Confirm Password is required';
                                }
                                if (!confirmPassword.trim().isValidPassword) {
                                  return 'Please enter a valid password';
                                }
                                if (confirmPassword.trim() !=
                                    passwordController.text.trim()) {
                                  return 'Passwords do not match';
                                }
                                return null;
                              },
                              obscureText: isSecureRePassword,
                              suffixIcon: IconButton(

                                  onPressed: (){
                                    setState(() {
                                      isSecureRePassword=!isSecureRePassword;
                                    });
                                  }, icon: Icon( isSecureRePassword ?Icons.visibility_off: Icons.visibility)),
              
                              text: 'Confirm Your Password',
                            ),
                          ),
                          SizedBox(height: 16.h),
                          Row(
                            children: [
                              CustomText(
                                text: 'Already have an account? ',
                                backgroundColor: ColorManager.white,
                                fontSize: FontSizeManger.fontSize14,
                                color: ColorManager.black,
                                fontWeight: FontWeightManger.medium,
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.pushNamed(context, RouteManger.login);
                                },
                                child: CustomText(
                                  text: 'Login',
                                  textStyle: Theme.of(context).textTheme.displaySmall,
                                ),
                              ),
                            ],
                          ),
              
                          SizedBox(height: 16.h),
                          CustomElevatedButton(
              
                            onPressed: () async {
                              if (!_formKey.currentState!.validate()) {
                                return;
                              } else {
                                Fluttertoast.showToast(
                                  msg: 'loading...',
                                  backgroundColor: Colors.blue,
                                  gravity: ToastGravity.BOTTOM,
                                );
                                try {
                                  final result = await RegisterService.register(
                                    userName: userNameController.text.trim(),
                                    email: emailController.text.trim(),
                                    password: passwordController.text.trim(),
                                  );
                                  if (result == 'success') {
                                    Fluttertoast.showToast(
                                      msg: 'Account Create Successfully',
                                      backgroundColor: Colors.green,
                                      gravity: ToastGravity.BOTTOM,
                                    );
                                    Navigator.pushNamed(
                                      context,
                                      RouteManger.login,
                                    );
                                  } else {
                                    log(result.toString());
                                    Fluttertoast.showToast(
                                      msg: result ?? "Unknown error",
                                      gravity: ToastGravity.BOTTOM,
                                      backgroundColor: ColorManager.red,
                                    );
                                  }
                                } catch (error) {
                                  log(error.toString());
                                  Fluttertoast.showToast(
                                    msg: error.toString(),
              
                                    gravity: ToastGravity.BOTTOM,
                                    backgroundColor: ColorManager.red,
                                  );
                                }
                              }
                            },
                            widget: Center(
                              child: CustomText(
                                text: 'Register',
                               textStyle: Theme.of(context).textTheme.bodySmall,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
