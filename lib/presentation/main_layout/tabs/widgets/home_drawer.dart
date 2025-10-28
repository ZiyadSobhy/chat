import 'package:chat/core/resources/route_manger/route_manger.dart';
import 'package:chat/core/services/fire_base.dart';
import 'package:chat/presentation/authentication/login/services/login_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import '../../../../core/resources/color_manger/color_manger.dart';
import '../../../../core/services/provider/config_provider.dart';
import '../../../../core/widgets/custom_text.dart';

class HomeDrawer extends StatefulWidget {
  const HomeDrawer({super.key});

  @override
  State<HomeDrawer> createState() => _HomeDrawerState();
}

class _HomeDrawerState extends State<HomeDrawer> {
  late bool isDarkMode;
  late ConfigProvider configProvider;
  late String name;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getCurrentUserName();
  }

  getCurrentUserName(){
    name = FirebaseServices.getCurrentUserName() ?? 'no name';
  }
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    configProvider = Provider.of<ConfigProvider>(context);
    isDarkMode = configProvider.isDarkTheme;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Drawer(
      backgroundColor: theme.scaffoldBackgroundColor,
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 28.r,
                      backgroundColor: theme.colorScheme.primary,
                      child: Icon(Icons.person,
                          color: theme.scaffoldBackgroundColor, size: 28.sp),
                    ),
                    SizedBox(width: 12.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          text: 'Welcome 👋',
                          textStyle: theme.textTheme.bodyMedium,
                        ),
                        CustomText(
                          text: name,
                          textStyle: theme.textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20.h),

              Divider(color: theme.dividerColor, thickness: 0.6),

              SizedBox(height: 16.h),

              /// 🔹 Theme Switch Section
              CustomText(
                text: 'Appearance',
                textStyle: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
              SizedBox(height: 10.h),

              Container(
                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                decoration: BoxDecoration(
                  color: theme.cardColor.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          isDarkMode ? Icons.dark_mode : Icons.light_mode,
                          color: theme.iconTheme.color,
                          size: 22.sp,
                        ),
                        SizedBox(width: 10.w),
                        CustomText(
                          text: isDarkMode ? "Dark Mode" : "Light Mode",
                          textStyle: theme.textTheme.bodyMedium,
                        ),
                      ],
                    ),
                    Switch(
                      value: isDarkMode,
                      onChanged: (change) {
                        setState(() {
                          isDarkMode = change;
                          configProvider.changeTheme(
                            isDarkMode ? ThemeMode.dark : ThemeMode.light,
                          );
                        });
                      },

                      activeTrackColor: ColorManager.purple,
                      inactiveThumbColor: ColorManager.white,
                      inactiveTrackColor:
                      ColorManager.purple.withValues(alpha: 0.5),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 24.h),
              Divider(color: theme.dividerColor, thickness: 0.6),

              ListTile(
                leading: Icon(Icons.settings, color: theme.iconTheme.color),
                title: CustomText(
                  text: "Settings",
                  textStyle: theme.textTheme.bodyMedium,
                ),
                onTap: () {},
              ),
              ListTile(
                leading: Icon(Icons.logout, color: Colors.redAccent),
                title: CustomText(
                  text: "Logout",
                  textStyle: theme.textTheme.bodyMedium
                      ?.copyWith(color: Colors.redAccent),
                ),
                onTap: () async{

                  Fluttertoast.showToast(
                    msg: 'loading...',
                    backgroundColor: Colors.blue,
                    gravity: ToastGravity.BOTTOM,
                  );

                  try{

                  await  LoginService.logOut();
                    Fluttertoast.showToast(
                      msg: 'LogOut Successfully',
                      backgroundColor: Colors.green,
                      gravity: ToastGravity.BOTTOM,
                    );
                    Navigator.pushNamed(context, RouteManger.login);

                  }catch(error){
                    Fluttertoast.showToast(
                      msg: error.toString(),
                      backgroundColor: Colors.red,
                      gravity: ToastGravity.BOTTOM,
                    );

                  }

                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
