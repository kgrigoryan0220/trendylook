// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get splashTagline => 'Seu estilista de IA de bolso';

  @override
  String get onboardingSlide1Title => 'Fotografe\nseu look';

  @override
  String get onboardingSlide1Subtitle => 'Uma foto — e a IA analisa seu estilo';

  @override
  String get onboardingSlide2Title => 'Descubra seu % de tendência';

  @override
  String get onboardingSlide2Subtitle =>
      'Uma avaliação honesta do look em segundos';

  @override
  String get onboardingSlide3Title => 'Receba dicas da IA';

  @override
  String get onboardingSlide3Subtitle =>
      'Recomendações de estilo personalizadas';

  @override
  String get onboardingNext => 'Avançar';

  @override
  String get onboardingStart => 'Começar';

  @override
  String get onboardingSkip => 'Pular';

  @override
  String get onboardingTip1Title => 'Adicione uma bolsa statement';

  @override
  String get onboardingTip1Description =>
      'Um acessório em contraste eleva o look na hora';

  @override
  String get onboardingTip2Title => 'Suavize a silhueta';

  @override
  String get onboardingTip2Description =>
      'Experimente uma camada mais clara sob o blazer';

  @override
  String get onboardingTip3Title => 'Feche as proporções';

  @override
  String get onboardingTip3Description =>
      'Um cinto marca a cintura e afina o outfit';

  @override
  String get authSubtitle => 'Entre para começar';

  @override
  String get authTerms =>
      'Ao continuar, você concorda com os Termos e a Política de Privacidade';

  @override
  String get authTermsLead => 'Ao continuar, você concorda com os ';

  @override
  String get authTermsLink => 'Termos';

  @override
  String get authTermsAnd => ' e a ';

  @override
  String get authPrivacyLink => 'Política de Privacidade';

  @override
  String get authTermsTail => '';

  @override
  String get authAppleButton => 'Entrar com a Apple';

  @override
  String get authGoogleButton => 'Entrar com o Google';

  @override
  String authSignInError(String error) {
    return 'Não foi possível entrar: $error';
  }

  @override
  String get authOr => 'ou';

  @override
  String get authEmailButton => 'Continuar com e-mail';

  @override
  String get authEmailTitleSignIn => 'Entrar com e-mail';

  @override
  String get authEmailTitleSignUp => 'Criar conta';

  @override
  String get authEmailTabSignIn => 'Entrar';

  @override
  String get authEmailTabSignUp => 'Cadastrar';

  @override
  String get authEmailLabel => 'E-mail';

  @override
  String get authPasswordLabel => 'Senha';

  @override
  String authPasswordHintSignUp(int count) {
    return 'Pelo menos $count caracteres';
  }

  @override
  String get authShowPassword => 'Mostrar senha';

  @override
  String get authHidePassword => 'Ocultar senha';

  @override
  String get authEmailSubmitSignIn => 'Entrar';

  @override
  String get authEmailSubmitSignUp => 'Criar conta';

  @override
  String get authEmailErrorInvalidEmail => 'Digite um e-mail válido';

  @override
  String get authEmailErrorPasswordEmpty => 'Digite sua senha';

  @override
  String authEmailErrorPasswordShort(int count) {
    return 'A senha deve ter pelo menos $count caracteres';
  }

  @override
  String get authEmailErrorInvalidCredentials => 'E-mail ou senha incorretos';

  @override
  String get authEmailErrorAlreadyRegistered =>
      'Este e-mail já está cadastrado. Entre na sua conta.';

  @override
  String get authEmailErrorWeakPassword =>
      'Senha fraca demais. Tente uma mais longa.';

  @override
  String get authEmailErrorConfirmationRequired =>
      'Não foi possível concluir o cadastro. Tente mais tarde.';

  @override
  String get authEmailErrorNetwork =>
      'Sem conexão. Verifique a internet e tente novamente.';

  @override
  String get authEmailErrorUnknown => 'Algo deu errado. Tente novamente.';

  @override
  String get homeTitle => 'Início';

  @override
  String get homeRecentChecks => 'Verificações recentes';

  @override
  String get homeRecentChecksEmpty => 'Seu histórico vai aparecer aqui';

  @override
  String get homeHeroTitle => 'Verifique seu look';

  @override
  String get homeHeroSubtitle =>
      'Descubra seu % de tendência e receba dicas da IA';

  @override
  String get ctaCamera => 'Tirar uma foto';

  @override
  String get ctaGallery => 'Da galeria';

  @override
  String freeChecksLeft(int count) {
    return 'Verificações gratuitas restantes: $count';
  }

  @override
  String get graceBannerText =>
      'Sua assinatura está expirando — atualize sua forma de pagamento';

  @override
  String get graceBannerUpdate => 'Atualizar';

  @override
  String get cameraPermissionTitle => 'Sem acesso à câmera';

  @override
  String get cameraPermissionMessage =>
      'Permita o acesso à câmera nas Configurações para verificar seus looks';

  @override
  String get cameraUnavailableMessage =>
      'A câmera não está disponível neste dispositivo';

  @override
  String get openSettings => 'Abrir Configurações';

  @override
  String get cancel => 'Cancelar';

  @override
  String get retake => 'Tirar novamente';

  @override
  String get confirm => 'Confirmar';

  @override
  String get loadingPhrase1 => 'Analisando as cores…';

  @override
  String get loadingPhrase2 => 'Comparando com as tendências de 2026…';

  @override
  String get loadingPhrase3 => 'Avaliando a silhueta…';

  @override
  String get loadingPhrase4 => 'Calculando o resultado final…';

  @override
  String get analysisErrorGeneric =>
      'Não foi possível analisar a foto. Tente novamente — esta verificação não foi descontada.';

  @override
  String get rateLimitedMessage =>
      'Muitas verificações seguidas. Espere um pouco e tente novamente.';

  @override
  String get fileTooLarge => 'O arquivo é muito grande (máx. 10 MB)';

  @override
  String get retry => 'Tentar novamente';

  @override
  String get noConnection => 'Sem conexão';

  @override
  String get recommendationsTitle => '💡 Recomendações';

  @override
  String get share => 'Compartilhar';

  @override
  String get checkAgain => 'Verificar de novo';

  @override
  String get back => 'Voltar';

  @override
  String get historyTitle => 'Histórico';

  @override
  String historyLoadError(String error) {
    return 'Não foi possível carregar o histórico: $error';
  }

  @override
  String get deleteCheckTitle => 'Excluir esta verificação?';

  @override
  String get deleteCheckError =>
      'Não foi possível excluir a verificação. Tente de novo.';

  @override
  String get delete => 'Excluir';

  @override
  String get historyEmpty => 'Seu histórico de verificações vai aparecer aqui';

  @override
  String get historyEmptyCta => 'Faça sua primeira verificação';

  @override
  String checkLoadError(String error) {
    return 'Não foi possível carregar a verificação: $error';
  }

  @override
  String get profileTitle => 'Perfil';

  @override
  String get defaultUserName => 'Usuário';

  @override
  String get subscriptionStatusLabel => 'Status da assinatura';

  @override
  String subscriptionActiveUntil(String date) {
    return 'Ativa até $date';
  }

  @override
  String get freeStatus => 'Grátis';

  @override
  String get graceStatus => 'Período de carência';

  @override
  String get notifications => 'Notificações';

  @override
  String get comingSoon => 'Em breve';

  @override
  String get language => 'Idioma';

  @override
  String get support => 'Suporte';

  @override
  String get privacyPolicy => 'Política de Privacidade';

  @override
  String get termsOfService => 'Termos de Uso';

  @override
  String get upgradeToPro => 'Assinar o Pro';

  @override
  String get logoutConfirmTitle => 'Sair da conta?';

  @override
  String get logout => 'Sair';

  @override
  String get deleteAccount => 'Excluir conta';

  @override
  String get deleteAccountConfirmTitle => 'Excluir sua conta permanentemente?';

  @override
  String get deleteAccountConfirmMessage =>
      'Todas as fotos, o histórico e os dados da conta serão removidos. Esta ação não pode ser desfeita. Uma assinatura ativa não será cancelada automaticamente — cancele-a nos ajustes do Apple ID.';

  @override
  String get deleteAccountError =>
      'Não foi possível excluir a conta. Tente novamente ou entre em contato com o suporte.';

  @override
  String get manageSubscription => 'Gerenciar assinatura';

  @override
  String get linkOpenError => 'Não foi possível abrir o link';

  @override
  String get aiConsentTitle => 'Enviar esta foto para a OpenAI?';

  @override
  String get aiConsentMessage =>
      'Sua foto será enviada à OpenAI para analisar o look. Ela não é usada para treinar modelos.';

  @override
  String get aiConsentAllow => 'Permitir';

  @override
  String get languagePickerTitle => 'Escolha o idioma';

  @override
  String get languageSystemDefault => 'Padrão do sistema';

  @override
  String get shareNothingToShare => 'Nada para compartilhar';

  @override
  String get shareChallengeHook => 'Verifique seu look e marque um amigo 👀';

  @override
  String shareMessageText(int score, String id) {
    return 'Meu look teve $score% de trendiness no Trendy Look! Confira o seu: trendylook://check/$id';
  }

  @override
  String get paywallNotConfigured =>
      'Os pagamentos ainda não foram configurados — adicione as chaves do RevenueCat';

  @override
  String get promoCodeSectionTitle => 'Tem um código promocional?';

  @override
  String get promoCodeHint => 'Digite o código';

  @override
  String get promoCodeApply => 'Aplicar';

  @override
  String promoRedeemedUntil(String date) {
    return 'Código aplicado! Acesso Pro até $date';
  }

  @override
  String get promoCodeNotFound => 'Este código promocional não foi encontrado';

  @override
  String get promoCodeExpired => 'Este código não é mais válido';

  @override
  String get promoCodeExhausted => 'Este código já foi totalmente resgatado';

  @override
  String get promoCodeAlreadyRedeemed => 'Você já usou este código';

  @override
  String get promoRedeemError =>
      'Não foi possível aplicar o código. Tente novamente';

  @override
  String get offlineBanner => 'Sem conexão';

  @override
  String get bottomTabHome => 'Início';

  @override
  String get bottomTabHistory => 'Histórico';

  @override
  String get bottomTabProfile => 'Perfil';

  @override
  String get categoryColorPalette => 'Paleta de cores';

  @override
  String get categorySilhouette => 'Silhueta e caimento';

  @override
  String get categoryAccessories => 'Acessórios';

  @override
  String get categoryFootwear => 'Calçados';
}
