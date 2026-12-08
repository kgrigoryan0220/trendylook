// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get splashTagline => 'AI stylist in your pocket';

  @override
  String get onboardingSlide1Title => 'Take a photo\nof your look';

  @override
  String get onboardingSlide1Subtitle =>
      'One photo — and AI will break down your style';

  @override
  String get onboardingSlide2Title => 'Discover your trend %';

  @override
  String get onboardingSlide2Subtitle => 'An honest outfit rating in seconds';

  @override
  String get onboardingSlide3Title => 'Get AI style advice';

  @override
  String get onboardingSlide3Subtitle =>
      'Personalized recommendations for your style';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Start';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingTip1Title => 'Add a statement bag';

  @override
  String get onboardingTip1Description =>
      'A contrasting accessory instantly lifts the look';

  @override
  String get onboardingTip2Title => 'Soften the silhouette';

  @override
  String get onboardingTip2Description =>
      'Try a lighter layer under the blazer';

  @override
  String get onboardingTip3Title => 'Lock in proportions';

  @override
  String get onboardingTip3Description =>
      'A belt defines the waist and sharpens the outfit';

  @override
  String get authSubtitle => 'Sign in to get started';

  @override
  String get authTerms =>
      'By continuing, you agree to the Terms and Privacy Policy';

  @override
  String get authTermsLead => 'By continuing, you agree to the ';

  @override
  String get authTermsLink => 'Terms';

  @override
  String get authTermsAnd => ' and ';

  @override
  String get authPrivacyLink => 'Privacy Policy';

  @override
  String get authTermsTail => '';

  @override
  String get authAppleButton => 'Sign in with Apple';

  @override
  String get authGoogleButton => 'Sign in with Google';

  @override
  String authSignInError(String error) {
    return 'Couldn\'t sign in: $error';
  }

  @override
  String get authOr => 'or';

  @override
  String get authEmailButton => 'Continue with email';

  @override
  String get authEmailTitleSignIn => 'Sign in with email';

  @override
  String get authEmailTitleSignUp => 'Create an account';

  @override
  String get authEmailTabSignIn => 'Sign in';

  @override
  String get authEmailTabSignUp => 'Sign up';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String authPasswordHintSignUp(int count) {
    return 'At least $count characters';
  }

  @override
  String get authShowPassword => 'Show password';

  @override
  String get authHidePassword => 'Hide password';

  @override
  String get authEmailSubmitSignIn => 'Sign in';

  @override
  String get authEmailSubmitSignUp => 'Create account';

  @override
  String get authEmailErrorInvalidEmail => 'Enter a valid email';

  @override
  String get authEmailErrorPasswordEmpty => 'Enter your password';

  @override
  String authEmailErrorPasswordShort(int count) {
    return 'Password must be at least $count characters';
  }

  @override
  String get authEmailErrorInvalidCredentials => 'Wrong email or password';

  @override
  String get authEmailErrorAlreadyRegistered =>
      'This email is already registered. Sign in instead.';

  @override
  String get authEmailErrorWeakPassword =>
      'This password is too weak. Try a longer one.';

  @override
  String get authEmailErrorConfirmationRequired =>
      'Couldn\'t finish sign-up. Please try again later.';

  @override
  String get authEmailErrorNetwork =>
      'No connection. Check your internet and try again.';

  @override
  String get authEmailErrorUnknown => 'Something went wrong. Please try again.';

  @override
  String get homeTitle => 'Home';

  @override
  String get homeRecentChecks => 'Recent checks';

  @override
  String get homeRecentChecksEmpty => 'Your history will appear here';

  @override
  String get homeHeroTitle => 'Check your look';

  @override
  String get homeHeroSubtitle => 'Discover your trend % and get AI advice';

  @override
  String get ctaCamera => 'Take a photo';

  @override
  String get ctaGallery => 'From gallery';

  @override
  String freeChecksLeft(int count) {
    return 'Free checks left: $count';
  }

  @override
  String get graceBannerText =>
      'Your subscription is expiring — update your payment method';

  @override
  String get graceBannerUpdate => 'Update';

  @override
  String get cameraPermissionTitle => 'No camera access';

  @override
  String get cameraPermissionMessage =>
      'Allow camera access in Settings to check your looks';

  @override
  String get cameraUnavailableMessage =>
      'Camera is not available on this device';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get cancel => 'Cancel';

  @override
  String get retake => 'Retake';

  @override
  String get confirm => 'Confirm';

  @override
  String get loadingPhrase1 => 'Analyzing colors…';

  @override
  String get loadingPhrase2 => 'Comparing with 2026 trends…';

  @override
  String get loadingPhrase3 => 'Evaluating silhouette…';

  @override
  String get loadingPhrase4 => 'Calculating final score…';

  @override
  String get analysisErrorGeneric =>
      'Couldn\'t analyze the photo. Try again — this check wasn\'t used.';

  @override
  String get rateLimitedMessage =>
      'Too many checks in a row. Wait a bit and try again.';

  @override
  String get fileTooLarge => 'File is too large (max 10 MB)';

  @override
  String get retry => 'Retry';

  @override
  String get noConnection => 'No connection';

  @override
  String get recommendationsTitle => '💡 Recommendations';

  @override
  String get share => 'Share';

  @override
  String get checkAgain => 'Check again';

  @override
  String get back => 'Back';

  @override
  String get historyTitle => 'History';

  @override
  String historyLoadError(String error) {
    return 'Couldn\'t load history: $error';
  }

  @override
  String get deleteCheckTitle => 'Delete this check?';

  @override
  String get deleteCheckError =>
      'Couldn\'t delete the check. Please try again.';

  @override
  String get delete => 'Delete';

  @override
  String get historyEmpty => 'Your check history will appear here';

  @override
  String get historyEmptyCta => 'Do your first check';

  @override
  String checkLoadError(String error) {
    return 'Couldn\'t load the check: $error';
  }

  @override
  String get profileTitle => 'Profile';

  @override
  String get defaultUserName => 'User';

  @override
  String get subscriptionStatusLabel => 'Subscription status';

  @override
  String subscriptionActiveUntil(String date) {
    return 'Active until $date';
  }

  @override
  String get freeStatus => 'Free';

  @override
  String get graceStatus => 'Grace period';

  @override
  String get notifications => 'Notifications';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get language => 'Language';

  @override
  String get support => 'Support';

  @override
  String get privacyPolicy => 'Privacy Policy';

  @override
  String get termsOfService => 'Terms of Service';

  @override
  String get upgradeToPro => 'Upgrade to Pro';

  @override
  String get logoutConfirmTitle => 'Log out of your account?';

  @override
  String get logout => 'Log out';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountConfirmTitle => 'Delete your account permanently?';

  @override
  String get deleteAccountConfirmMessage =>
      'All your photos, check history, and account data will be removed. This cannot be undone. An active subscription will not cancel automatically — cancel it in your Apple ID settings.';

  @override
  String get deleteAccountError =>
      'Couldn\'t delete your account. Please try again or contact support.';

  @override
  String get manageSubscription => 'Manage subscription';

  @override
  String get linkOpenError => 'Couldn\'t open the link';

  @override
  String get aiConsentTitle => 'Send this photo to OpenAI?';

  @override
  String get aiConsentMessage =>
      'Your photo will be sent to OpenAI to analyze the outfit. It is not used to train models.';

  @override
  String get aiConsentAllow => 'Allow';

  @override
  String get languagePickerTitle => 'Choose language';

  @override
  String get languageSystemDefault => 'System default';

  @override
  String get shareNothingToShare => 'Nothing to share';

  @override
  String get shareChallengeHook => 'Check your look and tag a friend 👀';

  @override
  String shareMessageText(int score, String id) {
    return 'My look got $score% trendiness on Trendy Look! Check yours: trendylook://check/$id';
  }

  @override
  String get paywallNotConfigured =>
      'Payments aren\'t set up yet — add RevenueCat keys';

  @override
  String get promoCodeSectionTitle => 'Have a promo code?';

  @override
  String get promoCodeHint => 'Enter code';

  @override
  String get promoCodeApply => 'Apply';

  @override
  String promoRedeemedUntil(String date) {
    return 'Promo code applied! Pro access until $date';
  }

  @override
  String get promoCodeNotFound => 'This promo code wasn\'t found';

  @override
  String get promoCodeExpired => 'This promo code is no longer valid';

  @override
  String get promoCodeExhausted => 'This promo code has been fully redeemed';

  @override
  String get promoCodeAlreadyRedeemed => 'You\'ve already redeemed this code';

  @override
  String get promoRedeemError => 'Couldn\'t apply the promo code. Try again';

  @override
  String get offlineBanner => 'No connection';

  @override
  String get bottomTabHome => 'Home';

  @override
  String get bottomTabHistory => 'History';

  @override
  String get bottomTabProfile => 'Profile';

  @override
  String get categoryColorPalette => 'Color palette';

  @override
  String get categorySilhouette => 'Silhouette & fit';

  @override
  String get categoryAccessories => 'Accessories';

  @override
  String get categoryFootwear => 'Footwear';
}
