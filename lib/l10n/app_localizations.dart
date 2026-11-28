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
