
import 'package:chat/core/extensions/email_ex.dart';
import 'package:chat/core/resources/color_manger/color_manger.dart';
import 'package:chat/core/resources/font_manger/font_manger.dart';

import 'package:chat/presentation/authentication/forget_password/services/forget_password_service.dart';
import 'package:chat/presentation/authentication/widgets/upper_row.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../../../core/widgets/custom_elevated_button.dart';
import '../../../core/widgets/custom_text.dart';
import '../../../core/widgets/custom_text_form_field.dart';

class ForgetPassword extends StatefulWidget {
  const ForgetPassword({super.key});

  @override
  State<ForgetPassword> createState() => _ForgetPasswordState();
}

class _ForgetPasswordState extends State<ForgetPassword> {
  late TextEditingController emailController;
  late GlobalKey<FormState> _formKey;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    emailController = TextEditingController();
    _formKey = GlobalKey<FormState>();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    emailController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,

      appBar: AppBar(
        centerTitle: true,
        title: CustomText(
          text: 'Forget Password',
          textStyle: Theme.of(context).textTheme.bodyMedium,
        ),
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back),
        ),
      ),

      body: Form(
        key: _formKey,
        child: SafeArea(
          child: Padding(
            padding: REdgeInsets.all(8.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                UpperRow(),
                SizedBox(height: 8.h),
                // CustomText(
                //   text: 'Forgot Password',
                //   textStyle: Theme.of(context).textTheme.bodyMedium,
                // ),
                // SizedBox(height: 8.h),
                CustomText(
                  text: 'Enter your email address to reset your password.',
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
                SizedBox(height: 16.h),
                CustomElevatedButton(
                  backgroundColor: ColorManager.purple,
                  onPressed: () async {
                    if (!_formKey.currentState!.validate()) {
                      return;
                    }

                    try {
                      Fluttertoast.showToast(
                        msg: 'Loading...',
                        backgroundColor: Colors.blue,
                        fontSize: FontSizeManger.fontSize16,
                        gravity: ToastGravity.BOTTOM,
                      );

                      await ForgetPasswordServices.forgotPassword(
                        email: emailController.text,
                      );

                      Fluttertoast.showToast(
                        msg: 'Check your email to reset the password.',
                        gravity: ToastGravity.BOTTOM,
                        fontSize: FontSizeManger.fontSize16,
                        backgroundColor: Colors.green,
                      );
                    } catch (error) {
                      Fluttertoast.showToast(
                        msg: error.toString(),
                        backgroundColor: Colors.red,
                        fontSize: FontSizeManger.fontSize16,
                        gravity: ToastGravity.BOTTOM,
                      );
                    }
                  },

                  widget: Center(
                    child: CustomText(
                      text: 'Reset Password',
                      fontSize: FontSizeManger.fontSize14,
                      color: ColorManager.white,
                      fontWeight: FontWeightManger.medium,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
