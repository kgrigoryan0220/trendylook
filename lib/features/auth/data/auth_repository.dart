import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/config/app_config.dart';

/// AUTH-01/02/03/04/05 (TECH_SPEC_v1.2.md 5.1) — Apple/Google через нативные
/// SDK, обмен id_token на сессию Supabase (`signInWithIdToken`).
class AuthRepository {
  AuthRepository(this._client);

  final SupabaseClient _client;

  User? get currentUser => _client.auth.currentUser;

  /// AUTH-01: Sign in with Apple (обязателен на iOS при наличии соц. логинов).
  Future<void> signInWithApple() async {
    final rawNonce = _generateNonce();
    final hashedNonce = sha256.convert(utf8.encode(rawNonce)).toString();

    final credential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
      nonce: hashedNonce,
    );

    final idToken = credential.identityToken;
    if (idToken == null) {
      throw const AuthException('Apple Sign In: identityToken отсутствует');
    }

    await _client.auth.signInWithIdToken(
      provider: OAuthProvider.apple,
      idToken: idToken,
      nonce: rawNonce,
    );
  }

  Future<void>? _googleInitFuture;

  /// google_sign_in v7: `initialize` must be called exactly once and awaited
  /// before any other method — гарантируем это лениво здесь.
  Future<void> _ensureGoogleInitialized() {
    final config = AppConfig.current;
    return _googleInitFuture ??= GoogleSignIn.instance.initialize(
      // clientId нужен только iOS; на Android клиент определяется по
      // package name + SHA-1 в Google Cloud.
      clientId: defaultTargetPlatform == TargetPlatform.iOS
          ? config.googleIosClientId
          : null,
      serverClientId: config.googleServerClientId,
    );
  }

  /// AUTH-02: Sign in with Google.
  Future<void> signInWithGoogle() async {
    await _ensureGoogleInitialized();

    final GoogleSignInAccount account;
    try {
      account = await GoogleSignIn.instance.authenticate();
    } on GoogleSignInException catch (e) {
      if (e.code == GoogleSignInExceptionCode.canceled) {
        // Пользователь отменил вход — не ошибка.
        return;
      }
      rethrow;
    }

    final idToken = account.authentication.idToken;
    if (idToken == null) {
      throw const AuthException('Google Sign In: idToken отсутствует');
    }

    await _client.auth.signInWithIdToken(
      provider: OAuthProvider.google,
      idToken: idToken,
    );
  }

  /// Вход по email и паролю.
  Future<void> signInWithEmail({
    required String email,
    required String password,
  }) async {
    await _client.auth.signInWithPassword(email: email, password: password);
  }

  /// Регистрация по email и паролю. Подтверждение email в Supabase выключено,
  /// поэтому сессия приходит сразу. Если её нет — в проекте включили
  /// «Confirm email», и войти без письма не получится.
  Future<void> signUpWithEmail({
    required String email,
    required String password,
  }) async {
    final response = await _client.auth.signUp(
      email: email,
      password: password,
    );
    if (response.session == null) {
      throw const AuthException(
        'Email confirmation is required',
        code: 'email_not_confirmed',
      );
    }
  }

  /// AUTH-05
  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  /// GDPR: удаление аккаунта, фото и истории (Edge Function `delete-account`).
  Future<void> deleteAccount() async {
    final response = await _client.functions.invoke('delete-account');
    if (response.status != 200) {
      throw AuthException('Account deletion failed (${response.status})');
    }
    await _client.auth.signOut();
  }

  String _generateNonce([int length = 32]) {
    const charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(
      length,
      (_) => charset[random.nextInt(charset.length)],
    ).join();
  }
}
