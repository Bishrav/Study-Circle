import 'package:material_ui/material_ui.dart';
import 'package:studycircle/widgets/study_widgets.dart';

class StudyTextField extends StatefulWidget {
  const StudyTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.icon,
    required this.validator,
    this.keyboardType,
    this.controller,
    this.password = false,
    this.onSubmitted,
  });

  final String label;
  final String hint;
  final IconData icon;
  final FormFieldValidator<String> validator;
  final TextInputType? keyboardType;
  final TextEditingController? controller;
  final bool password;
  final VoidCallback? onSubmitted;

  @override
  State<StudyTextField> createState() => _StudyTextFieldState();
}

class _StudyTextFieldState extends State<StudyTextField> {
  bool _hidden = true;

  @override
  Widget build(BuildContext context) {
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide.none,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ExcludeSemantics(
          child: Text(
            widget.label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 6),
        Semantics(
          label: widget.label,
          child: TextFormField(
            controller: widget.controller,
            keyboardType: widget.keyboardType,
            obscureText: widget.password && _hidden,
            autocorrect: !widget.password,
            enableSuggestions: !widget.password,
            textInputAction: widget.onSubmitted == null
                ? TextInputAction.next
                : TextInputAction.done,
            onFieldSubmitted: widget.onSubmitted == null
                ? null
                : (_) => widget.onSubmitted!(),
            validator: widget.validator,
            decoration: InputDecoration(
              hintText: widget.hint,
              hintStyle: const TextStyle(color: studyMuted),
              filled: true,
              fillColor: const Color(0xFFF1EEEE),
              constraints: const BoxConstraints(minHeight: 52),
              border: border,
              focusedBorder: border.copyWith(
                borderSide: const BorderSide(color: studyBlue),
              ),
              prefixIcon: Icon(widget.icon, size: 20, color: studyMuted),
              suffixIcon: widget.password
                  ? IconButton(
                      tooltip: _hidden
                          ? 'Show ${widget.label.toLowerCase()}'
                          : 'Hide ${widget.label.toLowerCase()}',
                      onPressed: () => setState(() => _hidden = !_hidden),
                      icon: Icon(
                        _hidden
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        size: 20,
                        color: studyMuted,
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}
