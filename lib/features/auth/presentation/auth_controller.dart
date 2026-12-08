import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/analytics/analytics_service.dart';
import '../../../core/supabase/supabase_providers.dart';
import '../data/auth_repository.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(supabaseClientProvider));
});

enum AuthProviderKind { apple, google, email }

/// Ошибки входа по email, которые экран показывает своим текстом.
enum EmailAuthError {
  invalidCredentials,
  alreadyRegistered,
  weakPassword,
  invalidEmail,
  confirmationRequired,
  network,
  unknown,
}

class AuthController extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> signIn(AuthProviderKind provider) async {
    assert(provider != AuthProviderKind.email, 'Email — через submitEmail');
    state = const AsyncLoading();
    final providerName = provider.name;
    try {
      final repo = ref.read(authRepositoryProvider);
      if (provider == AuthProviderKind.apple) {
        await repo.signInWithApple();
      } else {
        await repo.signInWithGoogle();
      }
      _trackSuccess(providerName);
      state = const AsyncData(null);
    } on AuthException catch (e) {
      _trackFailure(providerName, e.message);
      state = AsyncError(e, StackTrace.current);
    } catch (e, st) {
      _trackFailure(providerName, e.runtimeType.toString());
      state = AsyncError(e, st);
    }
  }

  /// Вход или регистрация по email. Ошибку возвращает, а не кладёт в state:
  /// её показывает форма email, а не общий snackbar экрана входа.
  Future<EmailAuthError?> submitEmail({
    required String email,
    required String password,
    required bool isSignUp,
  }) async {
    state = const AsyncLoading();
    final repo = ref.read(authRepositoryProvider);
    try {
      if (isSignUp) {
        await repo.signUpWithEmail(email: email, password: password);
      } else {
        await repo.signInWithEmail(email: email, password: password);
      }
      _trackSuccess('email', isSignUp: isSignUp);
      state = const AsyncData(null);
      return null;
    } on AuthException catch (e) {
      _trackFailure('email', e.code ?? e.message, isSignUp: isSignUp);
      state = const AsyncData(null);
      return _mapEmailError(e);
    } on SocketException {
      _trackFailure('email', 'network', isSignUp: isSignUp);
      state = const AsyncData(null);
      return EmailAuthError.network;
    } catch (e) {
      _trackFailure('email', e.runtimeType.toString(), isSignUp: isSignUp);
      state = const AsyncData(null);
      return EmailAuthError.unknown;
    }
  }

  EmailAuthError _mapEmailError(AuthException e) {
    if (e is AuthRetryableFetchException) return EmailAuthError.network;
    switch (e.code) {
      case 'invalid_credentials':
        return EmailAuthError.invalidCredentials;
      case 'user_already_exists':
      case 'email_exists':
        return EmailAuthError.alreadyRegistered;
      case 'weak_password':
        return EmailAuthError.weakPassword;
      case 'email_address_invalid':
      case 'validation_failed':
        return EmailAuthError.invalidEmail;
      case 'email_not_confirmed':
        return EmailAuthError.confirmationRequired;
    }
    return EmailAuthError.unknown;
  }

  void _trackSuccess(String provider, {bool? isSignUp}) {
    ref.read(analyticsServiceProvider).track('auth_success', {
      'provider': provider,
      if (isSignUp != null) 'mode': isSignUp ? 'sign_up' : 'sign_in',
    });
  }

  void _trackFailure(String provider, String error, {bool? isSignUp}) {
    ref.read(analyticsServiceProvider).track('auth_failed', {
      'provider': provider,
      'error': error,
      if (isSignUp != null) 'mode': isSignUp ? 'sign_up' : 'sign_in',
    });
  }
}

final authControllerProvider = AsyncNotifierProvider<AuthController, void>(
  AuthController.new,
);
