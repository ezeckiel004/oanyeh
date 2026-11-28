/// Initial relationship intent chosen on the welcome screen.
enum InitialRelationshipChoice {
  seriousDating('DATING'),
  lastingFriendship('FRIENDSHIP');

  const InitialRelationshipChoice(this.apiModeName);

  /// Wire name aligned with OpenAPI `RelationshipMode`.
  final String apiModeName;
}

/// Initial mode and optional faith preference selected during onboarding.
class AuthOnboardingSelection {
  const AuthOnboardingSelection({
    this.relationshipChoice = InitialRelationshipChoice.seriousDating,
    this.faithQuestionsEnabled = false,
  });

  final InitialRelationshipChoice relationshipChoice;
  final bool faithQuestionsEnabled;

  String get relationshipModeName => relationshipChoice.apiModeName;

  String get faithPreferenceName =>
      faithQuestionsEnabled ? 'WITH_FAITH' : 'WITHOUT_FAITH';

  AuthOnboardingSelection copyWith({
    InitialRelationshipChoice? relationshipChoice,
    bool? faithQuestionsEnabled,
  }) {
    return AuthOnboardingSelection(
      relationshipChoice: relationshipChoice ?? this.relationshipChoice,
      faithQuestionsEnabled:
          faithQuestionsEnabled ?? this.faithQuestionsEnabled,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is AuthOnboardingSelection &&
            other.relationshipChoice == relationshipChoice &&
            other.faithQuestionsEnabled == faithQuestionsEnabled;
  }

  @override
  int get hashCode =>
      Object.hash(relationshipChoice, faithQuestionsEnabled);
}
