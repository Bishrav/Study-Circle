import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:studycircle/pages/auth_page.dart';
import 'package:studycircle/widgets/study_widgets.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  static const _pages = [
    (
      'Find your study group',
      'Find classmates who are studying the same subjects as you.',
    ),
    (
      'Plan a study session',
      'Choose a time to meet and see who’s joining your group.',
    ),
    (
      'Share study materials',
      'Keep notes and practice questions together so your group can find them.',
    ),
  ];

  int _page = 0;

  void _openLogin() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const AuthPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final (heading, body) = _pages[_page];
    final lastPage = _page == _pages.length - 1;
    final topInset = MediaQuery.paddingOf(context).top;
    return Scaffold(
      body: SafeArea(
        minimum: const EdgeInsets.only(bottom: 44),
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                  maxWidth: 480,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Column(
                      children: [
                        Align(
                          alignment: Alignment.centerRight,
                          child: SizedBox(
                            height: 48,
                            child: TextButton(
                              onPressed: _openLogin,
                              child: const Text('Skip'),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: math.max(
                            20,
                            275 -
                                topInset -
                                48 -
                                math.max(
                                      0,
                                      884 - MediaQuery.sizeOf(context).height,
                                    ) *
                                    .45,
                          ),
                        ),
                        const StudyBook(),
                        const SizedBox(height: 34),
                        Text(
                          heading,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 28,
                            height: 34 / 28,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          body,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 16,
                            color: studyMuted,
                          ),
                        ),
                        const SizedBox(height: 32),
                      ],
                    ),
                    Column(
                      children: [
                        Semantics(
                          label: 'Page ${_page + 1} of ${_pages.length}',
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 8,
                            children: List.generate(_pages.length, (index) {
                              return Container(
                                width: 8,
                                height: 8,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: index == _page
                                      ? studyBlue
                                      : const Color(0xFFD7D6DB),
                                ),
                              );
                            }),
                          ),
                        ),
                        const SizedBox(height: 16),
                        StudyButton(
                          label: lastPage ? 'Get started' : 'Next',
                          onPressed: lastPage
                              ? _openLogin
                              : () => setState(() => _page++),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
