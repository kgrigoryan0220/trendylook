// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get splashTagline => 'Ton styliste IA de poche';

  @override
  String get onboardingSlide1Title => 'Photographie\nton look';

  @override
  String get onboardingSlide1Subtitle =>
      'Une photo — et l\'IA décortique ton style';

  @override
  String get onboardingSlide2Title => 'Découvre ton % de tendance';

  @override
  String get onboardingSlide2Subtitle =>
      'Une évaluation honnête de ta tenue en quelques secondes';

  @override
  String get onboardingSlide3Title => 'Reçois des conseils de l\'IA';

  @override
  String get onboardingSlide3Subtitle =>
      'Des recommandations de style personnalisées';

  @override
  String get onboardingNext => 'Suivant';

  @override
  String get onboardingStart => 'Commencer';

  @override
  String get onboardingSkip => 'Passer';

  @override
  String get onboardingTip1Title => 'Ajoute un sac statement';

  @override
  String get onboardingTip1Description =>
      'Un accessoire contrasté sublime le look immédiatement';

  @override
  String get onboardingTip2Title => 'Adoucis la silhouette';

  @override
  String get onboardingTip2Description =>
      'Essaie une couche plus claire sous le blazer';

  @override
  String get onboardingTip3Title => 'Fixe les proportions';

  @override
  String get onboardingTip3Description =>
      'Une ceinture marque la taille et affine la tenue';

  @override
  String get authSubtitle => 'Connecte-toi pour commencer';

  @override
  String get authTerms =>
      'En continuant, tu acceptes les Conditions et la Politique de confidentialité';

  @override
  String get authTermsLead => 'En continuant, tu acceptes les ';

  @override
  String get authTermsLink => 'Conditions';

  @override
  String get authTermsAnd => ' et la ';

  @override
  String get authPrivacyLink => 'Politique de confidentialité';

  @override
  String get authTermsTail => '';

  @override
  String get authAppleButton => 'Se connecter avec Apple';

  @override
  String get authGoogleButton => 'Se connecter avec Google';

  @override
  String authSignInError(String error) {
    return 'Connexion impossible : $error';
  }

  @override
  String get authOr => 'ou';

  @override
  String get authEmailButton => 'Continuer avec l\'e-mail';

  @override
  String get authEmailTitleSignIn => 'Connexion par e-mail';

  @override
  String get authEmailTitleSignUp => 'Créer un compte';

  @override
  String get authEmailTabSignIn => 'Connexion';

  @override
  String get authEmailTabSignUp => 'Inscription';

  @override
  String get authEmailLabel => 'E-mail';

  @override
  String get authPasswordLabel => 'Mot de passe';

  @override
  String authPasswordHintSignUp(int count) {
    return 'Au moins $count caractères';
  }

  @override
  String get authShowPassword => 'Afficher le mot de passe';

  @override
  String get authHidePassword => 'Masquer le mot de passe';

  @override
  String get authEmailSubmitSignIn => 'Se connecter';

  @override
  String get authEmailSubmitSignUp => 'Créer un compte';

  @override
  String get authEmailErrorInvalidEmail => 'Saisis une adresse e-mail valide';

  @override
  String get authEmailErrorPasswordEmpty => 'Saisis ton mot de passe';

  @override
  String authEmailErrorPasswordShort(int count) {
    return 'Le mot de passe doit contenir au moins $count caractères';
  }

  @override
  String get authEmailErrorInvalidCredentials =>
      'E-mail ou mot de passe incorrect';

  @override
  String get authEmailErrorAlreadyRegistered =>
      'Cet e-mail est déjà inscrit. Connecte-toi plutôt.';

  @override
  String get authEmailErrorWeakPassword =>
      'Ce mot de passe est trop faible. Essaie-en un plus long.';

  @override
  String get authEmailErrorConfirmationRequired =>
      'Impossible de terminer l\'inscription. Réessaie plus tard.';

  @override
  String get authEmailErrorNetwork =>
      'Pas de connexion. Vérifie ton internet et réessaie.';

  @override
  String get authEmailErrorUnknown => 'Un problème est survenu. Réessaie.';

  @override
  String get homeTitle => 'Accueil';

  @override
  String get homeRecentChecks => 'Dernières analyses';

  @override
  String get homeRecentChecksEmpty => 'Ton historique apparaîtra ici';

  @override
  String get homeHeroTitle => 'Analyse ton look';

  @override
  String get homeHeroSubtitle =>
      'Découvre ton % de tendance et reçois des conseils de l\'IA';

  @override
  String get ctaCamera => 'Prendre une photo';

  @override
  String get ctaGallery => 'Depuis la galerie';

  @override
  String freeChecksLeft(int count) {
    return 'Analyses gratuites restantes : $count';
  }

  @override
  String get graceBannerText =>
      'Ton abonnement arrive à expiration — mets à jour ton moyen de paiement';

  @override
  String get graceBannerUpdate => 'Mettre à jour';

  @override
  String get cameraPermissionTitle => 'Pas d\'accès à l\'appareil photo';

  @override
  String get cameraPermissionMessage =>
      'Autorise l\'accès à l\'appareil photo dans les réglages pour analyser tes looks';

  @override
  String get cameraUnavailableMessage =>
      'L\'appareil photo n\'est pas disponible sur cet appareil';

  @override
  String get openSettings => 'Ouvrir les réglages';

  @override
  String get cancel => 'Annuler';

  @override
  String get retake => 'Reprendre la photo';

  @override
  String get confirm => 'Confirmer';

  @override
  String get loadingPhrase1 => 'Analyse des couleurs…';

  @override
  String get loadingPhrase2 => 'Comparaison avec les tendances 2026…';

  @override
  String get loadingPhrase3 => 'Évaluation de la silhouette…';

  @override
  String get loadingPhrase4 => 'Calcul du score final…';

  @override
  String get analysisErrorGeneric =>
      'Impossible d\'analyser la photo. Réessaie — cette analyse n\'a pas été décomptée.';

  @override
  String get rateLimitedMessage =>
      'Trop d\'analyses à la suite. Attends un peu puis réessaie.';

  @override
  String get fileTooLarge => 'Le fichier est trop volumineux (max. 10 Mo)';

  @override
  String get retry => 'Réessayer';

  @override
  String get noConnection => 'Pas de connexion';

  @override
  String get recommendationsTitle => '💡 Recommandations';

  @override
  String get share => 'Partager';

  @override
  String get checkAgain => 'Recommencer';

  @override
  String get back => 'Retour';

  @override
  String get historyTitle => 'Historique';

  @override
  String historyLoadError(String error) {
    return 'Impossible de charger l\'historique : $error';
  }

  @override
  String get deleteCheckTitle => 'Supprimer cette analyse ?';

  @override
  String get deleteCheckError =>
      'Impossible de supprimer l\'analyse. Réessaie.';

  @override
  String get delete => 'Supprimer';

  @override
  String get historyEmpty => 'Ton historique d\'analyses apparaîtra ici';

  @override
  String get historyEmptyCta => 'Fais ta première analyse';

  @override
  String checkLoadError(String error) {
    return 'Impossible de charger l\'analyse : $error';
  }

  @override
  String get profileTitle => 'Profil';

  @override
  String get defaultUserName => 'Utilisateur';

  @override
  String get subscriptionStatusLabel => 'Statut de l\'abonnement';

  @override
  String subscriptionActiveUntil(String date) {
    return 'Active jusqu\'au $date';
  }

  @override
  String get freeStatus => 'Gratuit';

  @override
  String get graceStatus => 'Période de grâce';

  @override
  String get notifications => 'Notifications';

  @override
  String get comingSoon => 'Bientôt disponible';

  @override
  String get language => 'Langue';

  @override
  String get support => 'Assistance';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get termsOfService => 'Conditions d\'utilisation';

  @override
  String get upgradeToPro => 'Passer à Pro';

  @override
  String get logoutConfirmTitle => 'Se déconnecter du compte ?';

  @override
  String get logout => 'Se déconnecter';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get deleteAccountConfirmTitle =>
      'Supprimer définitivement ton compte ?';

  @override
  String get deleteAccountConfirmMessage =>
      'Toutes tes photos, ton historique et tes données seront supprimés. Cette action est irréversible. Un abonnement actif ne sera pas annulé automatiquement — annule-le dans les réglages de ton identifiant Apple.';

  @override
  String get deleteAccountError =>
      'Impossible de supprimer le compte. Réessaie ou contacte l\'assistance.';

  @override
  String get manageSubscription => 'Gérer l\'abonnement';

  @override
  String get linkOpenError => 'Impossible d\'ouvrir le lien';

  @override
  String get aiConsentTitle => 'Envoyer cette photo à OpenAI ?';

  @override
  String get aiConsentMessage =>
      'Ta photo sera envoyée à OpenAI pour analyser le look. Elle n\'est pas utilisée pour entraîner les modèles.';

  @override
  String get aiConsentAllow => 'Autoriser';

  @override
  String get languagePickerTitle => 'Choisir la langue';

  @override
  String get languageSystemDefault => 'Paramètres système';

  @override
  String get shareNothingToShare => 'Rien à partager';

  @override
  String get shareChallengeHook => 'Analyse ton look et identifie un ami 👀';

  @override
  String shareMessageText(int score, String id) {
    return 'Mon look a obtenu $score% de tendance sur Trendy Look ! Vérifie le tien : trendylook://check/$id';
  }

  @override
  String get paywallNotConfigured =>
      'Les paiements ne sont pas encore configurés — ajoute les clés RevenueCat';

  @override
  String get promoCodeSectionTitle => 'Tu as un code promo ?';

  @override
  String get promoCodeHint => 'Entre le code';

  @override
  String get promoCodeApply => 'Appliquer';

  @override
  String promoRedeemedUntil(String date) {
    return 'Code appliqué ! Accès Pro jusqu\'au $date';
  }

  @override
  String get promoCodeNotFound => 'Ce code promo est introuvable';

  @override
  String get promoCodeExpired => 'Ce code n\'est plus valide';

  @override
  String get promoCodeExhausted => 'Ce code a déjà été entièrement utilisé';

  @override
  String get promoCodeAlreadyRedeemed => 'Tu as déjà utilisé ce code';

  @override
  String get promoRedeemError => 'Impossible d\'appliquer le code. Réessaie';

  @override
  String get offlineBanner => 'Pas de connexion';

  @override
  String get bottomTabHome => 'Accueil';

  @override
  String get bottomTabHistory => 'Historique';

  @override
  String get bottomTabProfile => 'Profil';

  @override
  String get categoryColorPalette => 'Palette de couleurs';

  @override
  String get categorySilhouette => 'Silhouette et coupe';

  @override
  String get categoryAccessories => 'Accessoires';

  @override
  String get categoryFootwear => 'Chaussures';
}
