import 'package:easy_learn/core/utils/custom_button.dart';
import 'package:easy_learn/core/utils/utils.dart';
import 'package:easy_learn/features/Authentication/views/signin_view.dart';
import 'package:easy_learn/features/splash/widgets/onboard_widget.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  int index = 0;
  PageController controller = PageController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBGColor,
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
                image: "assets/images/on1.jpg",
                title: "Learn & Connect with Ease!",
                subtitle:
                    "Join the Easy Learn Academy community and stay connected with fellow students and experts in fields like Flutter, Full Stack, Cybersecurity, Frontend, Backend, and more.",
              ),
              OnboardWidget(
                image: "assets/images/on2.jpg",
                title: "Share Your Knowledge!",
                subtitle:
                    "Connect with your peers through posts and chats, and stay updated with the latest news and courses.",
              ),
              OnboardWidget(
                image: "assets/images/on3.jpg",
                title: "Learn from Experts!",
                subtitle:
                    "Access premium educational content, join courses, and participate in workshops to enhance your skills in the latest technologies.",
              ),
            ],
          ),
          Positioned(
            bottom: ScreenSize.height / 5,
            child: AnimatedSmoothIndicator(
              activeIndex: index,
              count: 3,
              effect: WormEffect(
                dotColor: Colors.grey,
                activeDotColor: kPrimaryColor,
                dotHeight: ScreenSize.height / 50,
                dotWidth: ScreenSize.width / 15,
                spacing: ScreenSize.width / 15,
                type: WormType.thin,
              ),
            ),
          ),
          Positioned(
            bottom: ScreenSize.height / 15,
            child: CustomButton(
              text: index == 2 ? "Get Started" : "Next",
              onTap: () {
                if (index == 2) {
                  Navigator.pushReplacementNamed(context, SigninView.routeName);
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
