import 'package:chat/presentation/main_layout/tabs/chat.dart';
import 'package:chat/presentation/main_layout/tabs/groups.dart';
import 'package:chat/presentation/main_layout/tabs/widgets/home_drawer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/widgets/custom_text.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return DefaultTabController(
      length: 2,
      child: Scaffold(
      drawer:HomeDrawer(),
        backgroundColor: theme.scaffoldBackgroundColor,
        appBar: AppBar(

          backgroundColor: theme.appBarTheme.backgroundColor,
          title: CustomText(
            text: 'ChatConnect',
            textStyle: theme.textTheme.bodyLarge,
          ),

          bottom: TabBar(
            indicatorColor: theme.colorScheme.primary,
            indicatorSize: TabBarIndicatorSize.tab,
            labelColor: theme.colorScheme.primary,
            unselectedLabelColor: theme.unselectedWidgetColor,
            dividerColor: theme.dividerColor,
            tabs: [
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.messenger_outline_outlined,
                      size: 16.sp,
                      color: theme.iconTheme.color,
                    ),
                    SizedBox(width: 4.w),
                    CustomText(
                      text: "Chats",
                      textStyle: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.group, size: 16.sp, color: theme.iconTheme.color),
                    SizedBox(width: 4.w),
                    CustomText(
                      text: "Groups",
                      textStyle: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        body: const TabBarView(children: [Chat(), Groups()]),
      ),
    );
  }
}
