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
  String get errorDailyTierLimit =>
      'Vous avez complété vos 2 paliers du jour ensemble. Prochain palier disponible après minuit UTC.';

  @override
  String get errorAiCompanionUnavailable =>
      'Le compagnon IA Oanyeh est momentanément indisponible.';

  @override
  String get errorInternal =>
      'Une erreur inattendue est survenue. Veuillez réessayer.';

  @override
  String get notificationOpenAction => 'Ouvrir';

  @override
  String get discoveryServerWakeupHint =>
      'Connexion au serveur OANYEH en cours, encore quelques secondes…';

  @override
  String get navDiscoveryLabel => 'Découvrir';

  @override
  String get navMatchesLabel => 'Matchs';

  @override
  String get navMessagesLabel => 'Messages';

  @override
  String get navProfileLabel => 'Profil';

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

  @override
  String get chatConversationsTitle => 'Discussions';

  @override
  String get chatConversationsSubtitle =>
      'Vos échanges privés, ouverts dès le match mutuel.';

  @override
  String get chatConversationsEmptyTitle => 'Aucune discussion pour le moment';

  @override
  String get chatConversationsEmptyBody =>
      'Dès qu\'un match mutuel est créé, votre conversation s\'ouvre ici automatiquement.';

  @override
  String get chatConversationsDiscoverAction => 'Découvrir les suggestions';

  @override
  String get chatConversationsLoadErrorTitle =>
      'Impossible de charger vos discussions';

  @override
  String chatConversationsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages non lus',
      one: '1 message non lu',
    );
    return '$_temp0';
  }

  @override
  String get chatConversationsReadOnlyBadge => 'Lecture seule';

  @override
  String get chatConversationsNoMessageYet =>
      'Nouveau match — lancez la conversation';

  @override
  String chatConversationsYouPrefix(String body) {
    return 'Vous : $body';
  }

  @override
  String get chatConversationsLoadMore => 'Charger plus de discussions';

  @override
  String get chatNavBackToDiscoveryTooltip => 'Retour à la découverte';

  @override
  String get chatNavMatchesTooltip => 'Mes matchs';

  @override
  String get chatNavSafetyTooltip => 'Sécurité';

  @override
  String get chatThreadDefaultTitle => 'Discussion';

  @override
  String get chatThreadEmptyTitle => 'Votre espace de dialogue est ouvert';

  @override
  String get chatThreadEmptyBody =>
      'Prenez le temps d\'échanger avec bienveillance et authenticité.';

  @override
  String get chatThreadLoadOlder => 'Charger les messages précédents';

  @override
  String get chatThreadLoadingOlder => 'Chargement de l\'historique…';

  @override
  String get chatThreadLoadErrorTitle => 'Impossible de charger les messages';

  @override
  String get chatThreadReadOnlyBannerTitle => 'Conversation en lecture seule';

  @override
  String get chatThreadReadOnlyBannerBody =>
      'Ce match a été clôturé ou bloqué. Vous ne pouvez plus envoyer de messages.';

  @override
  String get chatThreadReadOnlyInputHint =>
      'Envoi désactivé (conversation clôturée)';

  @override
  String get chatThreadInputHint => 'Écrire un message…';

  @override
  String get chatThreadSendTooltip => 'Envoyer le message';

  @override
  String chatThreadTypingIndicator(String name) {
    return '$name est en train d\'écrire…';
  }

  @override
  String get chatThreadStatusConnected => 'En ligne';

  @override
  String get chatThreadStatusConnecting => 'Connexion…';

  @override
  String get chatThreadStatusReconnecting =>
      'Mode hors ligne — envoi REST actif';

  @override
  String get chatThreadMessageSending => 'Envoi…';

  @override
  String get chatThreadMessageSent => 'Envoyé';

  @override
  String get chatThreadMessageRead => 'Lu';

  @override
  String get chatThreadMessageFailed => 'Échec d\'envoi';

  @override
  String get chatThreadRetrySend => 'Réessayer';

  @override
  String chatThreadMessageTooLong(int max) {
    return 'Le message ne doit pas dépasser $max caractères.';
  }

  @override
  String get chatThreadReportAction => 'Signaler';

  @override
  String get chatThreadTimeNow => 'À l\'instant';

  @override
  String chatThreadTimeMinutes(int minutes) {
    return 'Il y a $minutes min';
  }

  @override
  String get chatThreadTodayLabel => 'Aujourd\'hui';

  @override
  String get chatThreadYesterdayLabel => 'Hier';

  @override
  String get chatThreadInputHintWithAi => 'Écrire un message ou @Oanyeh…';

  @override
  String get chatAiCompanionLabel => 'Oanyeh · Compagnon IA';

  @override
  String get chatAiPauseTooltip => 'Mettre Oanyeh en pause';

  @override
  String get chatAiResumeTooltip => 'Réactiver Oanyeh';

  @override
  String get chatAiThinkingIndicator => 'Oanyeh réfléchit…';

  @override
  String get chatAiQuickIcebreaker => 'Brise-glace';

  @override
  String get chatAiQuickFunQuestion => 'Question drôle';

  @override
  String get chatAiQuickJourneyReflect => 'Reflet parcours';

  @override
  String get chatAiPausedNotice =>
      'Interventions automatiques d\'Oanyeh en pause (vous pouvez toujours l\'appeler avec @Oanyeh ou les boutons ci-dessous).';

  @override
  String get chatReplyAction => 'Répondre à ce message';

  @override
  String chatReplyingToAuthor(String author) {
    return 'Réponse à $author';
  }

  @override
  String get chatReplyAuthorYou => 'Vous';

  @override
  String get chatCancelReplyTooltip => 'Annuler la réponse';

  @override
  String get chatReplyJumpTooltip => 'Voir le message d\'origine';

  @override
  String get discoveryTitle => 'Découverte';

  @override
  String get discoverySubtitle =>
      'Des rencontres choisies, sans précipitation.';

  @override
  String get discoveryMatchesNavLabel => 'Mes matchs';

  @override
  String get discoveryMatchesTitle => 'Vos matchs actifs';

  @override
  String get discoveryMatchesSubtitle =>
      'Chaque lien ouvre un parcours à deux et une discussion bienveillante.';

  @override
  String get discoveryNavProfileTooltip => 'Mon profil';

  @override
  String get discoveryNavSafetyTooltip => 'Sécurité et signalement';

  @override
  String get discoveryQuotaLabel => 'Quota du jour';

  @override
  String discoveryQuotaValue(int remaining, int limit) {
    return '$remaining / $limit';
  }

  @override
  String discoveryQuotaRemainingHelper(int remaining) {
    String _temp0 = intl.Intl.pluralLogic(
      remaining,
      locale: localeName,
      other: '$remaining suggestions restantes aujourd\'hui',
      one: '1 suggestion restante aujourd\'hui',
      zero: 'Aucune suggestion restante aujourd\'hui',
    );
    return '$_temp0';
  }

  @override
  String get discoveryLocationFilterTitle => 'Localisation';

  @override
  String get discoveryLocationCountryMode => 'Par pays (défaut)';

  @override
  String get discoveryLocationRadiusMode => 'Par rayon';

  @override
  String discoveryLocationRadiusLabel(int km) {
    return 'Rayon : $km km';
  }

  @override
  String get discoveryLocationCountryHint =>
      'Filtrage par pays activé par défaut.';

  @override
  String get discoveryLocationRadiusHint =>
      'Rayon optionnel (nécessite des coordonnées GPS configurées dans votre profil).';

  @override
  String get discoveryConfigureLocationAction => 'Configurer ma localisation';

  @override
  String discoveryDistanceApprox(int km) {
    return 'À environ $km km';
  }

  @override
  String discoverySuggestionRank(int rank) {
    return 'Suggestion n°$rank';
  }

  @override
  String discoveryAgeLabel(int age) {
    return '$age ans';
  }

  @override
  String get discoveryModeDating => 'Rencontre sérieuse';

  @override
  String get discoveryModeFriendship => 'Amitié durable';

  @override
  String get discoveryModeBoth => 'Rencontre ou amitié';

  @override
  String get discoveryFaithWith => 'Avec questions de foi';

  @override
  String get discoveryFaithWithout => 'Sans questions de foi';

  @override
  String get discoveryIntentionsTitle => 'Intentions';

  @override
  String get discoveryValuesTitle => 'Valeurs';

  @override
  String get discoveryWhySuggestedTitle => 'Points de résonance';

  @override
  String get discoveryActionPass => 'Passer';

  @override
  String get discoveryActionInterested => 'Entrer en parcours';

  @override
  String get discoveryLoadMore => 'Charger plus';

  @override
  String get discoveryChooseModeTitle => 'Choisir le cadre du parcours';

  @override
  String discoveryChooseModeSubtitle(String name) {
    return '$name est ouvert(e) aux deux démarches. Quel lien souhaitez-vous proposer ?';
  }

  @override
  String get discoveryChooseModeDatingDesc =>
      'Explorer une relation sérieuse, palier par palier.';

  @override
  String get discoveryChooseModeFriendshipDesc =>
      'Construire une amitié sincère et durable.';

  @override
  String get discoveryMutualMatchBadge => 'MATCH MUTUEL';

  @override
  String get discoveryMutualMatchTitle => 'C\'est réciproque !';

  @override
  String discoveryMutualMatchBody(String name) {
    return 'Vous et $name avez choisi d\'avancer ensemble. Votre parcours en 5 paliers et votre discussion privée sont désormais ouverts.';
  }

  @override
  String discoveryMutualMatchModeLabel(String mode) {
    return 'Parcours : $mode';
  }

  @override
  String get discoveryMutualMatchStartJourney => 'Commencer le parcours';

  @override
  String get discoveryMutualMatchOpenChat => 'Ouvrir la discussion';

  @override
  String get discoveryMutualMatchContinue => 'Continuer les suggestions';

  @override
  String get discoverySlownessTitle => 'Lenteur voulue';

  @override
  String discoverySlownessBody(int limit) {
    return 'Vous avez parcouru votre quota du jour ($limit suggestions quotidiennes). OANYEH cultive un rythme apaisé pour privilégier l\'écoute et la profondeur.';
  }

  @override
  String get discoverySlownessComeBack =>
      'Revenez demain pour de nouvelles suggestions, ou poursuivez vos échanges en cours.';

  @override
  String get discoverySlownessViewMatches => 'Voir mes matchs actifs';

  @override
  String get discoveryEmptySuggestionsTitle => 'Aucune suggestion disponible';

  @override
  String get discoveryEmptySuggestionsBody =>
      'Aucun profil compatible n\'apparaît avec vos critères actuels pour le moment.';

  @override
  String get discoveryResetCountryFilter => 'Revenir au filtre par pays';

  @override
  String get discoveryRefreshAction => 'Actualiser';

  @override
  String get discoveryMatchesEmptyTitle => 'Aucun match actif pour le moment';

  @override
  String get discoveryMatchesEmptyBody =>
      'Dès qu\'un intérêt est réciproque, vous retrouvez ici votre duo pour démarrer le parcours et la discussion.';

  @override
  String get discoveryMatchesDiscoverAction => 'Découvrir les suggestions';

  @override
  String discoveryMatchMatchedOn(String date) {
    return 'Match le $date';
  }

  @override
  String get discoveryMatchOpenJourney => 'Parcours';

  @override
  String get discoveryMatchOpenChat => 'Discussion';

  @override
  String get discoveryUnmatchAction => 'Mettre fin au match';

  @override
  String discoveryUnmatchDialogTitle(String name) {
    return 'Mettre fin au match avec $name ?';
  }

  @override
  String get discoveryUnmatchDialogBody =>
      'Cette action est définitive : elle clôturera également le parcours du duo et la discussion associée.';

  @override
  String get discoveryUnmatchDialogConfirm => 'Confirmer la fin du match';

  @override
  String get discoveryUnmatchSuccessBanner => 'Le match a bien été clôturé.';

  @override
  String get discoveryDecisionPassBanner => 'Suggestion passée.';

  @override
  String discoveryDecisionInterestedBanner(String name) {
    return 'Votre intérêt a bien été envoyé à $name.';
  }

  @override
  String get discoveryErrorLoadTitle => 'Impossible de charger les suggestions';

  @override
  String get discoveryMatchesLoadErrorTitle =>
      'Impossible de charger vos matchs';

  @override
  String get discoveryIncomingInterestBadge => 'Vous a envoyé un intérêt';

  @override
  String discoveryIncomingInterestBannerTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes s\'intéressent à vous',
      one: '1 personne s\'intéresse à vous',
    );
    return '$_temp0';
  }

  @override
  String get discoveryIncomingInterestBannerSubtitle =>
      'Ouvrez vos matchs pour accepter et démarrer le parcours.';

  @override
  String get discoveryIncomingInterestBannerAction => 'Voir';

  @override
  String get discoveryIncomingInterestsSectionTitle => 'Intérêts reçus';

  @override
  String get discoveryIncomingInterestsSectionSubtitle =>
      'Ces personnes souhaitent démarrer un parcours OANYEH avec vous.';

  @override
  String get discoveryIncomingInterestAcceptAction => 'Accepter le parcours';

  @override
  String discoveryIncomingInterestModeLabel(String mode) {
    return 'Propose : $mode';
  }

  @override
  String get discoveryReasonSharedValues => 'Valeurs communes';

  @override
  String get discoveryReasonSharedIntentions => 'Intentions communes';

  @override
  String get discoveryReasonSameCity => 'Même ville';

  @override
  String get discoveryReasonNearby => 'À proximité';

  @override
  String get discoveryReasonSameCountry => 'Même pays';

  @override
  String get discoverySearchTriggerHint => 'Rechercher quelqu\'un par pseudo…';

  @override
  String get discoverySearchSheetTitle => 'Rechercher par pseudo';

  @override
  String get discoverySearchSheetSubtitle =>
      'Trouvez une personne précise sur OANYEH pour démarrer un parcours.';

  @override
  String get discoverySearchMinCharsHint =>
      'Saisissez au moins 2 caractères pour lancer la recherche.';

  @override
  String get discoverySearchEmptyTitle => 'Aucun profil trouvé';

  @override
  String get discoverySearchEmptyBody =>
      'Vérifiez l\'orthographe du pseudo ou essayez un autre prénom.';

  @override
  String get discoverySearchActionSendInterest => 'Entrer en parcours';

  @override
  String get discoverySearchActionAcceptMatch => 'Accepter le match';

  @override
  String get discoverySearchActionOpenMatch => 'Déjà en match';

  @override
  String get discoverySearchAlreadyDecided => 'Décision déjà envoyée';

  @override
  String journeyTierCounter(int current, int total) {
    return 'Palier $current sur $total';
  }

  @override
  String journeyDuoNames(String me, String partner) {
    return '$me & $partner';
  }

  @override
  String get journeyMySelfFallbackName => 'Vous';

  @override
  String get journeyModeDatingLabel => 'Rencontre sérieuse';

  @override
  String get journeyModeFriendshipLabel => 'Amitié durable';

  @override
  String get journeyFaithWithLabel => 'Avec foi';

  @override
  String get journeyFaithWithoutLabel => 'Sans foi';

  @override
  String journeyTierNodeTooltipUnlocked(int tierNumber) {
    return 'Palier $tierNumber';
  }

  @override
  String journeyTierNodeTooltipCompleted(int tierNumber) {
    return 'Palier $tierNumber complété';
  }

  @override
  String journeyTierNodeTooltipLocked(int tierNumber) {
    return 'Palier $tierNumber verrouillé';
  }

  @override
  String journeyTierLockedBanner(int tierNumber) {
    return 'Le palier $tierNumber est encore verrouillé. Complétez d\'abord le palier précédent ensemble.';
  }

  @override
  String get journeyCategoryDailyLife => 'VIE QUOTIDIENNE';

  @override
  String get journeyCategoryValues => 'VALEURS';

  @override
  String get journeyCategoryCommunication => 'COMMUNICATION';

  @override
  String get journeyCategoryRelationshipVision => 'VISION DU LIEN';

  @override
  String get journeyCategoryFaithAndMeaning => 'FOI & SENS';

  @override
  String get journeyCategoryFuturePlans => 'PROJETS D\'AVENIR';

  @override
  String get journeyCategoryGeneral => 'PARCOURS';

  @override
  String journeyQuestionCounter(int current, int total) {
    return 'Question $current sur $total';
  }

  @override
  String get journeyPreviousQuestionTooltip => 'Question précédente';

  @override
  String get journeyNextQuestionTooltip => 'Question suivante';

  @override
  String get journeyQuestionAnsweredBadge => 'Répondu';

  @override
  String get journeyNoteLabelOptional => 'Note personnelle (facultatif)';

  @override
  String get journeyNoteHintOptional =>
      'Ajoutez une nuance ou un exemple personnel…';

  @override
  String get journeyOpenTextLabel => 'Votre réponse';

  @override
  String get journeyOpenTextHint =>
      'Prenez un moment pour répondre avec sincérité…';

  @override
  String journeyCharactersCount(int count, int max) {
    return '$count / $max';
  }

  @override
  String get journeySubmitAnswerAction => 'Valider ma réponse';

  @override
  String get journeyAnswerSavedBanner =>
      'Votre réponse a bien été enregistrée.';

  @override
  String get journeyNextUnansweredAction => 'Question suivante';

  @override
  String get journeyMySavedAnswerTitle => 'Votre réponse enregistrée';

  @override
  String journeyWaitingPartnerTitle(String name) {
    return 'En attente de la réponse de $name…';
  }

  @override
  String journeyWaitingPartnerProgress(int answered, int total, String name) {
    return '$answered / $total questions complétées par $name';
  }

  @override
  String journeyWaitingAfterMyAllTitle(String name) {
    return 'Vous avez terminé ce palier. En attente de $name…';
  }

  @override
  String journeyPartnerFinishedPrompt(String name) {
    return '$name a terminé ce palier. À votre tour pour révéler vos réponses !';
  }

  @override
  String get journeyTierCompletedBanner =>
      'Palier complété ! Vos réponses sont prêtes à être découvertes.';

  @override
  String get journeyViewRevelationAction => 'Découvrir la révélation';

  @override
  String get journeyLoadErrorTitle => 'Impossible de charger ce parcours';

  @override
  String get journeyEmptyQuestionsTitle =>
      'Aucune question disponible pour ce palier';

  @override
  String get journeyClosedUnmatchedBanner =>
      'Ce parcours a été clôturé suite à la fin du match.';

  @override
  String get journeyClosedBlockedBanner =>
      'Ce parcours n\'est plus accessible.';

  @override
  String get journeyCompletedAllTiersBanner =>
      'Félicitations ! Vous avez complété tous les paliers de ce parcours.';

  @override
  String get journeyCategoryHumorAndFun => 'Humour & Fun';

  @override
  String get journeyCategoryScenariosAndDilemmas => 'Scénarios & Dilemmes';

  @override
  String get journeyQuestionAiBadge => 'Personnalisée par IA';

  @override
  String journeyChapterChipLabel(int chapter) {
    return 'Ch. $chapter';
  }

  @override
  String journeyChapterHeaderTitle(int chapter, String title) {
    return 'Chapitre $chapter · $title';
  }

  @override
  String get journeyDailyLimitTitle => 'Pause quotidienne atteinte';

  @override
  String journeyDailyLimitProgress(int completed, int limit) {
    return '$completed / $limit paliers complétés aujourd\'hui';
  }

  @override
  String get journeyDailyLimitBodyFallback =>
      'Vous avez atteint le rythme maximum de 2 paliers par jour. Prenez le temps d\'échanger dans le chat avant minuit UTC.';

  @override
  String journeyDailyLimitBodyWithTime(String time) {
    return 'Prochain palier disponible à $time. D\'ici là, discutez ensemble avec Oanyeh dans le chat.';
  }

  @override
  String get journeyDailyLimitChatAction => 'Continuer dans la discussion';

  @override
  String get profileSetupTitle => 'Créer votre profil';

  @override
  String get profileSetupSubtitle =>
      'Prenez un moment pour vous présenter avec authenticité.';

  @override
  String get profileEditTitle => 'Mon profil';

  @override
  String get profileEditSubtitle =>
      'Vos préférences guident des rencontres réfléchies, à votre rythme.';

  @override
  String get profileConsentsTitle => 'Consentements RGPD';

  @override
  String get profileConsentsSubtitle =>
      'Vous gardez le contrôle total sur vos données personnelles et votre option foi.';

  @override
  String get profileManageConsentsButton => 'Gérer mes consentements RGPD';

  @override
  String get profileSaveSetupButton => 'Enregistrer et découvrir';

  @override
  String get profileSaveEditButton => 'Enregistrer les modifications';

  @override
  String get profileSavedSuccessBanner => 'Votre profil a bien été enregistré.';

  @override
  String get profileLoadErrorTitle => 'Impossible de charger votre profil';

  @override
  String get profileGoToDiscoveryAction => 'Aller aux suggestions';

  @override
  String get profileSectionIdentity => 'Identité';

  @override
  String get profileDisplayNameLabel => 'Prénom ou pseudo';

  @override
  String get profileDisplayNameHint => 'Sarah';

  @override
  String get profileBioLabel => 'À propos de vous (facultatif)';

  @override
  String get profileBioHint =>
      'Ce qui compte pour vous au quotidien, vos passions, votre rythme…';

  @override
  String get profileGenderLabel => 'Je m\'identifie comme';

  @override
  String get profileSeekingGendersLabel =>
      'Je souhaite rencontrer (facultatif)';

  @override
  String get profileSeekingGendersHelper =>
      'Aucune sélection signifie que tous les profils compatibles s\'affichent.';

  @override
  String get profileGenderWoman => 'Femme';

  @override
  String get profileGenderMan => 'Homme';

  @override
  String get profileGenderNonBinary => 'Non-binaire';

  @override
  String get profileGenderPreferNotToSay => 'Je préfère ne pas répondre';

  @override
  String get profileSectionLocation => 'Localisation';

  @override
  String get profileLocationDefaultNote =>
      'Par défaut, les suggestions sont filtrées par pays. Vos coordonnées GPS ne sont jamais partagées aux autres membres.';

  @override
  String get profileCountryCodeLabel => 'Pays';

  @override
  String get profileCountryCodeHint => 'Choisir un pays';

  @override
  String get profileCountryPickerTitle => 'Choisir votre pays';

  @override
  String get profileCountrySearchHint =>
      'Rechercher un pays (ex. France, Côte d\'Ivoire…)';

  @override
  String get profileCountryEmptyResult =>
      'Aucun pays trouvé pour cette recherche.';

  @override
  String get profileCityLabel => 'Ville (facultatif)';

  @override
  String get profileCityHint => 'Choisir ou rechercher une ville';

  @override
  String get profileCityPickerTitle => 'Choisir votre ville';

  @override
  String get profileCitySearchHint =>
      'Tapez au moins 2 lettres (ex. Lyon, Abidjan…)';

  @override
  String get profileCitySearchHelper =>
      'Recherche en direct selon le pays sélectionné.';

  @override
  String get profileCityEmptyResult => 'Aucune ville trouvée dans l\'annuaire.';

  @override
  String profileCityUseCustom(String city) {
    return 'Utiliser « $city »';
  }

  @override
  String get profileCityClearAction => 'Effacer la ville';

  @override
  String get profileRadiusToggleTitle =>
      'Filtrer par rayon géographique (optionnel)';

  @override
  String get profileRadiusToggleSubtitle =>
      'Remplace le filtrage par pays par une distance maximale en km.';

  @override
  String profileSearchRadiusLabel(int km) {
    return 'Rayon de recherche : $km km';
  }

  @override
  String get profileCoordinatesTitle => 'Coordonnées GPS optionnelles';

  @override
  String get profileCoordinatesRecordedBadge =>
      'Coordonnées déjà enregistrées sur votre profil';

  @override
  String get profileLatitudeLabel => 'Latitude (-90 à 90)';

  @override
  String get profileLatitudeHint => '45.7640';

  @override
  String get profileLongitudeLabel => 'Longitude (-180 à 180)';

  @override
  String get profileLongitudeHint => '4.8357';

  @override
  String get profileSectionModeAndFaith => 'Intention de rencontre & Foi';

  @override
  String get profileRelationshipModeLabel => 'Type de lien recherché';

  @override
  String get profileModeDating => 'Rencontre sérieuse';

  @override
  String get profileModeFriendship => 'Amitié durable';

  @override
  String get profileModeBoth => 'Les deux';

  @override
  String get profileFaithLabel => 'Questions de foi (optionnel)';

  @override
  String get profileFaithWithTitle => 'Avec questions de foi';

  @override
  String get profileFaithWithSubtitle =>
      'Active les variantes spirituelles lorsqu\'un duo partage ce choix et y consent.';

  @override
  String get profileFaithWithoutTitle => 'Sans questions de foi';

  @override
  String get profileFaithWithoutSubtitle =>
      'Parcours complet sans questions spirituelles. Accès identique à toutes les fonctionnalités.';

  @override
  String get profileFaithConsentBadgeGranted =>
      'Consentement RGPD Art. 9 accordé';

  @override
  String get profileFaithConsentBadgeMissing =>
      'Consentement explicite requis pour activer cette option';

  @override
  String get profileSectionIntentions => 'Vos intentions';

  @override
  String get profileIntentionsSubtitle =>
      'Choisissez 1 à 3 intentions qui reflètent votre démarche.';

  @override
  String profileSelectionCounter(int count, int max) {
    return '$count / $max sélectionné(s)';
  }

  @override
  String get profileSectionValues => 'Vos valeurs essentielles';

  @override
  String get profileValuesSubtitle =>
      'Choisissez 1 à 5 valeurs importantes pour vous.';

  @override
  String get profileReferenceEmpty =>
      'Aucune option disponible pour le moment.';

  @override
  String get profileSectionPreferences => 'Préférences & visibilité';

  @override
  String profileAgeRangeLabel(int min, int max) {
    return 'Tranche d\'âge recherchée : $min à $max ans';
  }

  @override
  String get profileAgeRangeHelper =>
      'Réservé aux personnes majeures (18 à 99 ans).';

  @override
  String get profileDiscoverableTitle => 'Rendre mon profil visible';

  @override
  String get profileDiscoverableSubtitle =>
      'Vous apparaîtrez dans les suggestions quotidiennes (sous réserve des consentements obligatoires).';

  @override
  String get profileValidationDisplayNameRequired =>
      'Veuillez saisir votre prénom ou pseudo.';

  @override
  String get profileValidationDisplayNameTooShort =>
      'Le prénom ou pseudo doit contenir au moins 2 caractères.';

  @override
  String get profileValidationDisplayNameTooLong =>
      'Le prénom ou pseudo ne doit pas dépasser 40 caractères.';

  @override
  String get profileValidationBioTooLong =>
      'La bio ne doit pas dépasser 500 caractères.';

  @override
  String get profileValidationCityTooLong =>
      'La ville ne doit pas dépasser 80 caractères.';

  @override
  String get profileValidationCountryInvalid =>
      'Saisissez un code pays valide à 2 lettres (ex. FR, BE, CH).';

  @override
  String get profileValidationCoordinatesPair =>
      'Renseignez à la fois la latitude et la longitude, ou laissez les deux vides.';

  @override
  String get profileValidationLatitudeInvalid =>
      'La latitude doit être comprise entre -90 et 90.';

  @override
  String get profileValidationLongitudeInvalid =>
      'La longitude doit être comprise entre -180 et 180.';

  @override
  String get profileValidationIntentionsRequired =>
      'Sélectionnez entre 1 et 3 intentions.';

  @override
  String get profileValidationValuesRequired =>
      'Sélectionnez entre 1 et 5 valeurs.';

  @override
  String get profileValidationAgeRangeInvalid =>
      'La tranche d\'âge doit être comprise entre 18 et 99 ans.';

  @override
  String get profileFaithModalTitle =>
      'Consentement explicite — Questions de foi';

  @override
  String get profileFaithModalBody =>
      'L\'option « Avec questions de foi » implique le traitement de données sensibles relatives à vos convictions spirituelles (RGPD Art. 9). Ce choix est strictement facultatif : vous pouvez le refuser ou le révoquer à tout moment tout en conservant un accès complet à OANYEH en mode sans foi.';

  @override
  String profileFaithModalVersion(String version) {
    return 'Politique v. $version • Finalité : questions de foi et valeurs (RGPD Art. 9)';
  }

  @override
  String get profileFaithModalAccept => 'J\'accepte et j\'active l\'option foi';

  @override
  String get profileFaithModalDecline => 'Rester sans foi';

  @override
  String get profileFaithRevokeTitle => 'Révoquer le consentement foi ?';

  @override
  String get profileFaithRevokeBody =>
      'Si vous révoquez ce consentement, votre profil passera automatiquement en mode « Sans questions de foi ». Vous conservez l\'accès complet à toutes les suggestions, matchs, parcours et discussions.';

  @override
  String get profileFaithRevokeConfirm => 'Révoquer et passer sans foi';

  @override
  String get profileConsentFaithGrantedBanner =>
      'Votre consentement pour les questions de foi a été enregistré.';

  @override
  String get profileConsentFaithRevokedBanner =>
      'Consentement révoqué : votre profil est repassé en mode sans foi. Votre accès reste total à l\'ensemble de OANYEH.';

  @override
  String get profileConsentUpdatedBanner =>
      'Votre choix de consentement a bien été mis à jour.';

  @override
  String get profileConsentStatusGranted => 'Accordé';

  @override
  String get profileConsentStatusRevoked => 'Révoqué';

  @override
  String get profileConsentStatusUnset => 'Non accordé';

  @override
  String get profileConsentMandatoryBadge =>
      'Obligatoire pour l\'accès au service';

  @override
  String profileConsentPolicyVersionLabel(String version) {
    return 'Version $version';
  }

  @override
  String profileConsentGrantedAtLabel(String date) {
    return 'Accordé le $date';
  }

  @override
  String profileConsentRevokedAtLabel(String date) {
    return 'Révoqué le $date';
  }

  @override
  String get profileConsentGrantAction => 'Accorder';

  @override
  String get profileConsentRevokeAction => 'Révoquer';

  @override
  String get profileConsentTermsTitle => 'Conditions Générales d\'Utilisation';

  @override
  String get profileConsentTermsDesc =>
      'Cadre d\'utilisation bienveillant et respectueux de la communauté OANYEH.';

  @override
  String get profileConsentPrivacyTitle => 'Politique de Confidentialité';

  @override
  String get profileConsentPrivacyDesc =>
      'Traitement de vos données personnelles de compte et de profil conformément au RGPD.';

  @override
  String get profileConsentAgeTitle => 'Déclaration de majorité (18+)';

  @override
  String get profileConsentAgeDesc =>
      'Confirmation que vous êtes âgé(e) de 18 ans ou plus.';

  @override
  String get profileConsentFaithTitle =>
      'Données sensibles — Foi et valeurs (Art. 9 RGPD)';

  @override
  String get profileConsentFaithDesc =>
      'Autorise l\'affichage des variantes spirituelles lorsque les deux participants partagent ce choix. Révocable sans aucune perte d\'accès.';

  @override
  String get profileConsentAiTitle => 'Synthèse thématique par IA';

  @override
  String get profileConsentAiDesc =>
      'Autorise la génération de résumés non moralisateurs à la fin de chaque palier (données anonymisées, sinon mode heuristique local).';

  @override
  String get profilePhotoSectionTitle => 'Photo de profil';

  @override
  String get profilePhotoHint =>
      'Affichée floutée au début pour préserver l\'intimité avant l\'image, puis révélée progressivement jusqu\'au palier 5.';

  @override
  String get profilePhotoPickAction => 'Choisir une photo';

  @override
  String get profilePhotoChangeAction => 'Changer la photo';

  @override
  String get profilePhotoDeleteAction => 'Supprimer';

  @override
  String get profilePhotoUploadedBanner => 'Photo de profil mise à jour.';

  @override
  String get revelationScreenEyebrow => 'VOS RÉPONSES SONT RÉVÉLÉES';

  @override
  String revelationTierLabel(int tierNumber, int totalTiers) {
    return 'Palier $tierNumber sur $totalTiers';
  }

  @override
  String revelationQuestionCounter(int current, int total) {
    return 'Question $current sur $total';
  }

  @override
  String get revelationMySelfFallbackName => 'Vous';

  @override
  String get revelationPartnerFallbackName => 'Partenaire';

  @override
  String get revelationEmptyAnswerFallback => 'Réponse enregistrée';

  @override
  String revelationQuotedAnswer(String text) {
    return '« $text »';
  }

  @override
  String get revelationCardBackHint => 'Touchez pour retourner';

  @override
  String get revelationConvergenceRingLabel =>
      'Indice thématique de points communs';

  @override
  String revelationConvergencePercentage(int percentage) {
    return '$percentage%';
  }

  @override
  String get revelationSummaryDefaultHeadline => 'Beaucoup en commun';

  @override
  String get revelationSummarySharedPointsTitle => 'Points communs observés';

  @override
  String get revelationTopicsToExploreTitle => 'À EXPLORER ENSEMBLE';

  @override
  String get revelationIcebreakersTitle => 'Amorces de conversation';

  @override
  String get revelationSummaryPendingTitle =>
      'Synthèse en cours de préparation…';

  @override
  String get revelationSummaryPendingBody =>
      'Nous mettons en lumière vos points communs et pistes d\'échange, sans aucun jugement.';

  @override
  String get revelationSummaryRefreshAction => 'Actualiser';

  @override
  String get revelationSummaryFailedTitle =>
      'Synthèse momentanément indisponible';

  @override
  String get revelationSummaryFailedBody =>
      'Vos réponses révélées restent consultables ci-dessus. Vous pouvez actualiser pour réessayer.';

  @override
  String revelationNextTierAction(int tierNumber) {
    return 'Passer au palier $tierNumber';
  }

  @override
  String get revelationNextTierGenericAction => 'Passer au palier suivant';

  @override
  String get revelationNextTierLockedHint =>
      'Le palier suivant sera accessible dès que le déblocage à deux sera confirmé.';

  @override
  String get revelationJourneyCompletedTitle => 'Parcours terminé ensemble';

  @override
  String revelationJourneyCompletedBody(int totalTiers) {
    return 'Félicitations ! Vous avez complété et révélé les $totalTiers paliers de ce parcours.';
  }

  @override
  String get revelationBackToJourneyAction => 'Revoir le parcours';

  @override
  String get revelationNotRevealedTitle => 'Révélation encore verrouillée';

  @override
  String get revelationNotRevealedBody =>
      'Les réponses seront révélées dès que vous aurez tous les deux complété ce palier.';

  @override
  String get revelationBackToCurrentTierAction => 'Retour au palier en cours';

  @override
  String get revelationLoadErrorTitle => 'Impossible de charger la révélation';

  @override
  String get revelationClosedBanner =>
      'Ce parcours a été clôturé. Les réponses déjà révélées restent consultables en lecture seule.';

  @override
  String get revelationEmptyItemsMessage =>
      'Aucune réponse révélée à afficher pour ce palier.';

  @override
  String get revelationCategoryDailyLife => 'VIE QUOTIDIENNE';

  @override
  String get revelationCategoryValues => 'VALEURS';

  @override
  String get revelationCategoryCommunication => 'COMMUNICATION';

  @override
  String get revelationCategoryRelationshipVision => 'VISION DU LIEN';

  @override
  String get revelationCategoryFaithAndMeaning => 'FOI & SENS';

  @override
  String get revelationCategoryFuturePlans => 'PROJETS D\'AVENIR';

  @override
  String get revelationCategoryGeneral => 'PARCOURS';

  @override
  String get revelationOpenChatAction => 'Échanger avec Oanyeh dans le chat';

  @override
  String get safetyHubTitle => 'Sécurité & RGPD';

  @override
  String get safetyHubSubtitle =>
      'Protégez votre espace d\'échange, gérez vos blocages et exercez vos droits sur vos données personnelles.';

  @override
  String get safetyHubReportTitle => 'Signaler un comportement';

  @override
  String get safetyHubReportSubtitle =>
      'Signalez un profil, un message ou une réponse révélée avec possibilité de bloquer immédiatement.';

  @override
  String get safetyHubReportAction => 'Ouvrir le formulaire';

  @override
  String get safetyHubBlockedTitle => 'Utilisateurs bloqués';

  @override
  String get safetyHubBlockedSubtitle =>
      'Consultez la liste des personnes bloquées et levez un blocage si vous le souhaitez.';

  @override
  String get safetyHubBlockedAction => 'Gérer les blocages';

  @override
  String get safetyHubConsentsTitle => 'Mes consentements RGPD';

  @override
  String get safetyHubConsentsSubtitle =>
      'Activez ou révoquez vos consentements optionnels à tout moment.';

  @override
  String get safetyHubConsentsAction => 'Voir mes consentements';

  @override
  String get safetyHubDangerTitle => 'Suppression définitive du compte';

  @override
  String get safetyHubDangerSubtitle =>
      'Exercez votre droit à l\'effacement : vos données personnelles sont anonymisées et vos accès révoqués immédiatement.';

  @override
  String get safetyHubDangerAction => 'Supprimer mon compte';

  @override
  String get safetyExportTitle => 'Export de mes données (RGPD)';

  @override
  String get safetyExportSubtitle =>
      'Téléchargez ou copiez une archive JSON contenant uniquement vos propres données personnelles.';

  @override
  String get safetyExportR1Notice =>
      'Confidentialité R1 : cet export inclut exclusivement votre compte, votre profil, vos consentements, vos réponses et vos messages envoyés. Aucune réponse d\'un partenaire n\'y figure.';

  @override
  String get safetyExportButton => 'Exporter mes données (JSON)';

  @override
  String get safetyExportRefreshButton => 'Actualiser l\'export JSON';

  @override
  String get safetyExportCopyButton => 'Copier le JSON';

  @override
  String get safetyExportCopiedBanner =>
      'L\'archive JSON a été copiée dans le presse-papiers.';

  @override
  String get safetyExportGeneratedBanner =>
      'Votre archive RGPD a été générée localement.';

  @override
  String safetyExportGeneratedAt(String date) {
    return 'Généré le $date';
  }

  @override
  String safetyExportSummaryAccount(String email) {
    return 'Compte : $email';
  }

  @override
  String safetyExportSummaryProfile(String displayName) {
    return 'Profil : $displayName';
  }

  @override
  String get safetyExportSummaryNoProfile => 'Profil : non renseigné';

  @override
  String safetyExportSummaryConsents(int count) {
    return '$count consentement(s)';
  }

  @override
  String safetyExportSummaryOwnAnswers(int count) {
    return '$count réponse(s) personnelle(s)';
  }

  @override
  String safetyExportSummaryOwnMessages(int count) {
    return '$count message(s) envoyé(s)';
  }

  @override
  String get safetyExportJsonPreviewLabel => 'Aperçu JSON local';

  @override
  String get safetyBlockedTitle => 'Utilisateurs bloqués';

  @override
  String get safetyBlockedSubtitle =>
      'Un blocage ferme immédiatement tout match, parcours et conversation partagés.';

  @override
  String get safetyBlockedLoadErrorTitle =>
      'Impossible de charger la liste des blocages';

  @override
  String get safetyBlockedEmptyTitle => 'Aucun utilisateur bloqué';

  @override
  String get safetyBlockedEmptyBody =>
      'Vous n\'avez bloqué personne pour le moment. Si une interaction vous met mal à l\'aise, vous pouvez bloquer ou signaler un profil à tout moment.';

  @override
  String safetyBlockedSinceLabel(String date) {
    return 'Bloqué le $date';
  }

  @override
  String get safetyBlockedUnblockAction => 'Débloquer';

  @override
  String safetyBlockedUnblockDialogTitle(String name) {
    return 'Débloquer $name ?';
  }

  @override
  String get safetyBlockedUnblockDialogBody =>
      'Lever ce blocage autorise de futures suggestions mutuelles, mais ne réactive pas automatiquement les anciens matchs, parcours ou discussions.';

  @override
  String get safetyBlockedUnblockedBanner => 'Le blocage a été levé.';

  @override
  String get safetyReportTitle => 'Signaler un utilisateur';

  @override
  String get safetyReportSubtitle =>
      'Notre équipe de modération examine chaque signalement avec attention.';

  @override
  String get safetyReportTargetSection => 'Personne et contexte concernés';

  @override
  String safetyReportTargetPrefilledLabel(String name) {
    return 'Signalement ciblé : $name';
  }

  @override
  String get safetyReportUserIdLabel => 'Identifiant de la personne (UUID)';

  @override
  String get safetyReportUserIdHint => '11111111-1111-4111-8111-111111111111';

  @override
  String get safetyReportContextTypeLabel => 'Contexte du signalement';

  @override
  String get safetyReportContextProfile => 'Profil';

  @override
  String get safetyReportContextChatMessage => 'Message';

  @override
  String get safetyReportContextJourneyAnswer => 'Réponse révélée';

  @override
  String get safetyReportContextIdLabel =>
      'Identifiant du message ou de la réponse (facultatif)';

  @override
  String get safetyReportContextIdHint => 'UUID du contenu concerné';

  @override
  String get safetyReportReasonSection => 'Motif du signalement';

  @override
  String get safetyReportReasonHarassment =>
      'Harcèlement ou pression insistante';

  @override
  String get safetyReportReasonInappropriate =>
      'Contenu inapproprié ou déplacé';

  @override
  String get safetyReportReasonUnderage =>
      'Suspicion de personne mineure (-18 ans)';

  @override
  String get safetyReportReasonSpam => 'Spam, démarchage ou arnaque';

  @override
  String get safetyReportReasonHateSpeech =>
      'Propos haineux ou discriminatoires';

  @override
  String get safetyReportReasonOther => 'Autre motif';

  @override
  String get safetyReportDetailsSection => 'Précisions complémentaires';

  @override
  String get safetyReportDetailsLabel => 'Détails (facultatif)';

  @override
  String get safetyReportDetailsHint =>
      'Décrivez brièvement les faits observés (1 000 caractères max)…';

  @override
  String get safetyReportAlsoBlockTitle => 'Bloquer également cette personne';

  @override
  String get safetyReportAlsoBlockSubtitle =>
      'Ferme immédiatement tout match, parcours et conversation partagés.';

  @override
  String get safetyReportSubmitButton => 'Envoyer le signalement';

  @override
  String get safetyReportSuccessTitle => 'Signalement enregistré';

  @override
  String safetyReportSuccessBody(String reportId, String status) {
    return 'Référence : $reportId • Statut : $status';
  }

  @override
  String get safetyReportSuccessBlockedNote =>
      'Cette personne a également été bloquée.';

  @override
  String get safetyReportStatusOpen => 'Ouvert';

  @override
  String get safetyReportStatusInReview => 'En cours d\'examen';

  @override
  String get safetyReportStatusResolved => 'Traité';

  @override
  String get safetyReportStatusDismissed => 'Classé sans suite';

  @override
  String get safetyValidationUserIdRequired =>
      'Veuillez renseigner l\'identifiant de l\'utilisateur à signaler.';

  @override
  String get safetyValidationUserIdInvalid =>
      'L\'identifiant utilisateur doit être un UUID valide.';

  @override
  String get safetyValidationContextIdInvalid =>
      'L\'identifiant du contexte doit être un UUID valide.';

  @override
  String get safetyValidationDetailsTooLong =>
      'Les précisions ne doivent pas dépasser 1 000 caractères.';

  @override
  String get safetyDeleteTitle => 'Supprimer mon compte';

  @override
  String get safetyDeleteWarningTitle => 'Action irréversible (RGPD Art. 17)';

  @override
  String get safetyDeleteWarningBody =>
      'La suppression anonymise immédiatement votre compte et votre profil, supprime vos consentements et révoque toutes vos sessions actives. Vos matchs, parcours et conversations en cours seront clôturés.';

  @override
  String get safetyDeleteConfirmSection => 'Double confirmation requise';

  @override
  String get safetyDeletePasswordLabel => 'Mot de passe actuel';

  @override
  String get safetyDeletePasswordHint => 'Saisissez votre mot de passe';

  @override
  String get safetyDeleteShowPassword => 'Afficher le mot de passe';

  @override
  String get safetyDeleteHidePassword => 'Masquer le mot de passe';

  @override
  String get safetyDeleteKeywordLabel => 'Tapez SUPPRIMER pour confirmer';

  @override
  String get safetyDeleteKeywordHint => 'SUPPRIMER';

  @override
  String get safetyDeleteKeywordHelper =>
      'Saisissez exactement le mot SUPPRIMER en majuscules.';

  @override
  String get safetyDeleteSubmitButton => 'Supprimer définitivement mon compte';

  @override
  String get safetyDeleteValidationPasswordRequired =>
      'Veuillez saisir votre mot de passe actuel.';

  @override
  String get safetyDeleteValidationKeywordMismatch =>
      'Veuillez saisir exactement « SUPPRIMER » pour confirmer.';

  @override
  String get safetyDeleteWrongPasswordError =>
      'Mot de passe incorrect. Vérifiez votre saisie et réessayez.';

  @override
  String get safetyDeleteSuccessBanner =>
      'Votre compte a été supprimé et votre session locale a été purgée.';
}
