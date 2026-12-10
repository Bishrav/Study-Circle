import 'package:material_ui/material_ui.dart';
import 'package:studycircle/pages/dashboard_page.dart';
import 'package:studycircle/widgets/study_widgets.dart';
import 'package:studycircle/widgets/study_text_field.dart';

class AuthPage extends StatefulWidget {
  const AuthPage({super.key, this.register = false});

  final bool register;

  @override
  State<AuthPage> createState() => _AuthPageState();
}

class _AuthPageState extends State<AuthPage> {
  final _form = GlobalKey<FormState>();
  final _password = TextEditingController();
  bool _submitted = false;

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    setState(() => _submitted = true);
    if (!_form.currentState!.validate()) return;
    FocusScope.of(context).unfocus();

    // shortcut: valid input navigates locally, replace when authentication exists.
    if (widget.register) {
      Navigator.of(context).pop();
    } else {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(builder: (_) => const DashboardPage()),
      );
    }
  }

  void _switchPage() {
    FocusScope.of(context).unfocus();
    if (widget.register) {
      Navigator.of(context).pop();
    } else {
      Navigator.of(context).push(
        MaterialPageRoute<void>(builder: (_) => const AuthPage(register: true)),
      );
    }
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Enter your email address';
    return RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(email)
        ? null
        : 'Enter a valid email address';
  }

  @override
  Widget build(BuildContext context) {
    final register = widget.register;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.fromLTRB(
            register ? 16 : 32,
            register ? 4 : 56,
            register ? 16 : 32,
            24,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: Form(
                key: _form,
                autovalidateMode: _submitted
                    ? AutovalidateMode.onUserInteraction
                    : AutovalidateMode.disabled,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (register)
                      Align(
                        alignment: Alignment.centerLeft,
                        child: BackButton(onPressed: _switchPage),
                      )
                    else ...[
                      const StudyBook(),
                      const SizedBox(height: 14),
                    ],
                    Text(
                      register ? 'Create Account' : 'StudyCircle',
                      textAlign: register ? TextAlign.start : TextAlign.center,
                      style: const TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      register
                          ? 'Join your college study community'
                          : 'Collaborative Learning Platform',
                      textAlign: register ? TextAlign.start : TextAlign.center,
                      style: const TextStyle(fontSize: 16, color: studyMuted),
                    ),
                    SizedBox(height: register ? 24 : 32),
                    if (register) ...[
                      StudyTextField(
                        label: 'Full Name',
                        hint: 'Enter your full name',
                        icon: Icons.person_outline,
                        validator: (value) => (value?.trim().isEmpty ?? true)
                            ? 'Enter your full name'
                            : null,
                      ),
                      const SizedBox(height: 16),
                    ],
                    StudyTextField(
                      label: 'Email Address',
                      hint: 'student@university.edu',
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                      validator: _validateEmail,
                    ),
                    const SizedBox(height: 16),
                    StudyTextField(
                      label: 'Password',
                      hint: 'Enter your password',
                      icon: Icons.lock_outline,
                      controller: _password,
                      password: true,
                      onSubmitted: register ? null : _submit,
                      validator: (value) => (value?.isEmpty ?? true)
                          ? 'Enter your password'
                          : null,
                    ),
                    if (register) ...[
                      const SizedBox(height: 16),
                      StudyTextField(
                        label: 'Confirm Password',
                        hint: 'Re-enter your password',
                        icon: Icons.lock_outline,
                        password: true,
                        onSubmitted: _submit,
                        validator: (value) {
                          if (value?.isEmpty ?? true) {
                            return 'Confirm your password';
                          }
                          return value == _password.text
                              ? null
                              : 'Passwords do not match';
                        },
                      ),
                    ],
                    const SizedBox(height: 24),
                    StudyButton(
                      label: register ? 'Register' : 'Login',
                      onPressed: _submit,
                    ),
                    const SizedBox(height: 8),
                    Center(
                      child: TextButton(
                        onPressed: _switchPage,
                        child: Text.rich(
                          TextSpan(
                            text: register
                                ? 'Already have an account? '
                                : "Don't have an account? ",
                            style: const TextStyle(color: studyMuted),
                            children: [
                              TextSpan(
                                text: register ? 'Log in' : 'Register',
                                style: const TextStyle(
                                  color: studyBlue,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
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
