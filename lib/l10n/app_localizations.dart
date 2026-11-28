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
  /// **'Pays (code ISO à 2 lettres)'**
  String get profileCountryCodeLabel;

  /// No description provided for @profileCountryCodeHint.
  ///
  /// In fr, this message translates to:
  /// **'FR'**
  String get profileCountryCodeHint;

  /// No description provided for @profileCityLabel.
  ///
  /// In fr, this message translates to:
  /// **'Ville (facultatif)'**
  String get profileCityLabel;

  /// No description provided for @profileCityHint.
  ///
  /// In fr, this message translates to:
  /// **'Lyon'**
  String get profileCityHint;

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
