import 'package:chat/core/resources/color_manger/color_manger.dart';

import 'package:chat/core/services/provider/config_provider.dart';
import 'package:chat/presentation/onBoarding/onboarding_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/custom_text.dart';
import '../../core/widgets/custom_text_button.dart';


class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key, required this.pages, required this.done});

  final List<OnboardingModel> pages;
  final VoidCallback done;

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late PageController _pageController;
  int _currentPage = 0;
  late  bool isDarkMode;
  late ConfigProvider configProvider;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }
  @override
  void didChangeDependencies() {
    // TODO: implement didChangeDependencies
    super.didChangeDependencies();
    configProvider=Provider.of<ConfigProvider>(context);
    isDarkMode=configProvider.isDarkTheme;
  }

  void next() {
    if (_currentPage < widget.pages.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      widget.done();
    }
  }

  void back() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: SafeArea(
        child: Padding(
          padding: REdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  onPageChanged: (newIndex) {
                    setState(() {
                      _currentPage = newIndex;
                    });
                  },
                  controller: _pageController,
                  itemCount: widget.pages.length,
                  itemBuilder: (context, index) {
                    final page = widget.pages[index];
                    return Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 4,
                          child: Center(child: page.image),
                        ),
                        SizedBox(height: 24.h),

                        CustomText(
                          text: page.title,
                          textStyle: Theme.of(context).textTheme.bodyLarge,
                        ),
                        SizedBox(height: 16.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          child: CustomText(
                            text: page.body,
                            textStyle: Theme.of(context).textTheme.displayMedium,
                          ),
                        ),
                        SizedBox(height: 16.h,),
                        _currentPage==0 ?  Row(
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
                        ) : const Spacer(flex: 2),



                      ],
                    );
                  },
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back
                  _currentPage != 0
                      ? CustomTextButton(
                    text: 'Back',
                    onPressed: back,
                    textStyle: Theme.of(context).textTheme.displaySmall,
                  )
                      : SizedBox(width: 60.w),

                  // Indicators
                  Row(
                    children: List.generate(
                      widget.pages.length,
                          (index) => AnimatedContainer(
                        margin:  REdgeInsets.symmetric(horizontal: 4),
                        height: 10,
                        width: _currentPage == index ? 24 : 10,
                        curve: Curves.easeInOut,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12.r),
                          color: _currentPage == index
                              ? ColorManager.purple
                              : ColorManager.grey.withValues(alpha: 0.4),
                        ),
                        duration: const Duration(milliseconds: 300),
                      ),
                    ),
                  ),

                  // Next / Finish
                  CustomTextButton(
                    text: _currentPage == widget.pages.length - 1
                        ? 'Finish'
                        : 'Next',
                    onPressed: _currentPage == widget.pages.length - 1
                        ? widget.done
                        : next,
                    textStyle: Theme.of(context).textTheme.displaySmall,

                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
