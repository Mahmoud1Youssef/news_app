import 'package:material_ui/material_ui.dart';
import 'package:news_app/core/datasource/local_data/preferences_manager.dart';
import 'package:news_app/features/auth/login_screen.dart';
import 'package:news_app/features/onboarding/controller/onboarding_controller.dart';
import 'package:news_app/features/onboarding/models/onboarding_model.dart';
import 'package:provider/provider.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  Future<void> _onFinish(BuildContext context) async {
    await PreferencesManager().setBool('onboard_complete', true);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (BuildContext context) {
          return LoginScreen();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext _) {
    return ChangeNotifierProvider<OnboardingController>(
      create: (BuildContext context) => OnboardingController(),
      builder: (context, _) {
        final controller = context.read<OnboardingController>();

        return Scaffold(
          appBar: AppBar(
            backgroundColor: Color(0xFFF5F5F5),
            actions: [
              Consumer<OnboardingController>(
                builder:
                    (
                      BuildContext context,
                      OnboardingController value,
                      Widget? child,
                    ) {
                      return value.isLastPage
                          ? SizedBox()
                          : TextButton(
                              onPressed: () {
                                _onFinish(context);
                              },
                              child: Text(
                                "Skip",
                                style: TextStyle(fontSize: 16),
                              ),
                            );
                    },
              ),
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 16),
            child: Column(
              children: [
                Expanded(
                  child: PageView.builder(
                    controller: controller.pageController,
                    onPageChanged: (index) {
                      context.read<OnboardingController>().onPageChanged(index);
                    },
                    itemCount: OnboardingModel.onboardingList.length,
                    itemBuilder: (BuildContext context, int index) {
                      final OnboardingModel model =
                          OnboardingModel.onboardingList[index];

                      return Column(
                        children: [
                          Image.asset(model.image),
                          SizedBox(height: 24),
                          Text(
                            model.title,
                            style: TextStyle(
                              color: Color(0xFF4E4B66),
                              fontSize: 20,
                              fontWeight: FontWeight(700),
                            ),
                          ),
                          SizedBox(height: 12),
                          Text(
                            model.description,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Color(0xFF6E7191),
                              fontSize: 16,
                              fontWeight: FontWeight(400),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
                Consumer<OnboardingController>(
                  builder:
                      (
                        BuildContext context,
                        OnboardingController value,
                        Widget? child,
                      ) {
                        return SmoothPageIndicator(
                          controller: value.pageController,
                          count: 3,
                          effect: WormEffect(
                            activeDotColor: Color(0xFFC53030),
                            dotColor: Color(0xFFD3D3D3),
                          ),
                        );
                      },
                ),
                SizedBox(height: 150),
                Consumer<OnboardingController>(
                  builder:
                      (
                        BuildContext context,
                        OnboardingController value,
                        Widget? child,
                      ) {
                        return ElevatedButton(
                          onPressed: () {
                            if (!value.isLastPage) {
                              controller.pageController.nextPage(
                                duration: Duration(milliseconds: 300),
                                curve: Curves.easeInOut,
                              );
                            } else {
                              _onFinish(context);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            fixedSize: Size(
                              MediaQuery.of(context).size.width,
                              52,
                            ),
                          ),
                          child: Text(
                            value.isLastPage ? "Get Started" : "Next",
                          ),
                        );
                      },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
