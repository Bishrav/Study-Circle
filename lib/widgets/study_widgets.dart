import 'package:material_ui/material_ui.dart';

const studyBackground = Color(0xFFFCF9F8);
const studyBlue = Color(0xFF245DC1);
const studyMuted = Color(0xFF66666B);

class StudyBook extends StatelessWidget {
  const StudyBook({super.key});

  @override
  Widget build(BuildContext context) {
    return const Icon(Icons.menu_book_outlined, size: 56, color: studyBlue);
  }
}

class StudyButton extends StatelessWidget {
  const StudyButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        minimumSize: const Size.fromHeight(48),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      child: Text(label),
    );
  }
}
