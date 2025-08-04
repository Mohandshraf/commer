import 'package:commerce/features/onboarding/presentation/views/onboarding_view.dart';
import 'package:commerce/utils/Images.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody> {
  @override
  void initState() {
    super.initState();

    // نأجل التنقل لبعد أول frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed( Duration(seconds: 2), () {
        if (mounted) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const OnboardingView()),
          );
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [SvgPicture.asset(Assets.resourceImagesPlant)],
        ),
        SvgPicture.asset(Assets.resourceImagesFruit),
        SvgPicture.asset(Assets.resourceImagesCircles, fit: BoxFit.fill),
      ],
    );
  }
}
