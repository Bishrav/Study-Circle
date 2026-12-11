import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:studycircle/pages/onboarding_page.dart';
import 'package:studycircle/widgets/study_widgets.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(milliseconds: 1500), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const OnboardingPage()),
      );
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: Align(
          alignment: Alignment(0, -0.046),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              StudyBook(),
              SizedBox(height: 16),
              Text(
                'StudyCircle',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
