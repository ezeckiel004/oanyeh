/// Domain policy enforcing the 18+ minimum age rule (R4) against UTC dates.
abstract final class AgePolicy {
  static const int minimumAgeYears = 18;

  /// Computes exact calendar age in years relative to [nowUtc] (defaults to UTC now).
  static int calculateAgeUtc(DateTime birthDate, {DateTime? nowUtc}) {
    final reference = (nowUtc ?? DateTime.now().toUtc()).toUtc();
    var age = reference.year - birthDate.year;
    if (reference.month < birthDate.month ||
        (reference.month == birthDate.month &&
            reference.day < birthDate.day)) {
      age--;
    }
    return age;
  }

  /// Returns `true` if [birthDate] represents at least 18 full years in UTC.
  static bool isAdult(DateTime birthDate, {DateTime? nowUtc}) {
    return calculateAgeUtc(birthDate, nowUtc: nowUtc) >= minimumAgeYears;
  }

  /// Formats a calendar date as `DD/MM/YYYY` for French UI inputs.
  static String formatDisplayDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString().padLeft(4, '0');
    return '$day/$month/$year';
  }

  /// Formats a calendar date as `YYYY-MM-DD`.
  static String formatIsoCalendarDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year.toString().padLeft(4, '0');
    return '$year-$month-$day';
  }

  /// Parses strict `DD/MM/YYYY` or `YYYY-MM-DD` user input into a calendar [DateTime].
  /// Returns `null` if format or calendar date (e.g. 31/02/2000) is invalid.
  static DateTime? parseCalendarDateInput(String raw) {
    final trimmed = raw.trim();
    if (trimmed.isEmpty) {
      return null;
    }

    int? year;
    int? month;
    int? day;

    final slashMatch = RegExp(r'^(\d{2})/(\d{2})/(\d{4})$').firstMatch(trimmed);
    if (slashMatch != null) {
      day = int.tryParse(slashMatch.group(1)!);
      month = int.tryParse(slashMatch.group(2)!);
      year = int.tryParse(slashMatch.group(3)!);
    } else {
      final isoMatch = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(trimmed);
      if (isoMatch != null) {
        year = int.tryParse(isoMatch.group(1)!);
        month = int.tryParse(isoMatch.group(2)!);
        day = int.tryParse(isoMatch.group(3)!);
      }
    }

    if (year == null || month == null || day == null) {
      return null;
    }
    if (year < 1900 || month < 1 || month > 12 || day < 1 || day > 31) {
      return null;
    }

    final candidate = DateTime.utc(year, month, day);
    if (candidate.year != year ||
        candidate.month != month ||
        candidate.day != day) {
      return null;
    }
    return candidate;
  }
}
