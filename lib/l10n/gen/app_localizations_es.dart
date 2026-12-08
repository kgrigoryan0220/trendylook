// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get splashTagline => 'Tu estilista con IA de bolsillo';

  @override
  String get onboardingSlide1Title => 'Fotografía\ntu look';

  @override
  String get onboardingSlide1Subtitle => 'Una foto — y la IA analiza tu estilo';

  @override
  String get onboardingSlide2Title => 'Descubre tu % de tendencia';

  @override
  String get onboardingSlide2Subtitle =>
      'Una valoración honesta de tu outfit en segundos';

  @override
  String get onboardingSlide3Title => 'Recibe consejos de la IA';

  @override
  String get onboardingSlide3Subtitle =>
      'Recomendaciones personalizadas de estilo';

  @override
  String get onboardingNext => 'Siguiente';

  @override
  String get onboardingStart => 'Empezar';

  @override
  String get onboardingSkip => 'Omitir';

  @override
  String get onboardingTip1Title => 'Añade un bolso protagonista';

  @override
  String get onboardingTip1Description =>
      'Un accesorio en contraste eleva el look al instante';

  @override
  String get onboardingTip2Title => 'Suaviza la silueta';

  @override
  String get onboardingTip2Description =>
      'Prueba una capa más clara bajo la blazer';

  @override
  String get onboardingTip3Title => 'Define las proporciones';

  @override
  String get onboardingTip3Description =>
      'Un cinturón marca la cintura y afina el outfit';

  @override
  String get authSubtitle => 'Inicia sesión para empezar';

  @override
  String get authTerms =>
      'Al continuar, aceptas los Términos y la Política de privacidad';

  @override
  String get authTermsLead => 'Al continuar, aceptas los ';

  @override
  String get authTermsLink => 'Términos';

  @override
  String get authTermsAnd => ' y la ';

  @override
  String get authPrivacyLink => 'Política de privacidad';

  @override
  String get authTermsTail => '';

  @override
  String get authAppleButton => 'Iniciar sesión con Apple';

  @override
  String get authGoogleButton => 'Iniciar sesión con Google';

  @override
  String authSignInError(String error) {
    return 'No se pudo iniciar sesión: $error';
  }

  @override
  String get authOr => 'o';

  @override
  String get authEmailButton => 'Continuar con email';

  @override
  String get authEmailTitleSignIn => 'Inicia sesión con email';

  @override
  String get authEmailTitleSignUp => 'Crear una cuenta';

  @override
  String get authEmailTabSignIn => 'Iniciar sesión';

  @override
  String get authEmailTabSignUp => 'Registrarse';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authPasswordLabel => 'Contraseña';

  @override
  String authPasswordHintSignUp(int count) {
    return 'Al menos $count caracteres';
  }

  @override
  String get authShowPassword => 'Mostrar contraseña';

  @override
  String get authHidePassword => 'Ocultar contraseña';

  @override
  String get authEmailSubmitSignIn => 'Iniciar sesión';

  @override
  String get authEmailSubmitSignUp => 'Crear cuenta';

  @override
  String get authEmailErrorInvalidEmail => 'Introduce un email válido';

  @override
  String get authEmailErrorPasswordEmpty => 'Introduce tu contraseña';

  @override
  String authEmailErrorPasswordShort(int count) {
    return 'La contraseña debe tener al menos $count caracteres';
  }

  @override
  String get authEmailErrorInvalidCredentials =>
      'Email o contraseña incorrectos';

  @override
  String get authEmailErrorAlreadyRegistered =>
      'Este email ya está registrado. Inicia sesión.';

  @override
  String get authEmailErrorWeakPassword =>
      'La contraseña es demasiado débil. Prueba una más larga.';

  @override
  String get authEmailErrorConfirmationRequired =>
      'No se pudo completar el registro. Inténtalo más tarde.';

  @override
  String get authEmailErrorNetwork =>
      'Sin conexión. Revisa tu internet e inténtalo de nuevo.';

  @override
  String get authEmailErrorUnknown => 'Algo salió mal. Inténtalo de nuevo.';

  @override
  String get homeTitle => 'Inicio';

  @override
  String get homeRecentChecks => 'Últimas comprobaciones';

  @override
  String get homeRecentChecksEmpty => 'Aquí aparecerá tu historial';

  @override
  String get homeHeroTitle => 'Comprueba tu look';

  @override
  String get homeHeroSubtitle =>
      'Descubre tu % de tendencia y recibe consejos de la IA';

  @override
  String get ctaCamera => 'Hacer una foto';

  @override
  String get ctaGallery => 'Desde la galería';

  @override
  String freeChecksLeft(int count) {
    return 'Comprobaciones gratuitas restantes: $count';
  }

  @override
  String get graceBannerText =>
      'Tu suscripción está por vencer — actualiza tu método de pago';

  @override
  String get graceBannerUpdate => 'Actualizar';

  @override
  String get cameraPermissionTitle => 'Sin acceso a la cámara';

  @override
  String get cameraPermissionMessage =>
      'Permite el acceso a la cámara en Ajustes para comprobar tus looks';

  @override
  String get cameraUnavailableMessage =>
      'La cámara no está disponible en este dispositivo';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get cancel => 'Cancelar';

  @override
  String get retake => 'Repetir foto';

  @override
  String get confirm => 'Confirmar';

  @override
  String get loadingPhrase1 => 'Analizando colores…';

  @override
  String get loadingPhrase2 => 'Comparando con las tendencias de 2026…';

  @override
  String get loadingPhrase3 => 'Evaluando la silueta…';

  @override
  String get loadingPhrase4 => 'Calculando el resultado final…';

  @override
  String get analysisErrorGeneric =>
      'No se pudo analizar la foto. Inténtalo de nuevo — esta comprobación no se ha descontado.';

  @override
  String get rateLimitedMessage =>
      'Demasiadas comprobaciones seguidas. Espera un momento e inténtalo de nuevo.';

  @override
  String get fileTooLarge => 'El archivo es demasiado grande (máx. 10 MB)';

  @override
  String get retry => 'Reintentar';

  @override
  String get noConnection => 'Sin conexión';

  @override
  String get recommendationsTitle => '💡 Recomendaciones';

  @override
  String get share => 'Compartir';

  @override
  String get checkAgain => 'Otra vez';

  @override
  String get back => 'Atrás';

  @override
  String get historyTitle => 'Historial';

  @override
  String historyLoadError(String error) {
    return 'No se pudo cargar el historial: $error';
  }

  @override
  String get deleteCheckTitle => '¿Eliminar esta comprobación?';

  @override
  String get deleteCheckError =>
      'No se pudo eliminar la comprobación. Inténtalo de nuevo.';

  @override
  String get delete => 'Eliminar';

  @override
  String get historyEmpty => 'Aquí aparecerá tu historial de comprobaciones';

  @override
  String get historyEmptyCta => 'Haz tu primera comprobación';

  @override
  String checkLoadError(String error) {
    return 'No se pudo cargar la comprobación: $error';
  }

  @override
  String get profileTitle => 'Perfil';

  @override
  String get defaultUserName => 'Usuario';

  @override
  String get subscriptionStatusLabel => 'Estado de la suscripción';

  @override
  String subscriptionActiveUntil(String date) {
    return 'Activa hasta el $date';
  }

  @override
  String get freeStatus => 'Gratis';

  @override
  String get graceStatus => 'Periodo de gracia';

  @override
  String get notifications => 'Notificaciones';

  @override
  String get comingSoon => 'Próximamente';

  @override
  String get language => 'Idioma';

  @override
  String get support => 'Soporte';

  @override
  String get privacyPolicy => 'Política de privacidad';

  @override
  String get termsOfService => 'Términos de servicio';

  @override
  String get upgradeToPro => 'Pasar a Pro';

  @override
  String get logoutConfirmTitle => '¿Cerrar sesión?';

  @override
  String get logout => 'Cerrar sesión';

  @override
  String get deleteAccount => 'Eliminar cuenta';

  @override
  String get deleteAccountConfirmTitle =>
      '¿Eliminar tu cuenta permanentemente?';

  @override
  String get deleteAccountConfirmMessage =>
      'Se eliminarán todas tus fotos, el historial y los datos de la cuenta. Esta acción no se puede deshacer. La suscripción activa no se cancelará automáticamente: cancélala en los ajustes de tu Apple ID.';

  @override
  String get deleteAccountError =>
      'No se pudo eliminar la cuenta. Inténtalo de nuevo o contacta con soporte.';

  @override
  String get manageSubscription => 'Gestionar suscripción';

  @override
  String get linkOpenError => 'No se pudo abrir el enlace';

  @override
  String get aiConsentTitle => '¿Enviar esta foto a OpenAI?';

  @override
  String get aiConsentMessage =>
      'Tu foto se enviará a OpenAI para analizar el look. No se usa para entrenar modelos.';

  @override
  String get aiConsentAllow => 'Permitir';

  @override
  String get languagePickerTitle => 'Elige el idioma';

  @override
  String get languageSystemDefault => 'Predeterminado del sistema';

  @override
  String get shareNothingToShare => 'No hay nada que compartir';

  @override
  String get shareChallengeHook => 'Comprueba tu look y etiqueta a un amigo 👀';

  @override
  String shareMessageText(int score, String id) {
    return '¡Mi look obtuvo $score% de tendencia en Trendy Look! Comprueba el tuyo: trendylook://check/$id';
  }

  @override
  String get paywallNotConfigured =>
      'Los pagos aún no están configurados — añade las claves de RevenueCat';

  @override
  String get promoCodeSectionTitle => '¿Tienes un código promocional?';

  @override
  String get promoCodeHint => 'Introduce el código';

  @override
  String get promoCodeApply => 'Aplicar';

  @override
  String promoRedeemedUntil(String date) {
    return '¡Código aplicado! Acceso Pro hasta $date';
  }

  @override
  String get promoCodeNotFound => 'No se encontró este código promocional';

  @override
  String get promoCodeExpired => 'Este código ya no es válido';

  @override
  String get promoCodeExhausted => 'Este código ya se ha agotado';

  @override
  String get promoCodeAlreadyRedeemed => 'Ya has usado este código';

  @override
  String get promoRedeemError =>
      'No se pudo aplicar el código. Inténtalo de nuevo';

  @override
  String get offlineBanner => 'Sin conexión';

  @override
  String get bottomTabHome => 'Inicio';

  @override
  String get bottomTabHistory => 'Historial';

  @override
  String get bottomTabProfile => 'Perfil';

  @override
  String get categoryColorPalette => 'Paleta de colores';

  @override
  String get categorySilhouette => 'Silueta y ajuste';

  @override
  String get categoryAccessories => 'Accesorios';

  @override
  String get categoryFootwear => 'Calzado';
}
