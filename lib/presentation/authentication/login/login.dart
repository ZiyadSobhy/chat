

import 'dart:developer';

import 'package:chat/core/extensions/email_ex.dart';
import 'package:chat/core/extensions/password_ex.dart';
import 'package:chat/core/resources/color_manger/color_manger.dart';

import 'package:chat/core/services/provider/config_provider.dart';
import 'package:chat/presentation/authentication/login/services/login_service.dart';
import 'package:chat/presentation/authentication/widgets/upper_row.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';


import '../../../core/resources/route_manger/route_manger.dart';
import '../../../core/widgets/custom_elevated_button.dart';
import '../../../core/widgets/custom_text.dart';
import '../../../core/widgets/custom_text_button.dart';
import '../../../core/widgets/custom_text_form_field.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  late TextEditingController emailController;
  late TextEditingController passwordController;
  late GlobalKey<FormState> _formKey;
  bool isSecure=false;
 late bool isDarkMode ;

 late ConfigProvider configProvider;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    _formKey = GlobalKey<FormState>();
   

  }
  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    configProvider=Provider.of<ConfigProvider>(context,listen: false);
    isDarkMode=configProvider.isDarkTheme;
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {





    return Scaffold(
      resizeToAvoidBottomInset: true,

      body: Form(
        key: _formKey,
        child: SafeArea(
          child: Padding(
            padding: REdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UpperRow(),
                SizedBox(height: 8.h),
                CustomText(
                  text: 'Welcome Back !',
                  textStyle: Theme.of(context).textTheme.bodyMedium,

                ),
                SizedBox(height: 16.h),
                CustomTextFormField(
                  validator: (email) {
                    if (email == null || email.trim().isEmpty) {
                      return 'Email is required';
                    }
                    if (!email.isValidEmail) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                  controller: emailController,

                  text: 'Email',
                ),
                SizedBox(height: 8.h),
                CustomTextFormField(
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
                  text: 'Password',
                  obscureText: isSecure,
                  suffixIcon: IconButton(

                      onPressed: (){
                    setState(() {
                      isSecure=!isSecure;
                    });
                  }, icon: Icon( isSecure ?Icons.visibility_off: Icons.visibility)),
                ),
                SizedBox(height: 8.h),
                Row(
                  children: [
                    CustomText(
                      text: 'Don’t have an account ? ',
                      textStyle: Theme.of(context).textTheme.displayMedium,
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushNamed(context, RouteManger.register);
                      },
                      child: CustomText(
                        text: 'Register',
                        textStyle: Theme.of(context).textTheme.displaySmall,

                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                CustomElevatedButton(

                  onPressed: () async{
                    if (!_formKey.currentState!.validate()) {
                      return;
                    }else{
                      Fluttertoast.showToast(
                        msg: 'loading...',
                        backgroundColor: Colors.blue,
                        gravity: ToastGravity.BOTTOM,
                      );
                      try{
                       final result=await LoginService.login(emailController.text, passwordController.text);
                       if (!mounted) return;

                       if (result == 'success') {

            // NeA2miyVXzXBUHxoLUYsMv4BZlW2
                         log(' id is  ${FirebaseAuth.instance.currentUser?.uid}');
                         Fluttertoast.showToast(
                           msg: 'Login Successfully',
                           backgroundColor: Colors.green,
                           gravity: ToastGravity.BOTTOM,
                         );

                         Navigator.pushNamed(

                           context,
                           RouteManger.home,
                         );
                       }else{
                         Fluttertoast.showToast(
                           msg: result,
                           backgroundColor: Colors.red,
                           gravity: ToastGravity.BOTTOM,
                         );
                       }



                      }
                      catch(error){
                        Fluttertoast.showToast(
                          msg: error.toString(),
                          backgroundColor: Colors.red,
                          gravity: ToastGravity.BOTTOM,
                        );

                      }


                    }
                  },
                  widget: Center(
                    child: CustomText(
                      text: 'Login',
                      textStyle: Theme.of(context).textTheme.bodySmall,

                    ),
                  ),
                ),
                SizedBox(height: 8.h),
                CustomTextButton(
                  textStyle: Theme.of(context).textTheme.displaySmall,
                  text: 'Forgot password?',


                  onPressed: () {
                    Navigator.pushNamed(context, RouteManger.forgetPassword);
                  },

                ),
                SizedBox(height: 16.h,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isDarkMode ? Icons.dark_mode : Icons.light_mode,
                      color: isDarkMode ? Colors.white : Colors.black,
                    ),
                    Switch(

                      value: isDarkMode, onChanged:(change){
                      setState(() {
                        isDarkMode=change;
                        configProvider.changeTheme(isDarkMode ? ThemeMode.dark : ThemeMode.light);


                      });

                    } ,activeThumbColor: ColorManager.white,
                    activeTrackColor: ColorManager.purple,
                      focusColor: ColorManager.purple10,
                      hoverColor: ColorManager.purple,
                      inactiveTrackColor: ColorManager.purple,
                      inactiveThumbColor: ColorManager.white,


                    )

                  ],
                )


              ],
            ),
          ),
        ),
      ),
    );
  }
}
