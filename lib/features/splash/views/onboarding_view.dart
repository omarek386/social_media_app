import 'package:easy_learn/generated/l10n.dart';

import '../../../core/utils/media_query.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../../core/router/routes.dart';
import '../../../core/themes/theme_class.dart';
import '../../../core/utils/custom_button.dart';
import '../widgets/onboard_widget.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key, required this.theme});
  final ThemeClass theme;
  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  int index = 0;
  PageController controller = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: widget.theme.kBGColor,
      body: Stack(
        alignment: Alignment.center,
        children: [
          PageView(
            controller: controller,
            onPageChanged: (value) {
              setState(() {
                index = value;
              });
            },
            children: [
              OnboardWidget(
                theme: widget.theme,
                image: "assets/images/on1.jpg",
                title: S.of(context).onBoardingTitle1,
                subtitle: S.of(context).onBoardingDescription1,
              ),
              OnboardWidget(
                theme: widget.theme,
                image: "assets/images/on2.jpg",
                title: S.of(context).onBoardingTitle2,
                subtitle: S.of(context).onBoardingDescription2,
              ),
              OnboardWidget(
                theme: widget.theme,
                image: "assets/images/on3.jpg",
                title: S.of(context).onBoardingTitle3,
                subtitle: S.of(context).onBoardingDescription3,
              ),
            ],
          ),
          Positioned(
            bottom: context.screenHeight / 5,
            child: AnimatedSmoothIndicator(
              activeIndex: index,
              count: 3,
              effect: WormEffect(
                dotColor: widget.theme.hintText,
                activeDotColor: widget.theme.kPrimaryColor,
                dotHeight: context.screenHeight / 50,
                dotWidth: context.screenWidth / 15,
                spacing: context.screenWidth / 15,
                type: WormType.thin,
              ),
            ),
          ),
          Positioned(
            bottom: context.screenHeight / 15,
            child: CustomButton(
              theme: widget.theme,
              text: index == 2
                  ? S.of(context).onBoardingButton
                  : S.of(context).next,
              onTap: () {
                if (index == 2) {
                  Navigator.pushReplacementNamed(context, Routes.login);
                } else {
                  controller.animateToPage(
                    index + 1,
                    duration: const Duration(milliseconds: 500),
                    curve: Curves.easeIn,
                  );
                  setState(() {
                    index += 1;
                  });
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
