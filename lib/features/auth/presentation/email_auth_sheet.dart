import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/theme/app_colors.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../../shared/widgets/primary_button.dart';
import 'auth_controller.dart';

/// Минимальная длина пароля. Та же стоит в Supabase Auth → Email.
const kMinPasswordLength = 8;

/// Вход и регистрация по email и паролю. Подтверждения email нет:
/// после регистрации пользователь сразу залогинен, роутер уводит с `/auth`.
Future<void> showEmailAuthSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppColors.surface,
    builder: (_) => const _EmailAuthSheet(),
  );
}

class _EmailAuthSheet extends ConsumerStatefulWidget {
  const _EmailAuthSheet();

  @override
  ConsumerState<_EmailAuthSheet> createState() => _EmailAuthSheetState();
}

class _EmailAuthSheetState extends ConsumerState<_EmailAuthSheet> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _passwordFocus = FocusNode();

  bool _isSignUp = false;
  bool _obscurePassword = true;
  bool _submitting = false;
  String? _emailError;
  String? _passwordError;
  String? _formError;

  static final _emailPattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  void _setMode(bool isSignUp) {
    if (_isSignUp == isSignUp) return;
    setState(() {
      _isSignUp = isSignUp;
      _emailError = null;
      _passwordError = null;
      _formError = null;
    });
  }

  bool _validate(AppLocalizations l10n) {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    String? emailError;
    String? passwordError;

    if (!_emailPattern.hasMatch(email)) {
      emailError = l10n.authEmailErrorInvalidEmail;
    }
    if (password.isEmpty) {
      passwordError = l10n.authEmailErrorPasswordEmpty;
    } else if (_isSignUp && password.length < kMinPasswordLength) {
      passwordError = l10n.authEmailErrorPasswordShort(kMinPasswordLength);
    }

    setState(() {
      _emailError = emailError;
      _passwordError = passwordError;
      _formError = null;
    });
    return emailError == null && passwordError == null;
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    if (_submitting || !_validate(l10n)) return;
    FocusScope.of(context).unfocus();
    setState(() => _submitting = true);

    final error = await ref
        .read(authControllerProvider.notifier)
        .submitEmail(
          email: _emailController.text.trim(),
          password: _passwordController.text,
          isSignUp: _isSignUp,
        );
    if (!mounted) return;

    if (error == null) {
      TextInput.finishAutofillContext();
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _submitting = false;
      _formError = _errorText(l10n, error);
    });
  }

  String _errorText(AppLocalizations l10n, EmailAuthError error) {
    switch (error) {
      case EmailAuthError.invalidCredentials:
        return l10n.authEmailErrorInvalidCredentials;
      case EmailAuthError.alreadyRegistered:
        return l10n.authEmailErrorAlreadyRegistered;
      case EmailAuthError.weakPassword:
        return l10n.authEmailErrorWeakPassword;
      case EmailAuthError.invalidEmail:
        return l10n.authEmailErrorInvalidEmail;
      case EmailAuthError.confirmationRequired:
        return l10n.authEmailErrorConfirmationRequired;
      case EmailAuthError.network:
        return l10n.authEmailErrorNetwork;
      case EmailAuthError.unknown:
        return l10n.authEmailErrorUnknown;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(bottom: bottomInset),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
          child: AutofillGroup(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 36,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Text(
                  _isSignUp
                      ? l10n.authEmailTitleSignUp
                      : l10n.authEmailTitleSignIn,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 16),
                _ModeSwitch(
                  isSignUp: _isSignUp,
                  signInLabel: l10n.authEmailTabSignIn,
                  signUpLabel: l10n.authEmailTabSignUp,
                  onChanged: _submitting ? null : _setMode,
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _emailController,
                  enabled: !_submitting,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.next,
                  autocorrect: false,
                  enableSuggestions: false,
                  autofillHints: const [AutofillHints.email],
                  onSubmitted: (_) => _passwordFocus.requestFocus(),
                  decoration: _inputDecoration(
                    label: l10n.authEmailLabel,
                    error: _emailError,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _passwordController,
                  focusNode: _passwordFocus,
                  enabled: !_submitting,
                  obscureText: _obscurePassword,
                  autocorrect: false,
                  enableSuggestions: false,
                  textInputAction: TextInputAction.done,
                  autofillHints: [
                    _isSignUp
                        ? AutofillHints.newPassword
                        : AutofillHints.password,
                  ],
                  onSubmitted: (_) => _submit(),
                  decoration: _inputDecoration(
                    label: l10n.authPasswordLabel,
                    helper: _isSignUp
                        ? l10n.authPasswordHintSignUp(kMinPasswordLength)
                        : null,
                    error: _passwordError,
                    suffix: IconButton(
                      tooltip: _obscurePassword
                          ? l10n.authShowPassword
                          : l10n.authHidePassword,
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility_outlined
                            : Icons.visibility_off_outlined,
                        color: AppColors.textSecondary,
                        size: 20,
                      ),
                      onPressed: () =>
                          setState(() => _obscurePassword = !_obscurePassword),
                    ),
                  ),
                ),
                if (_formError != null) ...[
                  const SizedBox(height: 12),
                  Text(
                    _formError!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.error,
                      fontSize: 13,
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                PrimaryButton(
                  label: _isSignUp
                      ? l10n.authEmailSubmitSignUp
                      : l10n.authEmailSubmitSignIn,
                  isLoading: _submitting,
                  onPressed: _submitting ? null : _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    String? helper,
    String? error,
    Widget? suffix,
  }) {
    OutlineInputBorder border(Color color) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color, width: 1.5),
    );
    final idle = Colors.white.withValues(alpha: 0.16);
    return InputDecoration(
      labelText: label,
      helperText: helper,
      errorText: error,
      suffixIcon: suffix,
      filled: true,
      fillColor: Colors.white.withValues(alpha: 0.06),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: border(idle),
      enabledBorder: border(idle),
      disabledBorder: border(idle),
      focusedBorder: border(AppColors.pink),
      errorBorder: border(AppColors.error),
      focusedErrorBorder: border(AppColors.error),
    );
  }
}

class _ModeSwitch extends StatelessWidget {
  const _ModeSwitch({
    required this.isSignUp,
    required this.signInLabel,
    required this.signUpLabel,
    required this.onChanged,
  });

  final bool isSignUp;
  final String signInLabel;
  final String signUpLabel;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    Widget tab(String label, bool value) {
      final selected = isSignUp == value;
      return Expanded(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onChanged == null ? null : () => onChanged!(value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: BoxDecoration(
              gradient: selected ? AppColors.gradientPrimary : null,
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: selected ? Colors.white : AppColors.textSecondary,
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.16),
          width: 1.5,
        ),
      ),
      child: Row(children: [tab(signInLabel, false), tab(signUpLabel, true)]),
    );
  }
}
