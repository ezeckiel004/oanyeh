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

  /// No description provided for @errorInternal.
  ///
  /// In fr, this message translates to:
  /// **'Une erreur inattendue est survenue. Veuillez réessayer.'**
  String get errorInternal;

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
