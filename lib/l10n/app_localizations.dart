import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('fr')];

  /// No description provided for @appTitle.
  ///
  /// In fr, this message translates to:
  /// **'OANYEH'**
  String get appTitle;

  /// No description provided for @appTagline.
  ///
  /// In fr, this message translates to:
  /// **'L\'intimité avant l\'image'**
  String get appTagline;

  /// No description provided for @commonRetry.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get commonRetry;

  /// No description provided for @commonCancel.
  ///
  /// In fr, this message translates to:
  /// **'Annuler'**
  String get commonCancel;

  /// No description provided for @commonConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer'**
  String get commonConfirm;

  /// No description provided for @commonContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer'**
  String get commonContinue;

  /// No description provided for @commonBack.
  ///
  /// In fr, this message translates to:
  /// **'Retour'**
  String get commonBack;

  /// No description provided for @commonLoading.
  ///
  /// In fr, this message translates to:
  /// **'Chargement…'**
  String get commonLoading;

  /// No description provided for @commonPlaceholderRouteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Écran en construction'**
  String get commonPlaceholderRouteTitle;

  /// No description provided for @commonPlaceholderRouteBody.
  ///
  /// In fr, this message translates to:
  /// **'Cette section sera disponible dans une prochaine étape.'**
  String get commonPlaceholderRouteBody;

  /// No description provided for @errorNetwork.
  ///
  /// In fr, this message translates to:
  /// **'Connexion impossible. Vérifiez votre accès internet et réessayez.'**
  String get errorNetwork;

  /// No description provided for @errorTimeout.
  ///
  /// In fr, this message translates to:
  /// **'Le serveur met trop de temps à répondre. Veuillez réessayer.'**
  String get errorTimeout;

  /// No description provided for @errorUnauthorized.
  ///
  /// In fr, this message translates to:
  /// **'Votre session a expiré. Veuillez vous reconnecter.'**
  String get errorUnauthorized;

  /// No description provided for @errorForbidden.
  ///
  /// In fr, this message translates to:
  /// **'Vous n\'avez pas accès à cette ressource.'**
  String get errorForbidden;

  /// No description provided for @errorUnderage.
  ///
  /// In fr, this message translates to:
  /// **'OANYEH est réservé aux personnes âgées de 18 ans et plus.'**
  String get errorUnderage;

  /// No description provided for @errorConsentRequired.
  ///
  /// In fr, this message translates to:
  /// **'Votre consentement explicite est requis pour cette option.'**
  String get errorConsentRequired;

  /// No description provided for @errorTierLocked.
  ///
  /// In fr, this message translates to:
  /// **'Ce palier est encore verrouillé. Complétez d\'abord le palier précédent ensemble.'**
  String get errorTierLocked;

  /// No description provided for @errorTierNotRevealed.
  ///
  /// In fr, this message translates to:
  /// **'Les réponses seront révélées dès que vous aurez tous les deux terminé ce palier.'**
  String get errorTierNotRevealed;

  /// No description provided for @errorUserBlocked.
  ///
  /// In fr, this message translates to:
  /// **'Cette interaction n\'est plus disponible.'**
  String get errorUserBlocked;

  /// No description provided for @errorAccountSuspended.
  ///
  /// In fr, this message translates to:
  /// **'Ce compte est temporairement suspendu.'**
  String get errorAccountSuspended;

  /// No description provided for @errorNotFound.
  ///
  /// In fr, this message translates to:
  /// **'Ressource introuvable.'**
  String get errorNotFound;

  /// No description provided for @errorConflict.
  ///
  /// In fr, this message translates to:
  /// **'Cette action entre en conflit avec l\'état actuel.'**
  String get errorConflict;

  /// No description provided for @errorAlreadyAnswered.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez déjà répondu à cette question.'**
  String get errorAlreadyAnswered;

  /// No description provided for @errorAlreadyMatched.
  ///
  /// In fr, this message translates to:
  /// **'Un parcours existe déjà avec cette personne.'**
  String get errorAlreadyMatched;

  /// No description provided for @errorEmailAlreadyExists.
  ///
  /// In fr, this message translates to:
  /// **'Un compte existe déjà avec cette adresse e-mail.'**
  String get errorEmailAlreadyExists;

  /// No description provided for @errorValidation.
  ///
  /// In fr, this message translates to:
  /// **'Certains champs sont invalides. Vérifiez votre saisie.'**
  String get errorValidation;

  /// No description provided for @errorRateLimit.
  ///
  /// In fr, this message translates to:
  /// **'Trop de tentatives. Patientez quelques instants avant de réessayer.'**
  String get errorRateLimit;

  /// No description provided for @errorDailySuggestionLimit.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez atteint la limite quotidienne de suggestions. Revenez demain.'**
  String get errorDailySuggestionLimit;

  /// No description provided for @errorDailyTierLimit.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez complété vos 2 paliers du jour ensemble. Prochain palier disponible après minuit UTC.'**
  String get errorDailyTierLimit;

  /// No description provided for @errorAiCompanionUnavailable.
  ///
  /// In fr, this message translates to:
  /// **'Le compagnon IA Oanyeh est momentanément indisponible.'**
  String get errorAiCompanionUnavailable;

  /// No description provided for @errorInternal.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur inattendue est survenue. Veuillez réessayer.'**
  String get errorInternal;

  /// No description provided for @notificationOpenAction.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir'**
  String get notificationOpenAction;

  /// No description provided for @discoveryServerWakeupHint.
  ///
  /// In fr, this message translates to:
  /// **'Connexion au serveur OANYEH en cours, encore quelques secondes…'**
  String get discoveryServerWakeupHint;

  /// No description provided for @navDiscoveryLabel.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir'**
  String get navDiscoveryLabel;

  /// No description provided for @navMatchesLabel.
  ///
  /// In fr, this message translates to:
  /// **'Matchs'**
  String get navMatchesLabel;

  /// No description provided for @navMessagesLabel.
  ///
  /// In fr, this message translates to:
  /// **'Messages'**
  String get navMessagesLabel;

  /// No description provided for @navProfileLabel.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get navProfileLabel;

  /// No description provided for @authWelcomeHeadline.
  ///
  /// In fr, this message translates to:
  /// **'Des relations qui durent,\npas juste qui matchent.'**
  String get authWelcomeHeadline;

  /// No description provided for @authWelcomeOptionSeriousDating.
  ///
  /// In fr, this message translates to:
  /// **'Rencontre sérieuse'**
  String get authWelcomeOptionSeriousDating;

  /// No description provided for @authWelcomeOptionLastingFriendship.
  ///
  /// In fr, this message translates to:
  /// **'Amitié durable'**
  String get authWelcomeOptionLastingFriendship;

  /// No description provided for @authWelcomeOptionFaithQuestions.
  ///
  /// In fr, this message translates to:
  /// **'Questions de foi (option)'**
  String get authWelcomeOptionFaithQuestions;

  /// No description provided for @authWelcomeStart.
  ///
  /// In fr, this message translates to:
  /// **'Commencer'**
  String get authWelcomeStart;

  /// No description provided for @authWelcomeAlreadyHaveAccount.
  ///
  /// In fr, this message translates to:
  /// **'J\'ai déjà un compte'**
  String get authWelcomeAlreadyHaveAccount;

  /// No description provided for @authModeSummaryDating.
  ///
  /// In fr, this message translates to:
  /// **'Rencontre sérieuse'**
  String get authModeSummaryDating;

  /// No description provided for @authModeSummaryFriendship.
  ///
  /// In fr, this message translates to:
  /// **'Amitié durable'**
  String get authModeSummaryFriendship;

  /// No description provided for @authModeSummaryWithFaith.
  ///
  /// In fr, this message translates to:
  /// **'Avec questions de foi'**
  String get authModeSummaryWithFaith;

  /// No description provided for @authModeSummaryWithoutFaith.
  ///
  /// In fr, this message translates to:
  /// **'Sans questions de foi'**
  String get authModeSummaryWithoutFaith;

  /// No description provided for @authRegisterTitle.
  ///
  /// In fr, this message translates to:
  /// **'Créer votre compte'**
  String get authRegisterTitle;

  /// No description provided for @authRegisterSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Quelques repères essentiels avant de commencer votre parcours.'**
  String get authRegisterSubtitle;

  /// No description provided for @authRegisterEmailLabel.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail'**
  String get authRegisterEmailLabel;

  /// No description provided for @authRegisterEmailHint.
  ///
  /// In fr, this message translates to:
  /// **'sarah@exemple.fr'**
  String get authRegisterEmailHint;

  /// No description provided for @authRegisterPasswordLabel.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe'**
  String get authRegisterPasswordLabel;

  /// No description provided for @authRegisterPasswordHint.
  ///
  /// In fr, this message translates to:
  /// **'10 caractères minimum'**
  String get authRegisterPasswordHint;

  /// No description provided for @authRegisterBirthDateLabel.
  ///
  /// In fr, this message translates to:
  /// **'Date de naissance (18+ obligatoire)'**
  String get authRegisterBirthDateLabel;

  /// No description provided for @authRegisterBirthDateHint.
  ///
  /// In fr, this message translates to:
  /// **'JJ/MM/AAAA'**
  String get authRegisterBirthDateHint;

  /// No description provided for @authRegisterBirthDatePickerTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une date'**
  String get authRegisterBirthDatePickerTooltip;

  /// No description provided for @authRegisterPhoneLabel.
  ///
  /// In fr, this message translates to:
  /// **'Téléphone (facultatif)'**
  String get authRegisterPhoneLabel;

  /// No description provided for @authRegisterPhoneHint.
  ///
  /// In fr, this message translates to:
  /// **'+33612345678'**
  String get authRegisterPhoneHint;

  /// No description provided for @authRegisterPhoneHelper.
  ///
  /// In fr, this message translates to:
  /// **'Format international facultatif — aucune vérification par SMS requise.'**
  String get authRegisterPhoneHelper;

  /// No description provided for @authRegisterUnderageImmediate.
  ///
  /// In fr, this message translates to:
  /// **'OANYEH est strictement réservé aux personnes majeures (18 ans et plus).'**
  String get authRegisterUnderageImmediate;

  /// No description provided for @authRegisterAdultVerified.
  ///
  /// In fr, this message translates to:
  /// **'Majorité confirmée (18 ans et plus).'**
  String get authRegisterAdultVerified;

  /// No description provided for @authRegisterTermsAccept.
  ///
  /// In fr, this message translates to:
  /// **'J\'accepte les Conditions Générales d\'Utilisation (v. 2026-11).'**
  String get authRegisterTermsAccept;

  /// No description provided for @authRegisterPrivacyAccept.
  ///
  /// In fr, this message translates to:
  /// **'J\'accepte la Politique de Confidentialité (v. 2026-11) et certifie avoir 18 ans ou plus.'**
  String get authRegisterPrivacyAccept;

  /// No description provided for @authRegisterReadPolicy.
  ///
  /// In fr, this message translates to:
  /// **'Lire'**
  String get authRegisterReadPolicy;

  /// No description provided for @authRegisterTermsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Conditions Générales d\'Utilisation'**
  String get authRegisterTermsTitle;

  /// No description provided for @authRegisterTermsBody.
  ///
  /// In fr, this message translates to:
  /// **'OANYEH est un espace de rencontre bienveillant réservé aux personnes majeures (18 ans et plus). Votre parcours est progressif et vos réponses restent privées jusqu\'à complétion mutuelle de chaque palier.'**
  String get authRegisterTermsBody;

  /// No description provided for @authRegisterPrivacyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Politique de Confidentialité'**
  String get authRegisterPrivacyTitle;

  /// No description provided for @authRegisterPrivacyBody.
  ///
  /// In fr, this message translates to:
  /// **'Vos données personnelles (adresse e-mail, date de naissance pour vérification de majorité) sont traitées conformément au RGPD. Les questions de foi sont strictement optionnelles et révocables à tout moment.'**
  String get authRegisterPrivacyBody;

  /// No description provided for @authRegisterPolicyClose.
  ///
  /// In fr, this message translates to:
  /// **'Fermer'**
  String get authRegisterPolicyClose;

  /// No description provided for @authRegisterConsentMissing.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez accepter les CGU et la Politique de Confidentialité pour continuer.'**
  String get authRegisterConsentMissing;

  /// No description provided for @authRegisterSubmit.
  ///
  /// In fr, this message translates to:
  /// **'Créer mon compte'**
  String get authRegisterSubmit;

  /// No description provided for @authRegisterAlreadyHaveAccount.
  ///
  /// In fr, this message translates to:
  /// **'Déjà inscrit(e) ? Se connecter'**
  String get authRegisterAlreadyHaveAccount;

  /// No description provided for @authValidationEmailRequired.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez saisir votre adresse e-mail.'**
  String get authValidationEmailRequired;

  /// No description provided for @authValidationEmailInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez saisir une adresse e-mail valide.'**
  String get authValidationEmailInvalid;

  /// No description provided for @authValidationPasswordRequired.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez saisir un mot de passe.'**
  String get authValidationPasswordRequired;

  /// No description provided for @authValidationPasswordMinLength.
  ///
  /// In fr, this message translates to:
  /// **'Le mot de passe doit contenir au moins 10 caractères.'**
  String get authValidationPasswordMinLength;

  /// No description provided for @authValidationPasswordMaxLength.
  ///
  /// In fr, this message translates to:
  /// **'Le mot de passe ne doit pas dépasser 128 caractères.'**
  String get authValidationPasswordMaxLength;

  /// No description provided for @authValidationBirthDateRequired.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez saisir votre date de naissance (JJ/MM/AAAA).'**
  String get authValidationBirthDateRequired;

  /// No description provided for @authValidationBirthDateInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Date invalide. Utilisez le format JJ/MM/AAAA.'**
  String get authValidationBirthDateInvalid;

  /// No description provided for @authValidationPhoneInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Format international invalide (ex. +33612345678).'**
  String get authValidationPhoneInvalid;

  /// No description provided for @authValidationOtpRequired.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez saisir le code à 6 chiffres reçu par e-mail.'**
  String get authValidationOtpRequired;

  /// No description provided for @authValidationOtpLength.
  ///
  /// In fr, this message translates to:
  /// **'Le code de vérification doit contenir exactement 6 chiffres.'**
  String get authValidationOtpLength;

  /// No description provided for @authShowPassword.
  ///
  /// In fr, this message translates to:
  /// **'Afficher le mot de passe'**
  String get authShowPassword;

  /// No description provided for @authHidePassword.
  ///
  /// In fr, this message translates to:
  /// **'Masquer le mot de passe'**
  String get authHidePassword;

  /// No description provided for @authVerifyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vérifiez votre e-mail'**
  String get authVerifyTitle;

  /// No description provided for @authVerifySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez le code à 6 chiffres envoyé à votre adresse e-mail pour activer votre compte.'**
  String get authVerifySubtitle;

  /// No description provided for @authVerifySubtitleWithEmail.
  ///
  /// In fr, this message translates to:
  /// **'Un code à 6 chiffres a été envoyé à {email}.'**
  String authVerifySubtitleWithEmail(String email);

  /// No description provided for @authVerifyEmailOnlyNote.
  ///
  /// In fr, this message translates to:
  /// **'Vérification par e-mail uniquement — aucun code SMS n\'est requis.'**
  String get authVerifyEmailOnlyNote;

  /// No description provided for @authVerifyCodeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Code de vérification (6 chiffres)'**
  String get authVerifyCodeLabel;

  /// No description provided for @authVerifyCodeHint.
  ///
  /// In fr, this message translates to:
  /// **'482910'**
  String get authVerifyCodeHint;

  /// No description provided for @authVerifySubmit.
  ///
  /// In fr, this message translates to:
  /// **'Valider le code'**
  String get authVerifySubmit;

  /// No description provided for @authVerifyResend.
  ///
  /// In fr, this message translates to:
  /// **'Renvoyer le code par e-mail'**
  String get authVerifyResend;

  /// No description provided for @authVerifyResending.
  ///
  /// In fr, this message translates to:
  /// **'Envoi en cours…'**
  String get authVerifyResending;

  /// No description provided for @authVerifyResentSuccess.
  ///
  /// In fr, this message translates to:
  /// **'Si cette adresse est en attente de vérification, un nouveau code vient d\'être envoyé par e-mail.'**
  String get authVerifyResentSuccess;

  /// No description provided for @authVerifyInvalidCode.
  ///
  /// In fr, this message translates to:
  /// **'Code de vérification invalide ou expiré. Vérifiez le code reçu par e-mail.'**
  String get authVerifyInvalidCode;

  /// No description provided for @authVerifyBackToLogin.
  ///
  /// In fr, this message translates to:
  /// **'Retour à la connexion'**
  String get authVerifyBackToLogin;

  /// No description provided for @authLoginTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bon retour sur OANYEH'**
  String get authLoginTitle;

  /// No description provided for @authLoginSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Connectez-vous pour retrouver vos échanges et votre parcours.'**
  String get authLoginSubtitle;

  /// No description provided for @authLoginSubmit.
  ///
  /// In fr, this message translates to:
  /// **'Se connecter'**
  String get authLoginSubmit;

  /// No description provided for @authLoginInvalidCredentials.
  ///
  /// In fr, this message translates to:
  /// **'Adresse e-mail ou mot de passe incorrect.'**
  String get authLoginInvalidCredentials;

  /// No description provided for @authLoginNoAccount.
  ///
  /// In fr, this message translates to:
  /// **'Pas encore de compte ? Commencer'**
  String get authLoginNoAccount;

  /// No description provided for @authLoginVerifyEmailAction.
  ///
  /// In fr, this message translates to:
  /// **'Vérifier mon adresse e-mail'**
  String get authLoginVerifyEmailAction;

  /// No description provided for @chatConversationsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Discussions'**
  String get chatConversationsTitle;

  /// No description provided for @chatConversationsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Vos échanges privés, ouverts dès le match mutuel.'**
  String get chatConversationsSubtitle;

  /// No description provided for @chatConversationsEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune discussion pour le moment'**
  String get chatConversationsEmptyTitle;

  /// No description provided for @chatConversationsEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Dès qu\'un match mutuel est créé, votre conversation s\'ouvre ici automatiquement.'**
  String get chatConversationsEmptyBody;

  /// No description provided for @chatConversationsDiscoverAction.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir les suggestions'**
  String get chatConversationsDiscoverAction;

  /// No description provided for @chatConversationsLoadErrorTitle.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger vos discussions'**
  String get chatConversationsLoadErrorTitle;

  /// No description provided for @chatConversationsUnreadCount.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 message non lu} other{{count} messages non lus}}'**
  String chatConversationsUnreadCount(int count);

  /// No description provided for @chatConversationsReadOnlyBadge.
  ///
  /// In fr, this message translates to:
  /// **'Lecture seule'**
  String get chatConversationsReadOnlyBadge;

  /// No description provided for @chatConversationsNoMessageYet.
  ///
  /// In fr, this message translates to:
  /// **'Nouveau match — lancez la conversation'**
  String get chatConversationsNoMessageYet;

  /// No description provided for @chatConversationsYouPrefix.
  ///
  /// In fr, this message translates to:
  /// **'Vous : {body}'**
  String chatConversationsYouPrefix(String body);

  /// No description provided for @chatConversationsLoadMore.
  ///
  /// In fr, this message translates to:
  /// **'Charger plus de discussions'**
  String get chatConversationsLoadMore;

  /// No description provided for @chatNavBackToDiscoveryTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Retour à la découverte'**
  String get chatNavBackToDiscoveryTooltip;

  /// No description provided for @chatNavMatchesTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Mes matchs'**
  String get chatNavMatchesTooltip;

  /// No description provided for @chatNavSafetyTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Sécurité'**
  String get chatNavSafetyTooltip;

  /// No description provided for @chatThreadDefaultTitle.
  ///
  /// In fr, this message translates to:
  /// **'Discussion'**
  String get chatThreadDefaultTitle;

  /// No description provided for @chatThreadEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Votre espace de dialogue est ouvert'**
  String get chatThreadEmptyTitle;

  /// No description provided for @chatThreadEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Prenez le temps d\'échanger avec bienveillance et authenticité.'**
  String get chatThreadEmptyBody;

  /// No description provided for @chatThreadLoadOlder.
  ///
  /// In fr, this message translates to:
  /// **'Charger les messages précédents'**
  String get chatThreadLoadOlder;

  /// No description provided for @chatThreadLoadingOlder.
  ///
  /// In fr, this message translates to:
  /// **'Chargement de l\'historique…'**
  String get chatThreadLoadingOlder;

  /// No description provided for @chatThreadLoadErrorTitle.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger les messages'**
  String get chatThreadLoadErrorTitle;

  /// No description provided for @chatThreadReadOnlyBannerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Conversation en lecture seule'**
  String get chatThreadReadOnlyBannerTitle;

  /// No description provided for @chatThreadReadOnlyBannerBody.
  ///
  /// In fr, this message translates to:
  /// **'Ce match a été clôturé ou bloqué. Vous ne pouvez plus envoyer de messages.'**
  String get chatThreadReadOnlyBannerBody;

  /// No description provided for @chatThreadReadOnlyInputHint.
  ///
  /// In fr, this message translates to:
  /// **'Envoi désactivé (conversation clôturée)'**
  String get chatThreadReadOnlyInputHint;

  /// No description provided for @chatThreadInputHint.
  ///
  /// In fr, this message translates to:
  /// **'Écrire un message…'**
  String get chatThreadInputHint;

  /// No description provided for @chatThreadSendTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le message'**
  String get chatThreadSendTooltip;

  /// No description provided for @chatThreadTypingIndicator.
  ///
  /// In fr, this message translates to:
  /// **'{name} est en train d\'écrire…'**
  String chatThreadTypingIndicator(String name);

  /// No description provided for @chatThreadStatusConnected.
  ///
  /// In fr, this message translates to:
  /// **'En ligne'**
  String get chatThreadStatusConnected;

  /// No description provided for @chatThreadStatusConnecting.
  ///
  /// In fr, this message translates to:
  /// **'Connexion…'**
  String get chatThreadStatusConnecting;

  /// No description provided for @chatThreadStatusReconnecting.
  ///
  /// In fr, this message translates to:
  /// **'Mode hors ligne — envoi REST actif'**
  String get chatThreadStatusReconnecting;

  /// No description provided for @chatThreadMessageSending.
  ///
  /// In fr, this message translates to:
  /// **'Envoi…'**
  String get chatThreadMessageSending;

  /// No description provided for @chatThreadMessageSent.
  ///
  /// In fr, this message translates to:
  /// **'Envoyé'**
  String get chatThreadMessageSent;

  /// No description provided for @chatThreadMessageRead.
  ///
  /// In fr, this message translates to:
  /// **'Lu'**
  String get chatThreadMessageRead;

  /// No description provided for @chatThreadMessageFailed.
  ///
  /// In fr, this message translates to:
  /// **'Échec d\'envoi'**
  String get chatThreadMessageFailed;

  /// No description provided for @chatThreadRetrySend.
  ///
  /// In fr, this message translates to:
  /// **'Réessayer'**
  String get chatThreadRetrySend;

  /// No description provided for @chatThreadMessageTooLong.
  ///
  /// In fr, this message translates to:
  /// **'Le message ne doit pas dépasser {max} caractères.'**
  String chatThreadMessageTooLong(int max);

  /// No description provided for @chatThreadReportAction.
  ///
  /// In fr, this message translates to:
  /// **'Signaler'**
  String get chatThreadReportAction;

  /// No description provided for @chatThreadTimeNow.
  ///
  /// In fr, this message translates to:
  /// **'À l\'instant'**
  String get chatThreadTimeNow;

  /// No description provided for @chatThreadTimeMinutes.
  ///
  /// In fr, this message translates to:
  /// **'Il y a {minutes} min'**
  String chatThreadTimeMinutes(int minutes);

  /// No description provided for @chatThreadTodayLabel.
  ///
  /// In fr, this message translates to:
  /// **'Aujourd\'hui'**
  String get chatThreadTodayLabel;

  /// No description provided for @chatThreadYesterdayLabel.
  ///
  /// In fr, this message translates to:
  /// **'Hier'**
  String get chatThreadYesterdayLabel;

  /// No description provided for @chatThreadInputHintWithAi.
  ///
  /// In fr, this message translates to:
  /// **'Écrire un message ou @Oanyeh…'**
  String get chatThreadInputHintWithAi;

  /// No description provided for @chatAiCompanionLabel.
  ///
  /// In fr, this message translates to:
  /// **'Oanyeh · Compagnon IA'**
  String get chatAiCompanionLabel;

  /// No description provided for @chatAiPauseTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Mettre Oanyeh en pause'**
  String get chatAiPauseTooltip;

  /// No description provided for @chatAiResumeTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Réactiver Oanyeh'**
  String get chatAiResumeTooltip;

  /// No description provided for @chatAiThinkingIndicator.
  ///
  /// In fr, this message translates to:
  /// **'Oanyeh réfléchit…'**
  String get chatAiThinkingIndicator;

  /// No description provided for @chatAiQuickIcebreaker.
  ///
  /// In fr, this message translates to:
  /// **'Brise-glace'**
  String get chatAiQuickIcebreaker;

  /// No description provided for @chatAiQuickFunQuestion.
  ///
  /// In fr, this message translates to:
  /// **'Question drôle'**
  String get chatAiQuickFunQuestion;

  /// No description provided for @chatAiQuickJourneyReflect.
  ///
  /// In fr, this message translates to:
  /// **'Reflet parcours'**
  String get chatAiQuickJourneyReflect;

  /// No description provided for @chatAiPausedNotice.
  ///
  /// In fr, this message translates to:
  /// **'Interventions automatiques d\'Oanyeh en pause (vous pouvez toujours l\'appeler avec @Oanyeh ou les boutons ci-dessous).'**
  String get chatAiPausedNotice;

  /// No description provided for @chatReplyAction.
  ///
  /// In fr, this message translates to:
  /// **'Répondre à ce message'**
  String get chatReplyAction;

  /// No description provided for @chatReplyingToAuthor.
  ///
  /// In fr, this message translates to:
  /// **'Réponse à {author}'**
  String chatReplyingToAuthor(String author);

  /// No description provided for @chatReplyAuthorYou.
  ///
  /// In fr, this message translates to:
  /// **'Vous'**
  String get chatReplyAuthorYou;

  /// No description provided for @chatCancelReplyTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Annuler la réponse'**
  String get chatCancelReplyTooltip;

  /// No description provided for @chatReplyJumpTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Voir le message d\'origine'**
  String get chatReplyJumpTooltip;

  /// No description provided for @discoveryTitle.
  ///
  /// In fr, this message translates to:
  /// **'Découverte'**
  String get discoveryTitle;

  /// No description provided for @discoverySubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Des rencontres choisies, sans précipitation.'**
  String get discoverySubtitle;

  /// No description provided for @discoveryMatchesNavLabel.
  ///
  /// In fr, this message translates to:
  /// **'Mes matchs'**
  String get discoveryMatchesNavLabel;

  /// No description provided for @discoveryMatchesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vos matchs actifs'**
  String get discoveryMatchesTitle;

  /// No description provided for @discoveryMatchesSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Chaque lien ouvre un parcours à deux et une discussion bienveillante.'**
  String get discoveryMatchesSubtitle;

  /// No description provided for @discoveryNavProfileTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Mon profil'**
  String get discoveryNavProfileTooltip;

  /// No description provided for @discoveryNavSafetyTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Sécurité et signalement'**
  String get discoveryNavSafetyTooltip;

  /// No description provided for @discoveryQuotaLabel.
  ///
  /// In fr, this message translates to:
  /// **'Quota du jour'**
  String get discoveryQuotaLabel;

  /// No description provided for @discoveryQuotaValue.
  ///
  /// In fr, this message translates to:
  /// **'{remaining} / {limit}'**
  String discoveryQuotaValue(int remaining, int limit);

  /// No description provided for @discoveryQuotaRemainingHelper.
  ///
  /// In fr, this message translates to:
  /// **'{remaining, plural, =0{Aucune suggestion restante aujourd\'hui} =1{1 suggestion restante aujourd\'hui} other{{remaining} suggestions restantes aujourd\'hui}}'**
  String discoveryQuotaRemainingHelper(int remaining);

  /// No description provided for @discoveryLocationFilterTitle.
  ///
  /// In fr, this message translates to:
  /// **'Localisation'**
  String get discoveryLocationFilterTitle;

  /// No description provided for @discoveryLocationCountryMode.
  ///
  /// In fr, this message translates to:
  /// **'Par pays (défaut)'**
  String get discoveryLocationCountryMode;

  /// No description provided for @discoveryLocationRadiusMode.
  ///
  /// In fr, this message translates to:
  /// **'Par rayon'**
  String get discoveryLocationRadiusMode;

  /// No description provided for @discoveryLocationRadiusLabel.
  ///
  /// In fr, this message translates to:
  /// **'Rayon : {km} km'**
  String discoveryLocationRadiusLabel(int km);

  /// No description provided for @discoveryLocationCountryHint.
  ///
  /// In fr, this message translates to:
  /// **'Filtrage par pays activé par défaut.'**
  String get discoveryLocationCountryHint;

  /// No description provided for @discoveryLocationRadiusHint.
  ///
  /// In fr, this message translates to:
  /// **'Rayon optionnel (nécessite des coordonnées GPS configurées dans votre profil).'**
  String get discoveryLocationRadiusHint;

  /// No description provided for @discoveryConfigureLocationAction.
  ///
  /// In fr, this message translates to:
  /// **'Configurer ma localisation'**
  String get discoveryConfigureLocationAction;

  /// No description provided for @discoveryDistanceApprox.
  ///
  /// In fr, this message translates to:
  /// **'À environ {km} km'**
  String discoveryDistanceApprox(int km);

  /// No description provided for @discoverySuggestionRank.
  ///
  /// In fr, this message translates to:
  /// **'Suggestion n°{rank}'**
  String discoverySuggestionRank(int rank);

  /// No description provided for @discoveryAgeLabel.
  ///
  /// In fr, this message translates to:
  /// **'{age} ans'**
  String discoveryAgeLabel(int age);

  /// No description provided for @discoveryModeDating.
  ///
  /// In fr, this message translates to:
  /// **'Rencontre sérieuse'**
  String get discoveryModeDating;

  /// No description provided for @discoveryModeFriendship.
  ///
  /// In fr, this message translates to:
  /// **'Amitié durable'**
  String get discoveryModeFriendship;

  /// No description provided for @discoveryModeBoth.
  ///
  /// In fr, this message translates to:
  /// **'Rencontre ou amitié'**
  String get discoveryModeBoth;

  /// No description provided for @discoveryFaithWith.
  ///
  /// In fr, this message translates to:
  /// **'Avec questions de foi'**
  String get discoveryFaithWith;

  /// No description provided for @discoveryFaithWithout.
  ///
  /// In fr, this message translates to:
  /// **'Sans questions de foi'**
  String get discoveryFaithWithout;

  /// No description provided for @discoveryIntentionsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Intentions'**
  String get discoveryIntentionsTitle;

  /// No description provided for @discoveryValuesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Valeurs'**
  String get discoveryValuesTitle;

  /// No description provided for @discoveryWhySuggestedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Points de résonance'**
  String get discoveryWhySuggestedTitle;

  /// No description provided for @discoveryActionPass.
  ///
  /// In fr, this message translates to:
  /// **'Passer'**
  String get discoveryActionPass;

  /// No description provided for @discoveryActionInterested.
  ///
  /// In fr, this message translates to:
  /// **'Entrer en parcours'**
  String get discoveryActionInterested;

  /// No description provided for @discoveryLoadMore.
  ///
  /// In fr, this message translates to:
  /// **'Charger plus'**
  String get discoveryLoadMore;

  /// No description provided for @discoveryChooseModeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisir le cadre du parcours'**
  String get discoveryChooseModeTitle;

  /// No description provided for @discoveryChooseModeSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'{name} est ouvert(e) aux deux démarches. Quel lien souhaitez-vous proposer ?'**
  String discoveryChooseModeSubtitle(String name);

  /// No description provided for @discoveryChooseModeDatingDesc.
  ///
  /// In fr, this message translates to:
  /// **'Explorer une relation sérieuse, palier par palier.'**
  String get discoveryChooseModeDatingDesc;

  /// No description provided for @discoveryChooseModeFriendshipDesc.
  ///
  /// In fr, this message translates to:
  /// **'Construire une amitié sincère et durable.'**
  String get discoveryChooseModeFriendshipDesc;

  /// No description provided for @discoveryMutualMatchBadge.
  ///
  /// In fr, this message translates to:
  /// **'MATCH MUTUEL'**
  String get discoveryMutualMatchBadge;

  /// No description provided for @discoveryMutualMatchTitle.
  ///
  /// In fr, this message translates to:
  /// **'C\'est réciproque !'**
  String get discoveryMutualMatchTitle;

  /// No description provided for @discoveryMutualMatchBody.
  ///
  /// In fr, this message translates to:
  /// **'Vous et {name} avez choisi d\'avancer ensemble. Votre parcours en 5 paliers et votre discussion privée sont désormais ouverts.'**
  String discoveryMutualMatchBody(String name);

  /// No description provided for @discoveryMutualMatchModeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Parcours : {mode}'**
  String discoveryMutualMatchModeLabel(String mode);

  /// No description provided for @discoveryMutualMatchStartJourney.
  ///
  /// In fr, this message translates to:
  /// **'Commencer le parcours'**
  String get discoveryMutualMatchStartJourney;

  /// No description provided for @discoveryMutualMatchOpenChat.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir la discussion'**
  String get discoveryMutualMatchOpenChat;

  /// No description provided for @discoveryMutualMatchContinue.
  ///
  /// In fr, this message translates to:
  /// **'Continuer les suggestions'**
  String get discoveryMutualMatchContinue;

  /// No description provided for @discoverySlownessTitle.
  ///
  /// In fr, this message translates to:
  /// **'Lenteur voulue'**
  String get discoverySlownessTitle;

  /// No description provided for @discoverySlownessBody.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez parcouru votre quota du jour ({limit} suggestions quotidiennes). OANYEH cultive un rythme apaisé pour privilégier l\'écoute et la profondeur.'**
  String discoverySlownessBody(int limit);

  /// No description provided for @discoverySlownessComeBack.
  ///
  /// In fr, this message translates to:
  /// **'Revenez demain pour de nouvelles suggestions, ou poursuivez vos échanges en cours.'**
  String get discoverySlownessComeBack;

  /// No description provided for @discoverySlownessViewMatches.
  ///
  /// In fr, this message translates to:
  /// **'Voir mes matchs actifs'**
  String get discoverySlownessViewMatches;

  /// No description provided for @discoveryEmptySuggestionsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune suggestion disponible'**
  String get discoveryEmptySuggestionsTitle;

  /// No description provided for @discoveryEmptySuggestionsBody.
  ///
  /// In fr, this message translates to:
  /// **'Aucun profil compatible n\'apparaît avec vos critères actuels pour le moment.'**
  String get discoveryEmptySuggestionsBody;

  /// No description provided for @discoveryResetCountryFilter.
  ///
  /// In fr, this message translates to:
  /// **'Revenir au filtre par pays'**
  String get discoveryResetCountryFilter;

  /// No description provided for @discoveryRefreshAction.
  ///
  /// In fr, this message translates to:
  /// **'Actualiser'**
  String get discoveryRefreshAction;

  /// No description provided for @discoveryMatchesEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucun match actif pour le moment'**
  String get discoveryMatchesEmptyTitle;

  /// No description provided for @discoveryMatchesEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Dès qu\'un intérêt est réciproque, vous retrouvez ici votre duo pour démarrer le parcours et la discussion.'**
  String get discoveryMatchesEmptyBody;

  /// No description provided for @discoveryMatchesDiscoverAction.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir les suggestions'**
  String get discoveryMatchesDiscoverAction;

  /// No description provided for @discoveryMatchMatchedOn.
  ///
  /// In fr, this message translates to:
  /// **'Match le {date}'**
  String discoveryMatchMatchedOn(String date);

  /// No description provided for @discoveryMatchOpenJourney.
  ///
  /// In fr, this message translates to:
  /// **'Parcours'**
  String get discoveryMatchOpenJourney;

  /// No description provided for @discoveryMatchOpenChat.
  ///
  /// In fr, this message translates to:
  /// **'Discussion'**
  String get discoveryMatchOpenChat;

  /// No description provided for @discoveryUnmatchAction.
  ///
  /// In fr, this message translates to:
  /// **'Mettre fin au match'**
  String get discoveryUnmatchAction;

  /// No description provided for @discoveryUnmatchDialogTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mettre fin au match avec {name} ?'**
  String discoveryUnmatchDialogTitle(String name);

  /// No description provided for @discoveryUnmatchDialogBody.
  ///
  /// In fr, this message translates to:
  /// **'Cette action est définitive : elle clôturera également le parcours du duo et la discussion associée.'**
  String get discoveryUnmatchDialogBody;

  /// No description provided for @discoveryUnmatchDialogConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Confirmer la fin du match'**
  String get discoveryUnmatchDialogConfirm;

  /// No description provided for @discoveryUnmatchSuccessBanner.
  ///
  /// In fr, this message translates to:
  /// **'Le match a bien été clôturé.'**
  String get discoveryUnmatchSuccessBanner;

  /// No description provided for @discoveryDecisionPassBanner.
  ///
  /// In fr, this message translates to:
  /// **'Suggestion passée.'**
  String get discoveryDecisionPassBanner;

  /// No description provided for @discoveryDecisionInterestedBanner.
  ///
  /// In fr, this message translates to:
  /// **'Votre intérêt a bien été envoyé à {name}.'**
  String discoveryDecisionInterestedBanner(String name);

  /// No description provided for @discoveryErrorLoadTitle.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger les suggestions'**
  String get discoveryErrorLoadTitle;

  /// No description provided for @discoveryMatchesLoadErrorTitle.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger vos matchs'**
  String get discoveryMatchesLoadErrorTitle;

  /// No description provided for @discoveryIncomingInterestBadge.
  ///
  /// In fr, this message translates to:
  /// **'Vous a envoyé un intérêt'**
  String get discoveryIncomingInterestBadge;

  /// No description provided for @discoveryIncomingInterestBannerTitle.
  ///
  /// In fr, this message translates to:
  /// **'{count, plural, =1{1 personne s\'intéresse à vous} other{{count} personnes s\'intéressent à vous}}'**
  String discoveryIncomingInterestBannerTitle(int count);

  /// No description provided for @discoveryIncomingInterestBannerSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrez vos matchs pour accepter et démarrer le parcours.'**
  String get discoveryIncomingInterestBannerSubtitle;

  /// No description provided for @discoveryIncomingInterestBannerAction.
  ///
  /// In fr, this message translates to:
  /// **'Voir'**
  String get discoveryIncomingInterestBannerAction;

  /// No description provided for @discoveryIncomingInterestsSectionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Intérêts reçus'**
  String get discoveryIncomingInterestsSectionTitle;

  /// No description provided for @discoveryIncomingInterestsSectionSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Ces personnes souhaitent démarrer un parcours OANYEH avec vous.'**
  String get discoveryIncomingInterestsSectionSubtitle;

  /// No description provided for @discoveryIncomingInterestAcceptAction.
  ///
  /// In fr, this message translates to:
  /// **'Accepter le parcours'**
  String get discoveryIncomingInterestAcceptAction;

  /// No description provided for @discoveryIncomingInterestModeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Propose : {mode}'**
  String discoveryIncomingInterestModeLabel(String mode);

  /// No description provided for @discoveryReasonSharedValues.
  ///
  /// In fr, this message translates to:
  /// **'Valeurs communes'**
  String get discoveryReasonSharedValues;

  /// No description provided for @discoveryReasonSharedIntentions.
  ///
  /// In fr, this message translates to:
  /// **'Intentions communes'**
  String get discoveryReasonSharedIntentions;

  /// No description provided for @discoveryReasonSameCity.
  ///
  /// In fr, this message translates to:
  /// **'Même ville'**
  String get discoveryReasonSameCity;

  /// No description provided for @discoveryReasonNearby.
  ///
  /// In fr, this message translates to:
  /// **'À proximité'**
  String get discoveryReasonNearby;

  /// No description provided for @discoveryReasonSameCountry.
  ///
  /// In fr, this message translates to:
  /// **'Même pays'**
  String get discoveryReasonSameCountry;

  /// No description provided for @discoverySearchTriggerHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher quelqu\'un par pseudo…'**
  String get discoverySearchTriggerHint;

  /// No description provided for @discoverySearchSheetTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher par pseudo'**
  String get discoverySearchSheetTitle;

  /// No description provided for @discoverySearchSheetSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Trouvez une personne précise sur OANYEH pour démarrer un parcours.'**
  String get discoverySearchSheetSubtitle;

  /// No description provided for @discoverySearchMinCharsHint.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez au moins 2 caractères pour lancer la recherche.'**
  String get discoverySearchMinCharsHint;

  /// No description provided for @discoverySearchEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucun profil trouvé'**
  String get discoverySearchEmptyTitle;

  /// No description provided for @discoverySearchEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Vérifiez l\'orthographe du pseudo ou essayez un autre prénom.'**
  String get discoverySearchEmptyBody;

  /// No description provided for @discoverySearchActionSendInterest.
  ///
  /// In fr, this message translates to:
  /// **'Entrer en parcours'**
  String get discoverySearchActionSendInterest;

  /// No description provided for @discoverySearchActionAcceptMatch.
  ///
  /// In fr, this message translates to:
  /// **'Accepter le match'**
  String get discoverySearchActionAcceptMatch;

  /// No description provided for @discoverySearchActionOpenMatch.
  ///
  /// In fr, this message translates to:
  /// **'Déjà en match'**
  String get discoverySearchActionOpenMatch;

  /// No description provided for @discoverySearchAlreadyDecided.
  ///
  /// In fr, this message translates to:
  /// **'Décision déjà envoyée'**
  String get discoverySearchAlreadyDecided;

  /// No description provided for @journeyTierCounter.
  ///
  /// In fr, this message translates to:
  /// **'Palier {current} sur {total}'**
  String journeyTierCounter(int current, int total);

  /// No description provided for @journeyDuoNames.
  ///
  /// In fr, this message translates to:
  /// **'{me} & {partner}'**
  String journeyDuoNames(String me, String partner);

  /// No description provided for @journeyMySelfFallbackName.
  ///
  /// In fr, this message translates to:
  /// **'Vous'**
  String get journeyMySelfFallbackName;

  /// No description provided for @journeyModeDatingLabel.
  ///
  /// In fr, this message translates to:
  /// **'Rencontre sérieuse'**
  String get journeyModeDatingLabel;

  /// No description provided for @journeyModeFriendshipLabel.
  ///
  /// In fr, this message translates to:
  /// **'Amitié durable'**
  String get journeyModeFriendshipLabel;

  /// No description provided for @journeyFaithWithLabel.
  ///
  /// In fr, this message translates to:
  /// **'Avec foi'**
  String get journeyFaithWithLabel;

  /// No description provided for @journeyFaithWithoutLabel.
  ///
  /// In fr, this message translates to:
  /// **'Sans foi'**
  String get journeyFaithWithoutLabel;

  /// No description provided for @journeyTierNodeTooltipUnlocked.
  ///
  /// In fr, this message translates to:
  /// **'Palier {tierNumber}'**
  String journeyTierNodeTooltipUnlocked(int tierNumber);

  /// No description provided for @journeyTierNodeTooltipCompleted.
  ///
  /// In fr, this message translates to:
  /// **'Palier {tierNumber} complété'**
  String journeyTierNodeTooltipCompleted(int tierNumber);

  /// No description provided for @journeyTierNodeTooltipLocked.
  ///
  /// In fr, this message translates to:
  /// **'Palier {tierNumber} verrouillé'**
  String journeyTierNodeTooltipLocked(int tierNumber);

  /// No description provided for @journeyTierLockedBanner.
  ///
  /// In fr, this message translates to:
  /// **'Le palier {tierNumber} est encore verrouillé. Complétez d\'abord le palier précédent ensemble.'**
  String journeyTierLockedBanner(int tierNumber);

  /// No description provided for @journeyCategoryDailyLife.
  ///
  /// In fr, this message translates to:
  /// **'VIE QUOTIDIENNE'**
  String get journeyCategoryDailyLife;

  /// No description provided for @journeyCategoryValues.
  ///
  /// In fr, this message translates to:
  /// **'VALEURS'**
  String get journeyCategoryValues;

  /// No description provided for @journeyCategoryCommunication.
  ///
  /// In fr, this message translates to:
  /// **'COMMUNICATION'**
  String get journeyCategoryCommunication;

  /// No description provided for @journeyCategoryRelationshipVision.
  ///
  /// In fr, this message translates to:
  /// **'VISION DU LIEN'**
  String get journeyCategoryRelationshipVision;

  /// No description provided for @journeyCategoryFaithAndMeaning.
  ///
  /// In fr, this message translates to:
  /// **'FOI & SENS'**
  String get journeyCategoryFaithAndMeaning;

  /// No description provided for @journeyCategoryFuturePlans.
  ///
  /// In fr, this message translates to:
  /// **'PROJETS D\'AVENIR'**
  String get journeyCategoryFuturePlans;

  /// No description provided for @journeyCategoryGeneral.
  ///
  /// In fr, this message translates to:
  /// **'PARCOURS'**
  String get journeyCategoryGeneral;

  /// No description provided for @journeyQuestionCounter.
  ///
  /// In fr, this message translates to:
  /// **'Question {current} sur {total}'**
  String journeyQuestionCounter(int current, int total);

  /// No description provided for @journeyPreviousQuestionTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Question précédente'**
  String get journeyPreviousQuestionTooltip;

  /// No description provided for @journeyNextQuestionTooltip.
  ///
  /// In fr, this message translates to:
  /// **'Question suivante'**
  String get journeyNextQuestionTooltip;

  /// No description provided for @journeyQuestionAnsweredBadge.
  ///
  /// In fr, this message translates to:
  /// **'Répondu'**
  String get journeyQuestionAnsweredBadge;

  /// No description provided for @journeyNoteLabelOptional.
  ///
  /// In fr, this message translates to:
  /// **'Note personnelle (facultatif)'**
  String get journeyNoteLabelOptional;

  /// No description provided for @journeyNoteHintOptional.
  ///
  /// In fr, this message translates to:
  /// **'Ajoutez une nuance ou un exemple personnel…'**
  String get journeyNoteHintOptional;

  /// No description provided for @journeyOpenTextLabel.
  ///
  /// In fr, this message translates to:
  /// **'Votre réponse'**
  String get journeyOpenTextLabel;

  /// No description provided for @journeyOpenTextHint.
  ///
  /// In fr, this message translates to:
  /// **'Prenez un moment pour répondre avec sincérité…'**
  String get journeyOpenTextHint;

  /// No description provided for @journeyCharactersCount.
  ///
  /// In fr, this message translates to:
  /// **'{count} / {max}'**
  String journeyCharactersCount(int count, int max);

  /// No description provided for @journeySubmitAnswerAction.
  ///
  /// In fr, this message translates to:
  /// **'Valider ma réponse'**
  String get journeySubmitAnswerAction;

  /// No description provided for @journeyAnswerSavedBanner.
  ///
  /// In fr, this message translates to:
  /// **'Votre réponse a bien été enregistrée.'**
  String get journeyAnswerSavedBanner;

  /// No description provided for @journeyNextUnansweredAction.
  ///
  /// In fr, this message translates to:
  /// **'Question suivante'**
  String get journeyNextUnansweredAction;

  /// No description provided for @journeyMySavedAnswerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Votre réponse enregistrée'**
  String get journeyMySavedAnswerTitle;

  /// No description provided for @journeyWaitingPartnerTitle.
  ///
  /// In fr, this message translates to:
  /// **'En attente de la réponse de {name}…'**
  String journeyWaitingPartnerTitle(String name);

  /// No description provided for @journeyWaitingPartnerProgress.
  ///
  /// In fr, this message translates to:
  /// **'{answered} / {total} questions complétées par {name}'**
  String journeyWaitingPartnerProgress(int answered, int total, String name);

  /// No description provided for @journeyWaitingAfterMyAllTitle.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez terminé ce palier. En attente de {name}…'**
  String journeyWaitingAfterMyAllTitle(String name);

  /// No description provided for @journeyPartnerFinishedPrompt.
  ///
  /// In fr, this message translates to:
  /// **'{name} a terminé ce palier. À votre tour pour révéler vos réponses !'**
  String journeyPartnerFinishedPrompt(String name);

  /// No description provided for @journeyTierCompletedBanner.
  ///
  /// In fr, this message translates to:
  /// **'Palier complété ! Vos réponses sont prêtes à être découvertes.'**
  String get journeyTierCompletedBanner;

  /// No description provided for @journeyViewRevelationAction.
  ///
  /// In fr, this message translates to:
  /// **'Découvrir la révélation'**
  String get journeyViewRevelationAction;

  /// No description provided for @journeyLoadErrorTitle.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger ce parcours'**
  String get journeyLoadErrorTitle;

  /// No description provided for @journeyEmptyQuestionsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucune question disponible pour ce palier'**
  String get journeyEmptyQuestionsTitle;

  /// No description provided for @journeyClosedUnmatchedBanner.
  ///
  /// In fr, this message translates to:
  /// **'Ce parcours a été clôturé suite à la fin du match.'**
  String get journeyClosedUnmatchedBanner;

  /// No description provided for @journeyClosedBlockedBanner.
  ///
  /// In fr, this message translates to:
  /// **'Ce parcours n\'est plus accessible.'**
  String get journeyClosedBlockedBanner;

  /// No description provided for @journeyCompletedAllTiersBanner.
  ///
  /// In fr, this message translates to:
  /// **'Félicitations ! Vous avez complété tous les paliers de ce parcours.'**
  String get journeyCompletedAllTiersBanner;

  /// No description provided for @journeyCategoryHumorAndFun.
  ///
  /// In fr, this message translates to:
  /// **'Humour & Fun'**
  String get journeyCategoryHumorAndFun;

  /// No description provided for @journeyCategoryScenariosAndDilemmas.
  ///
  /// In fr, this message translates to:
  /// **'Scénarios & Dilemmes'**
  String get journeyCategoryScenariosAndDilemmas;

  /// No description provided for @journeyQuestionAiBadge.
  ///
  /// In fr, this message translates to:
  /// **'Personnalisée par IA'**
  String get journeyQuestionAiBadge;

  /// No description provided for @journeyChapterChipLabel.
  ///
  /// In fr, this message translates to:
  /// **'Ch. {chapter}'**
  String journeyChapterChipLabel(int chapter);

  /// No description provided for @journeyChapterHeaderTitle.
  ///
  /// In fr, this message translates to:
  /// **'Chapitre {chapter} · {title}'**
  String journeyChapterHeaderTitle(int chapter, String title);

  /// No description provided for @journeyDailyLimitTitle.
  ///
  /// In fr, this message translates to:
  /// **'Pause quotidienne atteinte'**
  String get journeyDailyLimitTitle;

  /// No description provided for @journeyDailyLimitProgress.
  ///
  /// In fr, this message translates to:
  /// **'{completed} / {limit} paliers complétés aujourd\'hui'**
  String journeyDailyLimitProgress(int completed, int limit);

  /// No description provided for @journeyDailyLimitBodyFallback.
  ///
  /// In fr, this message translates to:
  /// **'Vous avez atteint le rythme maximum de 2 paliers par jour. Prenez le temps d\'échanger dans le chat avant minuit UTC.'**
  String get journeyDailyLimitBodyFallback;

  /// No description provided for @journeyDailyLimitBodyWithTime.
  ///
  /// In fr, this message translates to:
  /// **'Prochain palier disponible à {time}. D\'ici là, discutez ensemble avec Oanyeh dans le chat.'**
  String journeyDailyLimitBodyWithTime(String time);

  /// No description provided for @journeyDailyLimitChatAction.
  ///
  /// In fr, this message translates to:
  /// **'Continuer dans la discussion'**
  String get journeyDailyLimitChatAction;

  /// No description provided for @profileSetupTitle.
  ///
  /// In fr, this message translates to:
  /// **'Créer votre profil'**
  String get profileSetupTitle;

  /// No description provided for @profileSetupSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Prenez un moment pour vous présenter avec authenticité.'**
  String get profileSetupSubtitle;

  /// No description provided for @profileEditTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mon profil'**
  String get profileEditTitle;

  /// No description provided for @profileEditSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Vos préférences guident des rencontres réfléchies, à votre rythme.'**
  String get profileEditSubtitle;

  /// No description provided for @profileConsentsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Consentements RGPD'**
  String get profileConsentsTitle;

  /// No description provided for @profileConsentsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Vous gardez le contrôle total sur vos données personnelles et votre option foi.'**
  String get profileConsentsSubtitle;

  /// No description provided for @profileManageConsentsButton.
  ///
  /// In fr, this message translates to:
  /// **'Gérer mes consentements RGPD'**
  String get profileManageConsentsButton;

  /// No description provided for @profileSaveSetupButton.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer et découvrir'**
  String get profileSaveSetupButton;

  /// No description provided for @profileSaveEditButton.
  ///
  /// In fr, this message translates to:
  /// **'Enregistrer les modifications'**
  String get profileSaveEditButton;

  /// No description provided for @profileSavedSuccessBanner.
  ///
  /// In fr, this message translates to:
  /// **'Votre profil a bien été enregistré.'**
  String get profileSavedSuccessBanner;

  /// No description provided for @profileLoadErrorTitle.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger votre profil'**
  String get profileLoadErrorTitle;

  /// No description provided for @profileGoToDiscoveryAction.
  ///
  /// In fr, this message translates to:
  /// **'Aller aux suggestions'**
  String get profileGoToDiscoveryAction;

  /// No description provided for @profileSectionIdentity.
  ///
  /// In fr, this message translates to:
  /// **'Identité'**
  String get profileSectionIdentity;

  /// No description provided for @profileDisplayNameLabel.
  ///
  /// In fr, this message translates to:
  /// **'Prénom ou pseudo'**
  String get profileDisplayNameLabel;

  /// No description provided for @profileDisplayNameHint.
  ///
  /// In fr, this message translates to:
  /// **'Sarah'**
  String get profileDisplayNameHint;

  /// No description provided for @profileBioLabel.
  ///
  /// In fr, this message translates to:
  /// **'À propos de vous (facultatif)'**
  String get profileBioLabel;

  /// No description provided for @profileBioHint.
  ///
  /// In fr, this message translates to:
  /// **'Ce qui compte pour vous au quotidien, vos passions, votre rythme…'**
  String get profileBioHint;

  /// No description provided for @profileGenderLabel.
  ///
  /// In fr, this message translates to:
  /// **'Je m\'identifie comme'**
  String get profileGenderLabel;

  /// No description provided for @profileSeekingGendersLabel.
  ///
  /// In fr, this message translates to:
  /// **'Je souhaite rencontrer (facultatif)'**
  String get profileSeekingGendersLabel;

  /// No description provided for @profileSeekingGendersHelper.
  ///
  /// In fr, this message translates to:
  /// **'Aucune sélection signifie que tous les profils compatibles s\'affichent.'**
  String get profileSeekingGendersHelper;

  /// No description provided for @profileGenderWoman.
  ///
  /// In fr, this message translates to:
  /// **'Femme'**
  String get profileGenderWoman;

  /// No description provided for @profileGenderMan.
  ///
  /// In fr, this message translates to:
  /// **'Homme'**
  String get profileGenderMan;

  /// No description provided for @profileGenderNonBinary.
  ///
  /// In fr, this message translates to:
  /// **'Non-binaire'**
  String get profileGenderNonBinary;

  /// No description provided for @profileGenderPreferNotToSay.
  ///
  /// In fr, this message translates to:
  /// **'Je préfère ne pas répondre'**
  String get profileGenderPreferNotToSay;

  /// No description provided for @profileSectionLocation.
  ///
  /// In fr, this message translates to:
  /// **'Localisation'**
  String get profileSectionLocation;

  /// No description provided for @profileLocationDefaultNote.
  ///
  /// In fr, this message translates to:
  /// **'Par défaut, les suggestions sont filtrées par pays. Vos coordonnées GPS ne sont jamais partagées aux autres membres.'**
  String get profileLocationDefaultNote;

  /// No description provided for @profileCountryCodeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Pays'**
  String get profileCountryCodeLabel;

  /// No description provided for @profileCountryCodeHint.
  ///
  /// In fr, this message translates to:
  /// **'Choisir un pays'**
  String get profileCountryCodeHint;

  /// No description provided for @profileCountryPickerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisir votre pays'**
  String get profileCountryPickerTitle;

  /// No description provided for @profileCountrySearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Rechercher un pays (ex. France, Côte d\'Ivoire…)'**
  String get profileCountrySearchHint;

  /// No description provided for @profileCountryEmptyResult.
  ///
  /// In fr, this message translates to:
  /// **'Aucun pays trouvé pour cette recherche.'**
  String get profileCountryEmptyResult;

  /// No description provided for @profileCityLabel.
  ///
  /// In fr, this message translates to:
  /// **'Ville (facultatif)'**
  String get profileCityLabel;

  /// No description provided for @profileCityHint.
  ///
  /// In fr, this message translates to:
  /// **'Choisir ou rechercher une ville'**
  String get profileCityHint;

  /// No description provided for @profileCityPickerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisir votre ville'**
  String get profileCityPickerTitle;

  /// No description provided for @profileCitySearchHint.
  ///
  /// In fr, this message translates to:
  /// **'Tapez au moins 2 lettres (ex. Lyon, Abidjan…)'**
  String get profileCitySearchHint;

  /// No description provided for @profileCitySearchHelper.
  ///
  /// In fr, this message translates to:
  /// **'Recherche en direct selon le pays sélectionné.'**
  String get profileCitySearchHelper;

  /// No description provided for @profileCityEmptyResult.
  ///
  /// In fr, this message translates to:
  /// **'Aucune ville trouvée dans l\'annuaire.'**
  String get profileCityEmptyResult;

  /// No description provided for @profileCityUseCustom.
  ///
  /// In fr, this message translates to:
  /// **'Utiliser « {city} »'**
  String profileCityUseCustom(String city);

  /// No description provided for @profileCityClearAction.
  ///
  /// In fr, this message translates to:
  /// **'Effacer la ville'**
  String get profileCityClearAction;

  /// No description provided for @profileRadiusToggleTitle.
  ///
  /// In fr, this message translates to:
  /// **'Filtrer par rayon géographique (optionnel)'**
  String get profileRadiusToggleTitle;

  /// No description provided for @profileRadiusToggleSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Remplace le filtrage par pays par une distance maximale en km.'**
  String get profileRadiusToggleSubtitle;

  /// No description provided for @profileSearchRadiusLabel.
  ///
  /// In fr, this message translates to:
  /// **'Rayon de recherche : {km} km'**
  String profileSearchRadiusLabel(int km);

  /// No description provided for @profileCoordinatesTitle.
  ///
  /// In fr, this message translates to:
  /// **'Coordonnées GPS optionnelles'**
  String get profileCoordinatesTitle;

  /// No description provided for @profileCoordinatesRecordedBadge.
  ///
  /// In fr, this message translates to:
  /// **'Coordonnées déjà enregistrées sur votre profil'**
  String get profileCoordinatesRecordedBadge;

  /// No description provided for @profileLatitudeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Latitude (-90 à 90)'**
  String get profileLatitudeLabel;

  /// No description provided for @profileLatitudeHint.
  ///
  /// In fr, this message translates to:
  /// **'45.7640'**
  String get profileLatitudeHint;

  /// No description provided for @profileLongitudeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Longitude (-180 à 180)'**
  String get profileLongitudeLabel;

  /// No description provided for @profileLongitudeHint.
  ///
  /// In fr, this message translates to:
  /// **'4.8357'**
  String get profileLongitudeHint;

  /// No description provided for @profileSectionModeAndFaith.
  ///
  /// In fr, this message translates to:
  /// **'Intention de rencontre & Foi'**
  String get profileSectionModeAndFaith;

  /// No description provided for @profileRelationshipModeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Type de lien recherché'**
  String get profileRelationshipModeLabel;

  /// No description provided for @profileModeDating.
  ///
  /// In fr, this message translates to:
  /// **'Rencontre sérieuse'**
  String get profileModeDating;

  /// No description provided for @profileModeFriendship.
  ///
  /// In fr, this message translates to:
  /// **'Amitié durable'**
  String get profileModeFriendship;

  /// No description provided for @profileModeBoth.
  ///
  /// In fr, this message translates to:
  /// **'Les deux'**
  String get profileModeBoth;

  /// No description provided for @profileFaithLabel.
  ///
  /// In fr, this message translates to:
  /// **'Questions de foi (optionnel)'**
  String get profileFaithLabel;

  /// No description provided for @profileFaithWithTitle.
  ///
  /// In fr, this message translates to:
  /// **'Avec questions de foi'**
  String get profileFaithWithTitle;

  /// No description provided for @profileFaithWithSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Active les variantes spirituelles lorsqu\'un duo partage ce choix et y consent.'**
  String get profileFaithWithSubtitle;

  /// No description provided for @profileFaithWithoutTitle.
  ///
  /// In fr, this message translates to:
  /// **'Sans questions de foi'**
  String get profileFaithWithoutTitle;

  /// No description provided for @profileFaithWithoutSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Parcours complet sans questions spirituelles. Accès identique à toutes les fonctionnalités.'**
  String get profileFaithWithoutSubtitle;

  /// No description provided for @profileFaithConsentBadgeGranted.
  ///
  /// In fr, this message translates to:
  /// **'Consentement RGPD Art. 9 accordé'**
  String get profileFaithConsentBadgeGranted;

  /// No description provided for @profileFaithConsentBadgeMissing.
  ///
  /// In fr, this message translates to:
  /// **'Consentement explicite requis pour activer cette option'**
  String get profileFaithConsentBadgeMissing;

  /// No description provided for @profileSectionIntentions.
  ///
  /// In fr, this message translates to:
  /// **'Vos intentions'**
  String get profileSectionIntentions;

  /// No description provided for @profileIntentionsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez 1 à 3 intentions qui reflètent votre démarche.'**
  String get profileIntentionsSubtitle;

  /// No description provided for @profileSelectionCounter.
  ///
  /// In fr, this message translates to:
  /// **'{count} / {max} sélectionné(s)'**
  String profileSelectionCounter(int count, int max);

  /// No description provided for @profileSectionValues.
  ///
  /// In fr, this message translates to:
  /// **'Vos valeurs essentielles'**
  String get profileSectionValues;

  /// No description provided for @profileValuesSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Choisissez 1 à 5 valeurs importantes pour vous.'**
  String get profileValuesSubtitle;

  /// No description provided for @profileReferenceEmpty.
  ///
  /// In fr, this message translates to:
  /// **'Aucune option disponible pour le moment.'**
  String get profileReferenceEmpty;

  /// No description provided for @profileSectionPreferences.
  ///
  /// In fr, this message translates to:
  /// **'Préférences & visibilité'**
  String get profileSectionPreferences;

  /// No description provided for @profileAgeRangeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Tranche d\'âge recherchée : {min} à {max} ans'**
  String profileAgeRangeLabel(int min, int max);

  /// No description provided for @profileAgeRangeHelper.
  ///
  /// In fr, this message translates to:
  /// **'Réservé aux personnes majeures (18 à 99 ans).'**
  String get profileAgeRangeHelper;

  /// No description provided for @profileDiscoverableTitle.
  ///
  /// In fr, this message translates to:
  /// **'Rendre mon profil visible'**
  String get profileDiscoverableTitle;

  /// No description provided for @profileDiscoverableSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Vous apparaîtrez dans les suggestions quotidiennes (sous réserve des consentements obligatoires).'**
  String get profileDiscoverableSubtitle;

  /// No description provided for @profileValidationDisplayNameRequired.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez saisir votre prénom ou pseudo.'**
  String get profileValidationDisplayNameRequired;

  /// No description provided for @profileValidationDisplayNameTooShort.
  ///
  /// In fr, this message translates to:
  /// **'Le prénom ou pseudo doit contenir au moins 2 caractères.'**
  String get profileValidationDisplayNameTooShort;

  /// No description provided for @profileValidationDisplayNameTooLong.
  ///
  /// In fr, this message translates to:
  /// **'Le prénom ou pseudo ne doit pas dépasser 40 caractères.'**
  String get profileValidationDisplayNameTooLong;

  /// No description provided for @profileValidationBioTooLong.
  ///
  /// In fr, this message translates to:
  /// **'La bio ne doit pas dépasser 500 caractères.'**
  String get profileValidationBioTooLong;

  /// No description provided for @profileValidationCityTooLong.
  ///
  /// In fr, this message translates to:
  /// **'La ville ne doit pas dépasser 80 caractères.'**
  String get profileValidationCityTooLong;

  /// No description provided for @profileValidationCountryInvalid.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez un code pays valide à 2 lettres (ex. FR, BE, CH).'**
  String get profileValidationCountryInvalid;

  /// No description provided for @profileValidationCoordinatesPair.
  ///
  /// In fr, this message translates to:
  /// **'Renseignez à la fois la latitude et la longitude, ou laissez les deux vides.'**
  String get profileValidationCoordinatesPair;

  /// No description provided for @profileValidationLatitudeInvalid.
  ///
  /// In fr, this message translates to:
  /// **'La latitude doit être comprise entre -90 et 90.'**
  String get profileValidationLatitudeInvalid;

  /// No description provided for @profileValidationLongitudeInvalid.
  ///
  /// In fr, this message translates to:
  /// **'La longitude doit être comprise entre -180 et 180.'**
  String get profileValidationLongitudeInvalid;

  /// No description provided for @profileValidationIntentionsRequired.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionnez entre 1 et 3 intentions.'**
  String get profileValidationIntentionsRequired;

  /// No description provided for @profileValidationValuesRequired.
  ///
  /// In fr, this message translates to:
  /// **'Sélectionnez entre 1 et 5 valeurs.'**
  String get profileValidationValuesRequired;

  /// No description provided for @profileValidationAgeRangeInvalid.
  ///
  /// In fr, this message translates to:
  /// **'La tranche d\'âge doit être comprise entre 18 et 99 ans.'**
  String get profileValidationAgeRangeInvalid;

  /// No description provided for @profileFaithModalTitle.
  ///
  /// In fr, this message translates to:
  /// **'Consentement explicite — Questions de foi'**
  String get profileFaithModalTitle;

  /// No description provided for @profileFaithModalBody.
  ///
  /// In fr, this message translates to:
  /// **'L\'option « Avec questions de foi » implique le traitement de données sensibles relatives à vos convictions spirituelles (RGPD Art. 9). Ce choix est strictement facultatif : vous pouvez le refuser ou le révoquer à tout moment tout en conservant un accès complet à OANYEH en mode sans foi.'**
  String get profileFaithModalBody;

  /// No description provided for @profileFaithModalVersion.
  ///
  /// In fr, this message translates to:
  /// **'Politique v. {version} • Finalité : questions de foi et valeurs (RGPD Art. 9)'**
  String profileFaithModalVersion(String version);

  /// No description provided for @profileFaithModalAccept.
  ///
  /// In fr, this message translates to:
  /// **'J\'accepte et j\'active l\'option foi'**
  String get profileFaithModalAccept;

  /// No description provided for @profileFaithModalDecline.
  ///
  /// In fr, this message translates to:
  /// **'Rester sans foi'**
  String get profileFaithModalDecline;

  /// No description provided for @profileFaithRevokeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Révoquer le consentement foi ?'**
  String get profileFaithRevokeTitle;

  /// No description provided for @profileFaithRevokeBody.
  ///
  /// In fr, this message translates to:
  /// **'Si vous révoquez ce consentement, votre profil passera automatiquement en mode « Sans questions de foi ». Vous conservez l\'accès complet à toutes les suggestions, matchs, parcours et discussions.'**
  String get profileFaithRevokeBody;

  /// No description provided for @profileFaithRevokeConfirm.
  ///
  /// In fr, this message translates to:
  /// **'Révoquer et passer sans foi'**
  String get profileFaithRevokeConfirm;

  /// No description provided for @profileConsentFaithGrantedBanner.
  ///
  /// In fr, this message translates to:
  /// **'Votre consentement pour les questions de foi a été enregistré.'**
  String get profileConsentFaithGrantedBanner;

  /// No description provided for @profileConsentFaithRevokedBanner.
  ///
  /// In fr, this message translates to:
  /// **'Consentement révoqué : votre profil est repassé en mode sans foi. Votre accès reste total à l\'ensemble de OANYEH.'**
  String get profileConsentFaithRevokedBanner;

  /// No description provided for @profileConsentUpdatedBanner.
  ///
  /// In fr, this message translates to:
  /// **'Votre choix de consentement a bien été mis à jour.'**
  String get profileConsentUpdatedBanner;

  /// No description provided for @profileConsentStatusGranted.
  ///
  /// In fr, this message translates to:
  /// **'Accordé'**
  String get profileConsentStatusGranted;

  /// No description provided for @profileConsentStatusRevoked.
  ///
  /// In fr, this message translates to:
  /// **'Révoqué'**
  String get profileConsentStatusRevoked;

  /// No description provided for @profileConsentStatusUnset.
  ///
  /// In fr, this message translates to:
  /// **'Non accordé'**
  String get profileConsentStatusUnset;

  /// No description provided for @profileConsentMandatoryBadge.
  ///
  /// In fr, this message translates to:
  /// **'Obligatoire pour l\'accès au service'**
  String get profileConsentMandatoryBadge;

  /// No description provided for @profileConsentPolicyVersionLabel.
  ///
  /// In fr, this message translates to:
  /// **'Version {version}'**
  String profileConsentPolicyVersionLabel(String version);

  /// No description provided for @profileConsentGrantedAtLabel.
  ///
  /// In fr, this message translates to:
  /// **'Accordé le {date}'**
  String profileConsentGrantedAtLabel(String date);

  /// No description provided for @profileConsentRevokedAtLabel.
  ///
  /// In fr, this message translates to:
  /// **'Révoqué le {date}'**
  String profileConsentRevokedAtLabel(String date);

  /// No description provided for @profileConsentGrantAction.
  ///
  /// In fr, this message translates to:
  /// **'Accorder'**
  String get profileConsentGrantAction;

  /// No description provided for @profileConsentRevokeAction.
  ///
  /// In fr, this message translates to:
  /// **'Révoquer'**
  String get profileConsentRevokeAction;

  /// No description provided for @profileConsentTermsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Conditions Générales d\'Utilisation'**
  String get profileConsentTermsTitle;

  /// No description provided for @profileConsentTermsDesc.
  ///
  /// In fr, this message translates to:
  /// **'Cadre d\'utilisation bienveillant et respectueux de la communauté OANYEH.'**
  String get profileConsentTermsDesc;

  /// No description provided for @profileConsentPrivacyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Politique de Confidentialité'**
  String get profileConsentPrivacyTitle;

  /// No description provided for @profileConsentPrivacyDesc.
  ///
  /// In fr, this message translates to:
  /// **'Traitement de vos données personnelles de compte et de profil conformément au RGPD.'**
  String get profileConsentPrivacyDesc;

  /// No description provided for @profileConsentAgeTitle.
  ///
  /// In fr, this message translates to:
  /// **'Déclaration de majorité (18+)'**
  String get profileConsentAgeTitle;

  /// No description provided for @profileConsentAgeDesc.
  ///
  /// In fr, this message translates to:
  /// **'Confirmation que vous êtes âgé(e) de 18 ans ou plus.'**
  String get profileConsentAgeDesc;

  /// No description provided for @profileConsentFaithTitle.
  ///
  /// In fr, this message translates to:
  /// **'Données sensibles — Foi et valeurs (Art. 9 RGPD)'**
  String get profileConsentFaithTitle;

  /// No description provided for @profileConsentFaithDesc.
  ///
  /// In fr, this message translates to:
  /// **'Autorise l\'affichage des variantes spirituelles lorsque les deux participants partagent ce choix. Révocable sans aucune perte d\'accès.'**
  String get profileConsentFaithDesc;

  /// No description provided for @profileConsentAiTitle.
  ///
  /// In fr, this message translates to:
  /// **'Synthèse thématique par IA'**
  String get profileConsentAiTitle;

  /// No description provided for @profileConsentAiDesc.
  ///
  /// In fr, this message translates to:
  /// **'Autorise la génération de résumés non moralisateurs à la fin de chaque palier (données anonymisées, sinon mode heuristique local).'**
  String get profileConsentAiDesc;

  /// No description provided for @profilePhotoSectionTitle.
  ///
  /// In fr, this message translates to:
  /// **'Photo de profil'**
  String get profilePhotoSectionTitle;

  /// No description provided for @profilePhotoHint.
  ///
  /// In fr, this message translates to:
  /// **'Affichée floutée au début pour préserver l\'intimité avant l\'image, puis révélée progressivement jusqu\'au palier 5.'**
  String get profilePhotoHint;

  /// No description provided for @profilePhotoPickAction.
  ///
  /// In fr, this message translates to:
  /// **'Choisir une photo'**
  String get profilePhotoPickAction;

  /// No description provided for @profilePhotoChangeAction.
  ///
  /// In fr, this message translates to:
  /// **'Changer la photo'**
  String get profilePhotoChangeAction;

  /// No description provided for @profilePhotoDeleteAction.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer'**
  String get profilePhotoDeleteAction;

  /// No description provided for @profilePhotoUploadedBanner.
  ///
  /// In fr, this message translates to:
  /// **'Photo de profil mise à jour.'**
  String get profilePhotoUploadedBanner;

  /// No description provided for @revelationScreenEyebrow.
  ///
  /// In fr, this message translates to:
  /// **'VOS RÉPONSES SONT RÉVÉLÉES'**
  String get revelationScreenEyebrow;

  /// No description provided for @revelationTierLabel.
  ///
  /// In fr, this message translates to:
  /// **'Palier {tierNumber} sur {totalTiers}'**
  String revelationTierLabel(int tierNumber, int totalTiers);

  /// No description provided for @revelationQuestionCounter.
  ///
  /// In fr, this message translates to:
  /// **'Question {current} sur {total}'**
  String revelationQuestionCounter(int current, int total);

  /// No description provided for @revelationMySelfFallbackName.
  ///
  /// In fr, this message translates to:
  /// **'Vous'**
  String get revelationMySelfFallbackName;

  /// No description provided for @revelationPartnerFallbackName.
  ///
  /// In fr, this message translates to:
  /// **'Partenaire'**
  String get revelationPartnerFallbackName;

  /// No description provided for @revelationEmptyAnswerFallback.
  ///
  /// In fr, this message translates to:
  /// **'Réponse enregistrée'**
  String get revelationEmptyAnswerFallback;

  /// No description provided for @revelationQuotedAnswer.
  ///
  /// In fr, this message translates to:
  /// **'« {text} »'**
  String revelationQuotedAnswer(String text);

  /// No description provided for @revelationCardBackHint.
  ///
  /// In fr, this message translates to:
  /// **'Touchez pour retourner'**
  String get revelationCardBackHint;

  /// No description provided for @revelationConvergenceRingLabel.
  ///
  /// In fr, this message translates to:
  /// **'Indice thématique de points communs'**
  String get revelationConvergenceRingLabel;

  /// No description provided for @revelationConvergencePercentage.
  ///
  /// In fr, this message translates to:
  /// **'{percentage}%'**
  String revelationConvergencePercentage(int percentage);

  /// No description provided for @revelationSummaryDefaultHeadline.
  ///
  /// In fr, this message translates to:
  /// **'Beaucoup en commun'**
  String get revelationSummaryDefaultHeadline;

  /// No description provided for @revelationSummarySharedPointsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Points communs observés'**
  String get revelationSummarySharedPointsTitle;

  /// No description provided for @revelationTopicsToExploreTitle.
  ///
  /// In fr, this message translates to:
  /// **'À EXPLORER ENSEMBLE'**
  String get revelationTopicsToExploreTitle;

  /// No description provided for @revelationIcebreakersTitle.
  ///
  /// In fr, this message translates to:
  /// **'Amorces de conversation'**
  String get revelationIcebreakersTitle;

  /// No description provided for @revelationSummaryPendingTitle.
  ///
  /// In fr, this message translates to:
  /// **'Synthèse en cours de préparation…'**
  String get revelationSummaryPendingTitle;

  /// No description provided for @revelationSummaryPendingBody.
  ///
  /// In fr, this message translates to:
  /// **'Nous mettons en lumière vos points communs et pistes d\'échange, sans aucun jugement.'**
  String get revelationSummaryPendingBody;

  /// No description provided for @revelationSummaryRefreshAction.
  ///
  /// In fr, this message translates to:
  /// **'Actualiser'**
  String get revelationSummaryRefreshAction;

  /// No description provided for @revelationSummaryFailedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Synthèse momentanément indisponible'**
  String get revelationSummaryFailedTitle;

  /// No description provided for @revelationSummaryFailedBody.
  ///
  /// In fr, this message translates to:
  /// **'Vos réponses révélées restent consultables ci-dessus. Vous pouvez actualiser pour réessayer.'**
  String get revelationSummaryFailedBody;

  /// No description provided for @revelationNextTierAction.
  ///
  /// In fr, this message translates to:
  /// **'Passer au palier {tierNumber}'**
  String revelationNextTierAction(int tierNumber);

  /// No description provided for @revelationNextTierGenericAction.
  ///
  /// In fr, this message translates to:
  /// **'Passer au palier suivant'**
  String get revelationNextTierGenericAction;

  /// No description provided for @revelationNextTierLockedHint.
  ///
  /// In fr, this message translates to:
  /// **'Le palier suivant sera accessible dès que le déblocage à deux sera confirmé.'**
  String get revelationNextTierLockedHint;

  /// No description provided for @revelationJourneyCompletedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Parcours terminé ensemble'**
  String get revelationJourneyCompletedTitle;

  /// No description provided for @revelationJourneyCompletedBody.
  ///
  /// In fr, this message translates to:
  /// **'Félicitations ! Vous avez complété et révélé les {totalTiers} paliers de ce parcours.'**
  String revelationJourneyCompletedBody(int totalTiers);

  /// No description provided for @revelationBackToJourneyAction.
  ///
  /// In fr, this message translates to:
  /// **'Revoir le parcours'**
  String get revelationBackToJourneyAction;

  /// No description provided for @revelationNotRevealedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Révélation encore verrouillée'**
  String get revelationNotRevealedTitle;

  /// No description provided for @revelationNotRevealedBody.
  ///
  /// In fr, this message translates to:
  /// **'Les réponses seront révélées dès que vous aurez tous les deux complété ce palier.'**
  String get revelationNotRevealedBody;

  /// No description provided for @revelationBackToCurrentTierAction.
  ///
  /// In fr, this message translates to:
  /// **'Retour au palier en cours'**
  String get revelationBackToCurrentTierAction;

  /// No description provided for @revelationLoadErrorTitle.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger la révélation'**
  String get revelationLoadErrorTitle;

  /// No description provided for @revelationClosedBanner.
  ///
  /// In fr, this message translates to:
  /// **'Ce parcours a été clôturé. Les réponses déjà révélées restent consultables en lecture seule.'**
  String get revelationClosedBanner;

  /// No description provided for @revelationEmptyItemsMessage.
  ///
  /// In fr, this message translates to:
  /// **'Aucune réponse révélée à afficher pour ce palier.'**
  String get revelationEmptyItemsMessage;

  /// No description provided for @revelationCategoryDailyLife.
  ///
  /// In fr, this message translates to:
  /// **'VIE QUOTIDIENNE'**
  String get revelationCategoryDailyLife;

  /// No description provided for @revelationCategoryValues.
  ///
  /// In fr, this message translates to:
  /// **'VALEURS'**
  String get revelationCategoryValues;

  /// No description provided for @revelationCategoryCommunication.
  ///
  /// In fr, this message translates to:
  /// **'COMMUNICATION'**
  String get revelationCategoryCommunication;

  /// No description provided for @revelationCategoryRelationshipVision.
  ///
  /// In fr, this message translates to:
  /// **'VISION DU LIEN'**
  String get revelationCategoryRelationshipVision;

  /// No description provided for @revelationCategoryFaithAndMeaning.
  ///
  /// In fr, this message translates to:
  /// **'FOI & SENS'**
  String get revelationCategoryFaithAndMeaning;

  /// No description provided for @revelationCategoryFuturePlans.
  ///
  /// In fr, this message translates to:
  /// **'PROJETS D\'AVENIR'**
  String get revelationCategoryFuturePlans;

  /// No description provided for @revelationCategoryGeneral.
  ///
  /// In fr, this message translates to:
  /// **'PARCOURS'**
  String get revelationCategoryGeneral;

  /// No description provided for @revelationOpenChatAction.
  ///
  /// In fr, this message translates to:
  /// **'Échanger avec Oanyeh dans le chat'**
  String get revelationOpenChatAction;

  /// No description provided for @safetyHubTitle.
  ///
  /// In fr, this message translates to:
  /// **'Sécurité & RGPD'**
  String get safetyHubTitle;

  /// No description provided for @safetyHubSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Protégez votre espace d\'échange, gérez vos blocages et exercez vos droits sur vos données personnelles.'**
  String get safetyHubSubtitle;

  /// No description provided for @safetyHubReportTitle.
  ///
  /// In fr, this message translates to:
  /// **'Signaler un comportement'**
  String get safetyHubReportTitle;

  /// No description provided for @safetyHubReportSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Signalez un profil, un message ou une réponse révélée avec possibilité de bloquer immédiatement.'**
  String get safetyHubReportSubtitle;

  /// No description provided for @safetyHubReportAction.
  ///
  /// In fr, this message translates to:
  /// **'Ouvrir le formulaire'**
  String get safetyHubReportAction;

  /// No description provided for @safetyHubBlockedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateurs bloqués'**
  String get safetyHubBlockedTitle;

  /// No description provided for @safetyHubBlockedSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Consultez la liste des personnes bloquées et levez un blocage si vous le souhaitez.'**
  String get safetyHubBlockedSubtitle;

  /// No description provided for @safetyHubBlockedAction.
  ///
  /// In fr, this message translates to:
  /// **'Gérer les blocages'**
  String get safetyHubBlockedAction;

  /// No description provided for @safetyHubConsentsTitle.
  ///
  /// In fr, this message translates to:
  /// **'Mes consentements RGPD'**
  String get safetyHubConsentsTitle;

  /// No description provided for @safetyHubConsentsSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Activez ou révoquez vos consentements optionnels à tout moment.'**
  String get safetyHubConsentsSubtitle;

  /// No description provided for @safetyHubConsentsAction.
  ///
  /// In fr, this message translates to:
  /// **'Voir mes consentements'**
  String get safetyHubConsentsAction;

  /// No description provided for @safetyHubDangerTitle.
  ///
  /// In fr, this message translates to:
  /// **'Suppression définitive du compte'**
  String get safetyHubDangerTitle;

  /// No description provided for @safetyHubDangerSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Exercez votre droit à l\'effacement : vos données personnelles sont anonymisées et vos accès révoqués immédiatement.'**
  String get safetyHubDangerSubtitle;

  /// No description provided for @safetyHubDangerAction.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer mon compte'**
  String get safetyHubDangerAction;

  /// No description provided for @safetyExportTitle.
  ///
  /// In fr, this message translates to:
  /// **'Export de mes données (RGPD)'**
  String get safetyExportTitle;

  /// No description provided for @safetyExportSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Téléchargez ou copiez une archive JSON contenant uniquement vos propres données personnelles.'**
  String get safetyExportSubtitle;

  /// No description provided for @safetyExportR1Notice.
  ///
  /// In fr, this message translates to:
  /// **'Confidentialité R1 : cet export inclut exclusivement votre compte, votre profil, vos consentements, vos réponses et vos messages envoyés. Aucune réponse d\'un partenaire n\'y figure.'**
  String get safetyExportR1Notice;

  /// No description provided for @safetyExportButton.
  ///
  /// In fr, this message translates to:
  /// **'Exporter mes données (JSON)'**
  String get safetyExportButton;

  /// No description provided for @safetyExportRefreshButton.
  ///
  /// In fr, this message translates to:
  /// **'Actualiser l\'export JSON'**
  String get safetyExportRefreshButton;

  /// No description provided for @safetyExportCopyButton.
  ///
  /// In fr, this message translates to:
  /// **'Copier le JSON'**
  String get safetyExportCopyButton;

  /// No description provided for @safetyExportCopiedBanner.
  ///
  /// In fr, this message translates to:
  /// **'L\'archive JSON a été copiée dans le presse-papiers.'**
  String get safetyExportCopiedBanner;

  /// No description provided for @safetyExportGeneratedBanner.
  ///
  /// In fr, this message translates to:
  /// **'Votre archive RGPD a été générée localement.'**
  String get safetyExportGeneratedBanner;

  /// No description provided for @safetyExportGeneratedAt.
  ///
  /// In fr, this message translates to:
  /// **'Généré le {date}'**
  String safetyExportGeneratedAt(String date);

  /// No description provided for @safetyExportSummaryAccount.
  ///
  /// In fr, this message translates to:
  /// **'Compte : {email}'**
  String safetyExportSummaryAccount(String email);

  /// No description provided for @safetyExportSummaryProfile.
  ///
  /// In fr, this message translates to:
  /// **'Profil : {displayName}'**
  String safetyExportSummaryProfile(String displayName);

  /// No description provided for @safetyExportSummaryNoProfile.
  ///
  /// In fr, this message translates to:
  /// **'Profil : non renseigné'**
  String get safetyExportSummaryNoProfile;

  /// No description provided for @safetyExportSummaryConsents.
  ///
  /// In fr, this message translates to:
  /// **'{count} consentement(s)'**
  String safetyExportSummaryConsents(int count);

  /// No description provided for @safetyExportSummaryOwnAnswers.
  ///
  /// In fr, this message translates to:
  /// **'{count} réponse(s) personnelle(s)'**
  String safetyExportSummaryOwnAnswers(int count);

  /// No description provided for @safetyExportSummaryOwnMessages.
  ///
  /// In fr, this message translates to:
  /// **'{count} message(s) envoyé(s)'**
  String safetyExportSummaryOwnMessages(int count);

  /// No description provided for @safetyExportJsonPreviewLabel.
  ///
  /// In fr, this message translates to:
  /// **'Aperçu JSON local'**
  String get safetyExportJsonPreviewLabel;

  /// No description provided for @safetyBlockedTitle.
  ///
  /// In fr, this message translates to:
  /// **'Utilisateurs bloqués'**
  String get safetyBlockedTitle;

  /// No description provided for @safetyBlockedSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Un blocage ferme immédiatement tout match, parcours et conversation partagés.'**
  String get safetyBlockedSubtitle;

  /// No description provided for @safetyBlockedLoadErrorTitle.
  ///
  /// In fr, this message translates to:
  /// **'Impossible de charger la liste des blocages'**
  String get safetyBlockedLoadErrorTitle;

  /// No description provided for @safetyBlockedEmptyTitle.
  ///
  /// In fr, this message translates to:
  /// **'Aucun utilisateur bloqué'**
  String get safetyBlockedEmptyTitle;

  /// No description provided for @safetyBlockedEmptyBody.
  ///
  /// In fr, this message translates to:
  /// **'Vous n\'avez bloqué personne pour le moment. Si une interaction vous met mal à l\'aise, vous pouvez bloquer ou signaler un profil à tout moment.'**
  String get safetyBlockedEmptyBody;

  /// No description provided for @safetyBlockedSinceLabel.
  ///
  /// In fr, this message translates to:
  /// **'Bloqué le {date}'**
  String safetyBlockedSinceLabel(String date);

  /// No description provided for @safetyBlockedUnblockAction.
  ///
  /// In fr, this message translates to:
  /// **'Débloquer'**
  String get safetyBlockedUnblockAction;

  /// No description provided for @safetyBlockedUnblockDialogTitle.
  ///
  /// In fr, this message translates to:
  /// **'Débloquer {name} ?'**
  String safetyBlockedUnblockDialogTitle(String name);

  /// No description provided for @safetyBlockedUnblockDialogBody.
  ///
  /// In fr, this message translates to:
  /// **'Lever ce blocage autorise de futures suggestions mutuelles, mais ne réactive pas automatiquement les anciens matchs, parcours ou discussions.'**
  String get safetyBlockedUnblockDialogBody;

  /// No description provided for @safetyBlockedUnblockedBanner.
  ///
  /// In fr, this message translates to:
  /// **'Le blocage a été levé.'**
  String get safetyBlockedUnblockedBanner;

  /// No description provided for @safetyReportTitle.
  ///
  /// In fr, this message translates to:
  /// **'Signaler un utilisateur'**
  String get safetyReportTitle;

  /// No description provided for @safetyReportSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Notre équipe de modération examine chaque signalement avec attention.'**
  String get safetyReportSubtitle;

  /// No description provided for @safetyReportTargetSection.
  ///
  /// In fr, this message translates to:
  /// **'Personne et contexte concernés'**
  String get safetyReportTargetSection;

  /// No description provided for @safetyReportTargetPrefilledLabel.
  ///
  /// In fr, this message translates to:
  /// **'Signalement ciblé : {name}'**
  String safetyReportTargetPrefilledLabel(String name);

  /// No description provided for @safetyReportUserIdLabel.
  ///
  /// In fr, this message translates to:
  /// **'Identifiant de la personne (UUID)'**
  String get safetyReportUserIdLabel;

  /// No description provided for @safetyReportUserIdHint.
  ///
  /// In fr, this message translates to:
  /// **'11111111-1111-4111-8111-111111111111'**
  String get safetyReportUserIdHint;

  /// No description provided for @safetyReportContextTypeLabel.
  ///
  /// In fr, this message translates to:
  /// **'Contexte du signalement'**
  String get safetyReportContextTypeLabel;

  /// No description provided for @safetyReportContextProfile.
  ///
  /// In fr, this message translates to:
  /// **'Profil'**
  String get safetyReportContextProfile;

  /// No description provided for @safetyReportContextChatMessage.
  ///
  /// In fr, this message translates to:
  /// **'Message'**
  String get safetyReportContextChatMessage;

  /// No description provided for @safetyReportContextJourneyAnswer.
  ///
  /// In fr, this message translates to:
  /// **'Réponse révélée'**
  String get safetyReportContextJourneyAnswer;

  /// No description provided for @safetyReportContextIdLabel.
  ///
  /// In fr, this message translates to:
  /// **'Identifiant du message ou de la réponse (facultatif)'**
  String get safetyReportContextIdLabel;

  /// No description provided for @safetyReportContextIdHint.
  ///
  /// In fr, this message translates to:
  /// **'UUID du contenu concerné'**
  String get safetyReportContextIdHint;

  /// No description provided for @safetyReportReasonSection.
  ///
  /// In fr, this message translates to:
  /// **'Motif du signalement'**
  String get safetyReportReasonSection;

  /// No description provided for @safetyReportReasonHarassment.
  ///
  /// In fr, this message translates to:
  /// **'Harcèlement ou pression insistante'**
  String get safetyReportReasonHarassment;

  /// No description provided for @safetyReportReasonInappropriate.
  ///
  /// In fr, this message translates to:
  /// **'Contenu inapproprié ou déplacé'**
  String get safetyReportReasonInappropriate;

  /// No description provided for @safetyReportReasonUnderage.
  ///
  /// In fr, this message translates to:
  /// **'Suspicion de personne mineure (-18 ans)'**
  String get safetyReportReasonUnderage;

  /// No description provided for @safetyReportReasonSpam.
  ///
  /// In fr, this message translates to:
  /// **'Spam, démarchage ou arnaque'**
  String get safetyReportReasonSpam;

  /// No description provided for @safetyReportReasonHateSpeech.
  ///
  /// In fr, this message translates to:
  /// **'Propos haineux ou discriminatoires'**
  String get safetyReportReasonHateSpeech;

  /// No description provided for @safetyReportReasonOther.
  ///
  /// In fr, this message translates to:
  /// **'Autre motif'**
  String get safetyReportReasonOther;

  /// No description provided for @safetyReportDetailsSection.
  ///
  /// In fr, this message translates to:
  /// **'Précisions complémentaires'**
  String get safetyReportDetailsSection;

  /// No description provided for @safetyReportDetailsLabel.
  ///
  /// In fr, this message translates to:
  /// **'Détails (facultatif)'**
  String get safetyReportDetailsLabel;

  /// No description provided for @safetyReportDetailsHint.
  ///
  /// In fr, this message translates to:
  /// **'Décrivez brièvement les faits observés (1 000 caractères max)…'**
  String get safetyReportDetailsHint;

  /// No description provided for @safetyReportAlsoBlockTitle.
  ///
  /// In fr, this message translates to:
  /// **'Bloquer également cette personne'**
  String get safetyReportAlsoBlockTitle;

  /// No description provided for @safetyReportAlsoBlockSubtitle.
  ///
  /// In fr, this message translates to:
  /// **'Ferme immédiatement tout match, parcours et conversation partagés.'**
  String get safetyReportAlsoBlockSubtitle;

  /// No description provided for @safetyReportSubmitButton.
  ///
  /// In fr, this message translates to:
  /// **'Envoyer le signalement'**
  String get safetyReportSubmitButton;

  /// No description provided for @safetyReportSuccessTitle.
  ///
  /// In fr, this message translates to:
  /// **'Signalement enregistré'**
  String get safetyReportSuccessTitle;

  /// No description provided for @safetyReportSuccessBody.
  ///
  /// In fr, this message translates to:
  /// **'Référence : {reportId} • Statut : {status}'**
  String safetyReportSuccessBody(String reportId, String status);

  /// No description provided for @safetyReportSuccessBlockedNote.
  ///
  /// In fr, this message translates to:
  /// **'Cette personne a également été bloquée.'**
  String get safetyReportSuccessBlockedNote;

  /// No description provided for @safetyReportStatusOpen.
  ///
  /// In fr, this message translates to:
  /// **'Ouvert'**
  String get safetyReportStatusOpen;

  /// No description provided for @safetyReportStatusInReview.
  ///
  /// In fr, this message translates to:
  /// **'En cours d\'examen'**
  String get safetyReportStatusInReview;

  /// No description provided for @safetyReportStatusResolved.
  ///
  /// In fr, this message translates to:
  /// **'Traité'**
  String get safetyReportStatusResolved;

  /// No description provided for @safetyReportStatusDismissed.
  ///
  /// In fr, this message translates to:
  /// **'Classé sans suite'**
  String get safetyReportStatusDismissed;

  /// No description provided for @safetyValidationUserIdRequired.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez renseigner l\'identifiant de l\'utilisateur à signaler.'**
  String get safetyValidationUserIdRequired;

  /// No description provided for @safetyValidationUserIdInvalid.
  ///
  /// In fr, this message translates to:
  /// **'L\'identifiant utilisateur doit être un UUID valide.'**
  String get safetyValidationUserIdInvalid;

  /// No description provided for @safetyValidationContextIdInvalid.
  ///
  /// In fr, this message translates to:
  /// **'L\'identifiant du contexte doit être un UUID valide.'**
  String get safetyValidationContextIdInvalid;

  /// No description provided for @safetyValidationDetailsTooLong.
  ///
  /// In fr, this message translates to:
  /// **'Les précisions ne doivent pas dépasser 1 000 caractères.'**
  String get safetyValidationDetailsTooLong;

  /// No description provided for @safetyDeleteTitle.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer mon compte'**
  String get safetyDeleteTitle;

  /// No description provided for @safetyDeleteWarningTitle.
  ///
  /// In fr, this message translates to:
  /// **'Action irréversible (RGPD Art. 17)'**
  String get safetyDeleteWarningTitle;

  /// No description provided for @safetyDeleteWarningBody.
  ///
  /// In fr, this message translates to:
  /// **'La suppression anonymise immédiatement votre compte et votre profil, supprime vos consentements et révoque toutes vos sessions actives. Vos matchs, parcours et conversations en cours seront clôturés.'**
  String get safetyDeleteWarningBody;

  /// No description provided for @safetyDeleteConfirmSection.
  ///
  /// In fr, this message translates to:
  /// **'Double confirmation requise'**
  String get safetyDeleteConfirmSection;

  /// No description provided for @safetyDeletePasswordLabel.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe actuel'**
  String get safetyDeletePasswordLabel;

  /// No description provided for @safetyDeletePasswordHint.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez votre mot de passe'**
  String get safetyDeletePasswordHint;

  /// No description provided for @safetyDeleteShowPassword.
  ///
  /// In fr, this message translates to:
  /// **'Afficher le mot de passe'**
  String get safetyDeleteShowPassword;

  /// No description provided for @safetyDeleteHidePassword.
  ///
  /// In fr, this message translates to:
  /// **'Masquer le mot de passe'**
  String get safetyDeleteHidePassword;

  /// No description provided for @safetyDeleteKeywordLabel.
  ///
  /// In fr, this message translates to:
  /// **'Tapez SUPPRIMER pour confirmer'**
  String get safetyDeleteKeywordLabel;

  /// No description provided for @safetyDeleteKeywordHint.
  ///
  /// In fr, this message translates to:
  /// **'SUPPRIMER'**
  String get safetyDeleteKeywordHint;

  /// No description provided for @safetyDeleteKeywordHelper.
  ///
  /// In fr, this message translates to:
  /// **'Saisissez exactement le mot SUPPRIMER en majuscules.'**
  String get safetyDeleteKeywordHelper;

  /// No description provided for @safetyDeleteSubmitButton.
  ///
  /// In fr, this message translates to:
  /// **'Supprimer définitivement mon compte'**
  String get safetyDeleteSubmitButton;

  /// No description provided for @safetyDeleteValidationPasswordRequired.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez saisir votre mot de passe actuel.'**
  String get safetyDeleteValidationPasswordRequired;

  /// No description provided for @safetyDeleteValidationKeywordMismatch.
  ///
  /// In fr, this message translates to:
  /// **'Veuillez saisir exactement « SUPPRIMER » pour confirmer.'**
  String get safetyDeleteValidationKeywordMismatch;

  /// No description provided for @safetyDeleteWrongPasswordError.
  ///
  /// In fr, this message translates to:
  /// **'Mot de passe incorrect. Vérifiez votre saisie et réessayez.'**
  String get safetyDeleteWrongPasswordError;

  /// No description provided for @safetyDeleteSuccessBanner.
  ///
  /// In fr, this message translates to:
  /// **'Votre compte a été supprimé et votre session locale a été purgée.'**
  String get safetyDeleteSuccessBanner;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
