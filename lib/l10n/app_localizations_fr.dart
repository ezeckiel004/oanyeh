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

  @override
  String get authWelcomeHeadline =>
      'Des relations qui durent,\npas juste qui matchent.';

  @override
  String get authWelcomeOptionSeriousDating => 'Rencontre sérieuse';

  @override
  String get authWelcomeOptionLastingFriendship => 'Amitié durable';

  @override
  String get authWelcomeOptionFaithQuestions => 'Questions de foi (option)';

  @override
  String get authWelcomeStart => 'Commencer';

  @override
  String get authWelcomeAlreadyHaveAccount => 'J\'ai déjà un compte';

  @override
  String get authModeSummaryDating => 'Rencontre sérieuse';

  @override
  String get authModeSummaryFriendship => 'Amitié durable';

  @override
  String get authModeSummaryWithFaith => 'Avec questions de foi';

  @override
  String get authModeSummaryWithoutFaith => 'Sans questions de foi';

  @override
  String get authRegisterTitle => 'Créer votre compte';

  @override
  String get authRegisterSubtitle =>
      'Quelques repères essentiels avant de commencer votre parcours.';

  @override
  String get authRegisterEmailLabel => 'Adresse e-mail';

  @override
  String get authRegisterEmailHint => 'sarah@exemple.fr';

  @override
  String get authRegisterPasswordLabel => 'Mot de passe';

  @override
  String get authRegisterPasswordHint => '10 caractères minimum';

  @override
  String get authRegisterBirthDateLabel =>
      'Date de naissance (18+ obligatoire)';

  @override
  String get authRegisterBirthDateHint => 'JJ/MM/AAAA';

  @override
  String get authRegisterBirthDatePickerTooltip => 'Choisir une date';

  @override
  String get authRegisterPhoneLabel => 'Téléphone (facultatif)';

  @override
  String get authRegisterPhoneHint => '+33612345678';

  @override
  String get authRegisterPhoneHelper =>
      'Format international facultatif — aucune vérification par SMS requise.';

  @override
  String get authRegisterUnderageImmediate =>
      'OANYEH est strictement réservé aux personnes majeures (18 ans et plus).';

  @override
  String get authRegisterAdultVerified =>
      'Majorité confirmée (18 ans et plus).';

  @override
  String get authRegisterTermsAccept =>
      'J\'accepte les Conditions Générales d\'Utilisation (v. 2026-11).';

  @override
  String get authRegisterPrivacyAccept =>
      'J\'accepte la Politique de Confidentialité (v. 2026-11) et certifie avoir 18 ans ou plus.';

  @override
  String get authRegisterReadPolicy => 'Lire';

  @override
  String get authRegisterTermsTitle => 'Conditions Générales d\'Utilisation';

  @override
  String get authRegisterTermsBody =>
      'OANYEH est un espace de rencontre bienveillant réservé aux personnes majeures (18 ans et plus). Votre parcours est progressif et vos réponses restent privées jusqu\'à complétion mutuelle de chaque palier.';

  @override
  String get authRegisterPrivacyTitle => 'Politique de Confidentialité';

  @override
  String get authRegisterPrivacyBody =>
      'Vos données personnelles (adresse e-mail, date de naissance pour vérification de majorité) sont traitées conformément au RGPD. Les questions de foi sont strictement optionnelles et révocables à tout moment.';

  @override
  String get authRegisterPolicyClose => 'Fermer';

  @override
  String get authRegisterConsentMissing =>
      'Veuillez accepter les CGU et la Politique de Confidentialité pour continuer.';

  @override
  String get authRegisterSubmit => 'Créer mon compte';

  @override
  String get authRegisterAlreadyHaveAccount => 'Déjà inscrit(e) ? Se connecter';

  @override
  String get authValidationEmailRequired =>
      'Veuillez saisir votre adresse e-mail.';

  @override
  String get authValidationEmailInvalid =>
      'Veuillez saisir une adresse e-mail valide.';

  @override
  String get authValidationPasswordRequired =>
      'Veuillez saisir un mot de passe.';

  @override
  String get authValidationPasswordMinLength =>
      'Le mot de passe doit contenir au moins 10 caractères.';

  @override
  String get authValidationPasswordMaxLength =>
      'Le mot de passe ne doit pas dépasser 128 caractères.';

  @override
  String get authValidationBirthDateRequired =>
      'Veuillez saisir votre date de naissance (JJ/MM/AAAA).';

  @override
  String get authValidationBirthDateInvalid =>
      'Date invalide. Utilisez le format JJ/MM/AAAA.';

  @override
  String get authValidationPhoneInvalid =>
      'Format international invalide (ex. +33612345678).';

  @override
  String get authValidationOtpRequired =>
      'Veuillez saisir le code à 6 chiffres reçu par e-mail.';

  @override
  String get authValidationOtpLength =>
      'Le code de vérification doit contenir exactement 6 chiffres.';

  @override
  String get authShowPassword => 'Afficher le mot de passe';

  @override
  String get authHidePassword => 'Masquer le mot de passe';

  @override
  String get authVerifyTitle => 'Vérifiez votre e-mail';

  @override
  String get authVerifySubtitle =>
      'Saisissez le code à 6 chiffres envoyé à votre adresse e-mail pour activer votre compte.';

  @override
  String authVerifySubtitleWithEmail(String email) {
    return 'Un code à 6 chiffres a été envoyé à $email.';
  }

  @override
  String get authVerifyEmailOnlyNote =>
      'Vérification par e-mail uniquement — aucun code SMS n\'est requis.';

  @override
  String get authVerifyCodeLabel => 'Code de vérification (6 chiffres)';

  @override
  String get authVerifyCodeHint => '482910';

  @override
  String get authVerifySubmit => 'Valider le code';

  @override
  String get authVerifyResend => 'Renvoyer le code par e-mail';

  @override
  String get authVerifyResending => 'Envoi en cours…';

  @override
  String get authVerifyResentSuccess =>
      'Si cette adresse est en attente de vérification, un nouveau code vient d\'être envoyé par e-mail.';

  @override
  String get authVerifyInvalidCode =>
      'Code de vérification invalide ou expiré. Vérifiez le code reçu par e-mail.';

  @override
  String get authVerifyBackToLogin => 'Retour à la connexion';

  @override
  String get authLoginTitle => 'Bon retour sur OANYEH';

  @override
  String get authLoginSubtitle =>
      'Connectez-vous pour retrouver vos échanges et votre parcours.';

  @override
  String get authLoginSubmit => 'Se connecter';

  @override
  String get authLoginInvalidCredentials =>
      'Adresse e-mail ou mot de passe incorrect.';

  @override
  String get authLoginNoAccount => 'Pas encore de compte ? Commencer';

  @override
  String get authLoginVerifyEmailAction => 'Vérifier mon adresse e-mail';
}
