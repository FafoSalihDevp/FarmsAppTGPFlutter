import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:tgp_farm_app_flutter_backend/core/config/app_constants.dart';
import 'package:tgp_farm_app_flutter_backend/core/layout/size_config.dart';
import 'package:tgp_farm_app_flutter_backend/screens/auth/login_page.dart';
import 'package:tgp_farm_app_flutter_backend/widgets/clickables/custom_button.dart';
import 'package:tgp_farm_app_flutter_backend/widgets/intro_pages/cutom_page_view.dart';

class OnBoarderBady extends StatefulWidget {
  const OnBoarderBady({super.key});

  @override
  State<OnBoarderBady> createState() => _OnBoarderBadyState();
}

class _OnBoarderBadyState extends State<OnBoarderBady> {
  PageController? pageController;

  @override
  void initState() {
    pageController = PageController(initialPage: 0)
      ..addListener(() {
        setState(() {});
      });
    super.initState();
  }

  @override
  void dispose() {
    pageController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OrientationBuilder(
      builder: (context, orientation) {
       
        SizeConfig.init(context);

        bool isLandscape = orientation == Orientation.landscape;

        return Scaffold(
          body: Stack(
            children: [
              CutomPageView(pageController: pageController),
              Positioned(
                left: 0,
                right: 0,
                bottom: isLandscape
                    ? SizeConfig.defaultSize! * 12
                    : SizeConfig.defaultSize! * 25,
                child: DotsIndicator(
                  dotsCount: 3,
                  position: (pageController?.hasClients ?? false)
                      ? pageController!.page!
                      : 0.0,
                  decorator: DotsDecorator(
                    activeColor: kMainColor,
                    activeSize: const Size(18.0, 9.0),
                    activeShape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(5.0),
                    ),
                  ),
                ),
              ),
              Visibility(
                visible: (pageController?.hasClients ?? false)
                    ? (pageController!.page! < 1.5)
                    : true,
                child: Positioned(
                  top: isLandscape
                      ? SizeConfig.defaultSize! * 5
                      : SizeConfig.defaultSize! * 18,
                  right: 32,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: kMainColor),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      'Skip',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 14,
                        color: kMainColor,
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: SizeConfig.defaultSize! * 10,
                right: SizeConfig.defaultSize! * 10,
                bottom: isLandscape
                    ? SizeConfig.defaultSize! * 2
                    : SizeConfig.defaultSize! * 10,
                child: CustomButton(
                  onTap: () {
                    if (pageController!.page! < 2) {
                      pageController!.nextPage(
                        duration: const Duration(milliseconds: 500),
                        curve: Curves.easeInOut,
                      );
                    } else {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
                      );
                    }
                  },
                  text: (pageController?.hasClients ?? false)
                      ? (pageController!.page! > 1.5 ? 'Get Started' : 'Next')
                      : 'Next',
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
