// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get appTitle => 'OANYEH';

  @override
  String get appTagline => 'L\'intimité avant l\'image';

  @override
  String get commonRetry => 'Réessayer';

  @override
  String get commonCancel => 'Annuler';

  @override
  String get commonConfirm => 'Confirmer';

  @override
  String get commonContinue => 'Continuer';

  @override
  String get commonBack => 'Retour';

  @override
  String get commonLoading => 'Chargement…';

  @override
  String get commonPlaceholderRouteTitle => 'Écran en construction';

  @override
  String get commonPlaceholderRouteBody =>
      'Cette section sera disponible dans une prochaine étape.';

  @override
  String get errorNetwork =>
      'Connexion impossible. Vérifiez votre accès internet et réessayez.';

  @override
  String get errorTimeout =>
      'Le serveur met trop de temps à répondre. Veuillez réessayer.';

  @override
  String get errorUnauthorized =>
      'Votre session a expiré. Veuillez vous reconnecter.';

  @override
  String get errorForbidden => 'Vous n\'avez pas accès à cette ressource.';

  @override
  String get errorUnderage =>
      'OANYEH est réservé aux personnes âgées de 18 ans et plus.';

  @override
  String get errorConsentRequired =>
      'Votre consentement explicite est requis pour cette option.';

  @override
  String get errorTierLocked =>
      'Ce palier est encore verrouillé. Complétez d\'abord le palier précédent ensemble.';

  @override
  String get errorTierNotRevealed =>
      'Les réponses seront révélées dès que vous aurez tous les deux terminé ce palier.';

  @override
  String get errorUserBlocked => 'Cette interaction n\'est plus disponible.';

  @override
  String get errorAccountSuspended => 'Ce compte est temporairement suspendu.';

  @override
  String get errorNotFound => 'Ressource introuvable.';

  @override
  String get errorConflict =>
      'Cette action entre en conflit avec l\'état actuel.';

  @override
  String get errorAlreadyAnswered => 'Vous avez déjà répondu à cette question.';

  @override
  String get errorAlreadyMatched =>
      'Un parcours existe déjà avec cette personne.';

  @override
  String get errorEmailAlreadyExists =>
      'Un compte existe déjà avec cette adresse e-mail.';

  @override
  String get errorValidation =>
      'Certains champs sont invalides. Vérifiez votre saisie.';

  @override
  String get errorRateLimit =>
      'Trop de tentatives. Patientez quelques instants avant de réessayer.';

  @override
  String get errorDailySuggestionLimit =>
      'Vous avez atteint la limite quotidienne de suggestions. Revenez demain.';

  @override
  String get errorInternal =>
      'Une erreur inattendue est survenue. Veuillez réessayer.';
}
