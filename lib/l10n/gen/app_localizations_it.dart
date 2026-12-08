// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get splashTagline => 'Il tuo stylist IA tascabile';

  @override
  String get onboardingSlide1Title => 'Fotografa\nil tuo look';

  @override
  String get onboardingSlide1Subtitle =>
      'Una foto — e l\'IA analizza il tuo stile';

  @override
  String get onboardingSlide2Title => 'Scopri la tua % di tendenza';

  @override
  String get onboardingSlide2Subtitle =>
      'Una valutazione onesta del look in pochi secondi';

  @override
  String get onboardingSlide3Title => 'Ricevi consigli dall\'IA';

  @override
  String get onboardingSlide3Subtitle =>
      'Raccomandazioni di stile personalizzate';

  @override
  String get onboardingNext => 'Avanti';

  @override
  String get onboardingStart => 'Inizia';

  @override
  String get onboardingSkip => 'Salta';

  @override
  String get onboardingTip1Title => 'Aggiungi una borsa statement';

  @override
  String get onboardingTip1Description =>
      'Un accessorio a contrasto alza subito il look';

  @override
  String get onboardingTip2Title => 'Ammorbidisci la silhouette';

  @override
  String get onboardingTip2Description =>
      'Prova uno strato più chiaro sotto la blazer';

  @override
  String get onboardingTip3Title => 'Blocca le proporzioni';

  @override
  String get onboardingTip3Description =>
      'Una cintura definisce il punto vita e raffina l\'outfit';

  @override
  String get authSubtitle => 'Accedi per iniziare';

  @override
  String get authTerms => 'Continuando, accetti i Termini e la Privacy Policy';

  @override
  String get authTermsLead => 'Continuando, accetti i ';

  @override
  String get authTermsLink => 'Termini';

  @override
  String get authTermsAnd => ' e la ';

  @override
  String get authPrivacyLink => 'Privacy Policy';

  @override
  String get authTermsTail => '';

  @override
  String get authAppleButton => 'Accedi con Apple';

  @override
  String get authGoogleButton => 'Accedi con Google';

  @override
  String authSignInError(String error) {
    return 'Accesso non riuscito: $error';
  }

  @override
  String get authOr => 'oppure';

  @override
  String get authEmailButton => 'Continua con l\'email';

  @override
  String get authEmailTitleSignIn => 'Accedi con l\'email';

  @override
  String get authEmailTitleSignUp => 'Crea un account';

  @override
  String get authEmailTabSignIn => 'Accedi';

  @override
  String get authEmailTabSignUp => 'Registrati';

  @override
  String get authEmailLabel => 'Email';

  @override
  String get authPasswordLabel => 'Password';

  @override
  String authPasswordHintSignUp(int count) {
    return 'Almeno $count caratteri';
  }

  @override
  String get authShowPassword => 'Mostra password';

  @override
  String get authHidePassword => 'Nascondi password';

  @override
  String get authEmailSubmitSignIn => 'Accedi';

  @override
  String get authEmailSubmitSignUp => 'Crea account';

  @override
  String get authEmailErrorInvalidEmail => 'Inserisci un\'email valida';

  @override
  String get authEmailErrorPasswordEmpty => 'Inserisci la password';

  @override
  String authEmailErrorPasswordShort(int count) {
    return 'La password deve avere almeno $count caratteri';
  }

  @override
  String get authEmailErrorInvalidCredentials => 'Email o password errate';

  @override
  String get authEmailErrorAlreadyRegistered =>
      'Questa email è già registrata. Accedi invece.';

  @override
  String get authEmailErrorWeakPassword =>
      'Password troppo debole. Provane una più lunga.';

  @override
  String get authEmailErrorConfirmationRequired =>
      'Impossibile completare la registrazione. Riprova più tardi.';

  @override
  String get authEmailErrorNetwork =>
      'Nessuna connessione. Controlla internet e riprova.';

  @override
  String get authEmailErrorUnknown => 'Qualcosa è andato storto. Riprova.';

  @override
  String get homeTitle => 'Home';

  @override
  String get homeRecentChecks => 'Controlli recenti';

  @override
  String get homeRecentChecksEmpty => 'Qui apparirà la tua cronologia';

  @override
  String get homeHeroTitle => 'Controlla il tuo look';

  @override
  String get homeHeroSubtitle =>
      'Scopri la tua % di tendenza e ricevi consigli dall\'IA';

  @override
  String get ctaCamera => 'Scatta una foto';

  @override
  String get ctaGallery => 'Dalla galleria';

  @override
  String freeChecksLeft(int count) {
    return 'Controlli gratuiti rimasti: $count';
  }

  @override
  String get graceBannerText =>
      'Il tuo abbonamento sta per scadere — aggiorna il metodo di pagamento';

  @override
  String get graceBannerUpdate => 'Aggiorna';

  @override
  String get cameraPermissionTitle => 'Nessun accesso alla fotocamera';

  @override
  String get cameraPermissionMessage =>
      'Consenti l\'accesso alla fotocamera nelle Impostazioni per controllare i tuoi look';

  @override
  String get cameraUnavailableMessage =>
      'La fotocamera non è disponibile su questo dispositivo';

  @override
  String get openSettings => 'Apri Impostazioni';

  @override
  String get cancel => 'Annulla';

  @override
  String get retake => 'Rifai la foto';

  @override
  String get confirm => 'Conferma';

  @override
  String get loadingPhrase1 => 'Analisi dei colori…';

  @override
  String get loadingPhrase2 => 'Confronto con le tendenze 2026…';

  @override
  String get loadingPhrase3 => 'Valutazione della silhouette…';

  @override
  String get loadingPhrase4 => 'Calcolo del punteggio finale…';

  @override
  String get analysisErrorGeneric =>
      'Impossibile analizzare la foto. Riprova — questo controllo non è stato conteggiato.';

  @override
  String get rateLimitedMessage =>
      'Troppi controlli di fila. Aspetta un attimo e riprova.';

  @override
  String get fileTooLarge => 'Il file è troppo grande (max 10 MB)';

  @override
  String get retry => 'Riprova';

  @override
  String get noConnection => 'Nessuna connessione';

  @override
  String get recommendationsTitle => '💡 Consigli';

  @override
  String get share => 'Condividi';

  @override
  String get checkAgain => 'Rifai il controllo';

  @override
  String get back => 'Indietro';

  @override
  String get historyTitle => 'Cronologia';

  @override
  String historyLoadError(String error) {
    return 'Impossibile caricare la cronologia: $error';
  }

  @override
  String get deleteCheckTitle => 'Eliminare questo controllo?';

  @override
  String get deleteCheckError => 'Impossibile eliminare il controllo. Riprova.';

  @override
  String get delete => 'Elimina';

  @override
  String get historyEmpty => 'Qui apparirà la cronologia dei tuoi controlli';

  @override
  String get historyEmptyCta => 'Fai il tuo primo controllo';

  @override
  String checkLoadError(String error) {
    return 'Impossibile caricare il controllo: $error';
  }

  @override
  String get profileTitle => 'Profilo';

  @override
  String get defaultUserName => 'Utente';

  @override
  String get subscriptionStatusLabel => 'Stato dell\'abbonamento';

  @override
  String subscriptionActiveUntil(String date) {
    return 'Attiva fino al $date';
  }

  @override
  String get freeStatus => 'Free';

  @override
  String get graceStatus => 'Periodo di grazia';

  @override
  String get notifications => 'Notifiche';

  @override
  String get comingSoon => 'Presto';

  @override
  String get language => 'Lingua';

  @override
  String get support => 'Assistenza';

  @override
  String get privacyPolicy => 'Informativa sulla privacy';

  @override
  String get termsOfService => 'Termini di servizio';

  @override
  String get upgradeToPro => 'Passa a Pro';

  @override
  String get logoutConfirmTitle => 'Uscire dall\'account?';

  @override
  String get logout => 'Esci';

  @override
  String get deleteAccount => 'Elimina account';

  @override
  String get deleteAccountConfirmTitle =>
      'Eliminare l\'account in modo permanente?';

  @override
  String get deleteAccountConfirmMessage =>
      'Tutte le foto, la cronologia e i dati dell\'account verranno eliminati. Questa azione non può essere annullata. L\'abbonamento attivo non si annullerà automaticamente: annullalo nelle impostazioni dell\'Apple ID.';

  @override
  String get deleteAccountError =>
      'Impossibile eliminare l\'account. Riprova o contatta l\'assistenza.';

  @override
  String get manageSubscription => 'Gestisci abbonamento';

  @override
  String get linkOpenError => 'Impossibile aprire il link';

  @override
  String get aiConsentTitle => 'Inviare questa foto a OpenAI?';

  @override
  String get aiConsentMessage =>
      'La foto verrà inviata a OpenAI per analizzare il look e non viene usata per addestrare i modelli.';

  @override
  String get aiConsentAllow => 'Consenti';

  @override
  String get languagePickerTitle => 'Scegli la lingua';

  @override
  String get languageSystemDefault => 'Predefinito di sistema';

  @override
  String get shareNothingToShare => 'Niente da condividere';

  @override
  String get shareChallengeHook => 'Controlla il tuo look e tagga un amico 👀';

  @override
  String shareMessageText(int score, String id) {
    return 'Il mio look ha ottenuto $score% di trendiness su Trendy Look! Controlla il tuo: trendylook://check/$id';
  }

  @override
  String get paywallNotConfigured =>
      'I pagamenti non sono ancora configurati — aggiungi le chiavi RevenueCat';

  @override
  String get promoCodeSectionTitle => 'Hai un codice promozionale?';

  @override
  String get promoCodeHint => 'Inserisci il codice';

  @override
  String get promoCodeApply => 'Applica';

  @override
  String promoRedeemedUntil(String date) {
    return 'Codice applicato! Accesso Pro fino al $date';
  }

  @override
  String get promoCodeNotFound => 'Codice promozionale non trovato';

  @override
  String get promoCodeExpired => 'Questo codice non è più valido';

  @override
  String get promoCodeExhausted => 'Questo codice è esaurito';

  @override
  String get promoCodeAlreadyRedeemed => 'Hai già usato questo codice';

  @override
  String get promoRedeemError => 'Impossibile applicare il codice. Riprova';

  @override
  String get offlineBanner => 'Nessuna connessione';

  @override
  String get bottomTabHome => 'Home';

  @override
  String get bottomTabHistory => 'Cronologia';

  @override
  String get bottomTabProfile => 'Profilo';

  @override
  String get categoryColorPalette => 'Palette colori';

  @override
  String get categorySilhouette => 'Silhouette e vestibilità';

  @override
  String get categoryAccessories => 'Accessori';

  @override
  String get categoryFootwear => 'Calzature';
}
