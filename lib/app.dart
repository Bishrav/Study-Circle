import 'package:material_ui/material_ui.dart';
import 'package:studycircle/pages/splash_page.dart';
import 'package:studycircle/widgets/study_widgets.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StudyCircle',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: studyBackground,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: studyBlue)
            .copyWith(primary: studyBlue, onSurface: const Color(0xFF222222)),
      ),
      home: const SplashPage(),
    );
  }
}
