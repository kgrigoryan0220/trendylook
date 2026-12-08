import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/open_external_url.dart';
import '../../../l10n/gen/app_localizations.dart';
import '../../../shared/widgets/primary_button.dart';
import '../../../shared/widgets/secondary_button.dart';
import 'auth_controller.dart';
import 'email_auth_sheet.dart';

/// 4.3 Auth (Trendy_Look_Design_Brief.md).
class AuthScreen extends ConsumerWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final authState = ref.watch(authControllerProvider);
    final isLoading = authState.isLoading;

    ref.listen(authControllerProvider, (previous, next) {
      if (next.hasError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(l10n.authSignInError(next.error.toString()))),
        );
      }
    });

    return Scaffold(
      body: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: RadialGradient(
            center: Alignment(0, -0.7),
            radius: 0.9,
            colors: [Color(0x337B5CFF), AppColors.background],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ShaderMask(
                  shaderCallback: (bounds) =>
                      AppColors.gradientPrimary.createShader(bounds),
                  child: Text(
                    'Trendy Look',
                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                      fontSize: 28,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.authSubtitle,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 40),
                _AppleSignInButton(
                  label: l10n.authAppleButton,
                  isLoading: isLoading,
                  onPressed: () => ref
                      .read(authControllerProvider.notifier)
                      .signIn(AuthProviderKind.apple),
                ),
                const SizedBox(height: 12),
                _GoogleSignInButton(
                  label: l10n.authGoogleButton,
                  isLoading: isLoading,
                  onPressed: () => ref
                      .read(authControllerProvider.notifier)
                      .signIn(AuthProviderKind.google),
                ),
                const SizedBox(height: 16),
                _OrDivider(label: l10n.authOr),
                const SizedBox(height: 16),
                SecondaryButton(
                  label: l10n.authEmailButton,
                  icon: Icons.mail_outline,
                  onPressed: isLoading
                      ? null
                      : () => showEmailAuthSheet(context),
                ),
                const SizedBox(height: 24),
                const _AuthLegalText(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final line = Expanded(
      child: Divider(color: Colors.white.withValues(alpha: 0.12), height: 1),
    );
    return Row(
      children: [
        line,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            label,
            style: const TextStyle(
              color: AppColors.textSecondary,
              fontSize: 12,
            ),
          ),
        ),
        line,
      ],
    );
  }
}

class _AuthLegalText extends StatefulWidget {
  const _AuthLegalText();

  @override
  State<_AuthLegalText> createState() => _AuthLegalTextState();
}

class _AuthLegalTextState extends State<_AuthLegalText> {
  late final TapGestureRecognizer _termsTap;
  late final TapGestureRecognizer _privacyTap;

  @override
  void initState() {
    super.initState();
    _termsTap = TapGestureRecognizer()
      ..onTap = () => openExternalUrl(context, AppConstants.termsOfUseUrl);
    _privacyTap = TapGestureRecognizer()
      ..onTap = () => openExternalUrl(context, AppConstants.privacyPolicyUrl);
  }

  @override
  void dispose() {
    _termsTap.dispose();
    _privacyTap.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    const base = TextStyle(
      color: AppColors.textSecondary,
      fontSize: 11,
      height: 1.4,
    );
    const link = TextStyle(
      color: AppColors.textPrimary,
      fontSize: 11,
      height: 1.4,
      decoration: TextDecoration.underline,
    );

    return Text.rich(
      TextSpan(
        style: base,
        children: [
          TextSpan(text: l10n.authTermsLead),
          TextSpan(
            text: l10n.authTermsLink,
            style: link,
            recognizer: _termsTap,
          ),
          TextSpan(text: l10n.authTermsAnd),
          TextSpan(
            text: l10n.authPrivacyLink,
            style: link,
            recognizer: _privacyTap,
          ),
          TextSpan(text: l10n.authTermsTail),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}

class _AppleSignInButton extends StatelessWidget {
  const _AppleSignInButton({
    required this.label,
    required this.isLoading,
    required this.onPressed,
  });

  final String label;
  final bool isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton.icon(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          side: BorderSide(color: Colors.white.withValues(alpha: 0.15)),
        ),
        icon: const Icon(Icons.apple, size: 20),
        label: Text(label),
      ),
    );
  }
}

class _GoogleSignInButton extends StatelessWidget {
  const _GoogleSignInButton({
    required this.label,
    required this.isLoading,
    required this.onPressed,
  });

  final String label;
  final bool isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: PrimaryButton(
        label: label,
        onPressed: isLoading ? null : onPressed,
        background: Colors.white,
        foregroundColor: AppColors.background,
      ),
    );
  }
}
