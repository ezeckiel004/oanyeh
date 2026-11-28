/// Confirmation payload required to permanently delete and anonymize an account.
class DeleteAccountInput {
  const DeleteAccountInput({
    required this.currentPassword,
    required this.confirmationText,
  });

  final String currentPassword;
  final String confirmationText;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is DeleteAccountInput &&
            other.currentPassword == currentPassword &&
            other.confirmationText == confirmationText;
  }

  @override
  int get hashCode => Object.hash(currentPassword, confirmationText);
}
