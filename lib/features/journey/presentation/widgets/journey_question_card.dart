import 'package:flutter/material.dart';

import '../../../../core/theme/oanyeh_colors.dart';
import '../../../../core/widgets/oanyeh_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/journey_entities.dart';
import '../../domain/entities/journey_enums.dart';
import '../../domain/entities/journey_policy.dart';
import 'question_option_tile.dart';

/// Displays the current question in an elegant Serif card with ruby options,
/// optional/required note field according to `questionType`, question stepper,
/// and answer submission CTA.
class JourneyQuestionCard extends StatefulWidget {
  const JourneyQuestionCard({
    required this.question,
    required this.questionIndex,
    required this.totalQuestions,
    required this.allQuestions,
    required this.tierStatus,
    required this.isJourneyClosed,
    required this.selectedOptionKey,
    required this.noteDraft,
    required this.canSubmit,
    required this.isSubmitting,
    required this.hasNextUnanswered,
    required this.onSelectOption,
    required this.onNoteChanged,
    required this.onSubmit,
    required this.onSelectQuestionIndex,
    required this.onPreviousQuestion,
    required this.onNextQuestion,
    required this.onNextUnanswered,
    super.key,
  });

  final TierQuestion question;
  final int questionIndex;
  final int totalQuestions;
  final List<TierQuestion> allQuestions;
  final TierStatus tierStatus;
  final bool isJourneyClosed;
  final String? selectedOptionKey;
  final String noteDraft;
  final bool canSubmit;
  final bool isSubmitting;
  final bool hasNextUnanswered;
  final ValueChanged<String> onSelectOption;
  final ValueChanged<String> onNoteChanged;
  final VoidCallback onSubmit;
  final ValueChanged<int> onSelectQuestionIndex;
  final VoidCallback onPreviousQuestion;
  final VoidCallback onNextQuestion;
  final VoidCallback onNextUnanswered;

  static const Key noteFieldKey = Key('journey_question_note_field');
  static const Key submitButtonKey = Key('journey_submit_answer_button');
  static const Key previousQuestionKey = Key('journey_previous_question_button');
  static const Key nextQuestionKey = Key('journey_next_question_button');
  static const Key nextUnansweredButtonKey = Key('journey_next_unanswered_button');

  static Key optionKey(String optionKey) => Key('journey_option_$optionKey');

  @override
  State<JourneyQuestionCard> createState() => _JourneyQuestionCardState();
}

class _JourneyQuestionCardState extends State<JourneyQuestionCard> {
  late final TextEditingController _noteController;

  @override
  void initState() {
    super.initState();
    _noteController = TextEditingController(text: widget.noteDraft);
  }

  @override
  void didUpdateWidget(covariant JourneyQuestionCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_noteController.text != widget.noteDraft) {
      _noteController.value = TextEditingValue(
        text: widget.noteDraft,
        selection: TextSelection.collapsed(offset: widget.noteDraft.length),
      );
    }
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  String _categoryLabel(AppLocalizations l10n, QuestionCategory category) {
    return switch (category) {
      QuestionCategory.dailyLife => l10n.journeyCategoryDailyLife,
      QuestionCategory.coreValues => l10n.journeyCategoryValues,
      QuestionCategory.communication => l10n.journeyCategoryCommunication,
      QuestionCategory.relationshipVision =>
        l10n.journeyCategoryRelationshipVision,
      QuestionCategory.faithAndMeaning => l10n.journeyCategoryFaithAndMeaning,
      QuestionCategory.futurePlans => l10n.journeyCategoryFuturePlans,
      QuestionCategory.humorAndFun => l10n.journeyCategoryHumorAndFun,
      QuestionCategory.scenariosAndDilemmas =>
        l10n.journeyCategoryScenariosAndDilemmas,
      QuestionCategory.unknown => l10n.journeyCategoryGeneral,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final question = widget.question;
    final isEditable = !question.isAnsweredByMe &&
        widget.tierStatus == TierStatus.inProgress &&
        !widget.isJourneyClosed;

    final effectiveSelectedKey =
        question.myAnswer?.selectedOptionKey ?? widget.selectedOptionKey;
    final showNoteField =
        JourneyPolicy.shouldShowNoteField(question.questionType);
    final isOpenText =
        question.questionType == JourneyQuestionType.openText;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Wrap(
                spacing: 8,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: <Widget>[
                  Text(
                    _categoryLabel(l10n, question.category),
                    style: theme.textTheme.labelMedium?.copyWith(
                      color: OanyehColors.bordeaux,
                      letterSpacing: 1.4,
                    ),
                  ),
                  if (question.isAiGenerated)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: OanyehColors.orDoux.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          const Icon(
                            Icons.auto_awesome_rounded,
                            size: 12,
                            color: OanyehColors.bordeaux,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            l10n.journeyQuestionAiBadge,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: OanyehColors.nuit,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            if (question.isAnsweredByMe)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: OanyehColors.bordeaux.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    const Icon(
                      Icons.check_circle_outline_rounded,
                      size: 14,
                      color: OanyehColors.bordeaux,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      l10n.journeyQuestionAnsweredBadge,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: OanyehColors.bordeaux,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
        const SizedBox(height: 10),
        Text(
          question.promptText,
          style: theme.textTheme.headlineLarge?.copyWith(
            color: OanyehColors.nuit,
            height: 1.24,
          ),
        ),
        if (question.helperText != null &&
            question.helperText!.trim().isNotEmpty) ...<Widget>[
          const SizedBox(height: 8),
          Text(
            question.helperText!,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: OanyehColors.nuit.withValues(alpha: 0.72),
            ),
          ),
        ],
        const SizedBox(height: 14),
        _QuestionStepperBar(
          currentIndex: widget.questionIndex,
          totalQuestions: widget.totalQuestions,
          questions: widget.allQuestions,
          onSelectIndex: widget.onSelectQuestionIndex,
          onPrevious:
              widget.questionIndex > 0 ? widget.onPreviousQuestion : null,
          onNext: widget.questionIndex + 1 < widget.totalQuestions
              ? widget.onNextQuestion
              : null,
        ),
        const SizedBox(height: 16),
        if (JourneyPolicy.requiresOptionSelection(question.questionType))
          ...question.options.map((QuestionOption option) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: QuestionOptionTile(
                key: JourneyQuestionCard.optionKey(option.optionKey),
                label: option.label,
                isSelected: effectiveSelectedKey == option.optionKey,
                isEnabled: isEditable && !widget.isSubmitting,
                onTap: isEditable
                    ? () => widget.onSelectOption(option.optionKey)
                    : null,
              ),
            );
          }),
        if (showNoteField) ...<Widget>[
          if (JourneyPolicy.requiresOptionSelection(question.questionType))
            const SizedBox(height: 6),
          if (question.isAnsweredByMe &&
              question.myAnswer?.textResponse != null &&
              question.myAnswer!.textResponse!.trim().isNotEmpty)
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: OanyehColors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: OanyehColors.rose),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    l10n.journeyMySavedAnswerTitle,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: OanyehColors.bordeaux,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    question.myAnswer!.textResponse!,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: OanyehColors.nuit,
                    ),
                  ),
                ],
              ),
            )
          else if (isEditable) ...<Widget>[
            TextField(
              key: JourneyQuestionCard.noteFieldKey,
              controller: _noteController,
              enabled: !widget.isSubmitting,
              maxLines: isOpenText ? 4 : 3,
              maxLength: JourneyPolicy.maxTextResponseLength,
              onChanged: widget.onNoteChanged,
              decoration: InputDecoration(
                labelText: isOpenText
                    ? l10n.journeyOpenTextLabel
                    : l10n.journeyNoteLabelOptional,
                hintText: isOpenText
                    ? l10n.journeyOpenTextHint
                    : l10n.journeyNoteHintOptional,
                counterText: l10n.journeyCharactersCount(
                  widget.noteDraft.length,
                  JourneyPolicy.maxTextResponseLength,
                ),
              ),
            ),
          ],
        ],
        const SizedBox(height: 16),
        if (isEditable)
          OanyehButton(
            key: JourneyQuestionCard.submitButtonKey,
            label: l10n.journeySubmitAnswerAction,
            isLoading: widget.isSubmitting,
            onPressed: widget.canSubmit ? widget.onSubmit : null,
          )
        else if (question.isAnsweredByMe && widget.hasNextUnanswered)
          OutlinedButton(
            key: JourneyQuestionCard.nextUnansweredButtonKey,
            onPressed: widget.onNextUnanswered,
            child: Text(l10n.journeyNextUnansweredAction),
          ),
      ],
    );
  }
}

class _QuestionStepperBar extends StatelessWidget {
  const _QuestionStepperBar({
    required this.currentIndex,
    required this.totalQuestions,
    required this.questions,
    required this.onSelectIndex,
    this.onPrevious,
    this.onNext,
  });

  final int currentIndex;
  final int totalQuestions;
  final List<TierQuestion> questions;
  final ValueChanged<int> onSelectIndex;
  final VoidCallback? onPrevious;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);

    return Row(
      children: <Widget>[
        Text(
          l10n.journeyQuestionCounter(currentIndex + 1, totalQuestions),
          style: theme.textTheme.bodySmall?.copyWith(
            color: OanyehColors.nuit.withValues(alpha: 0.72),
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Row(
            children: List<Widget>.generate(questions.length, (int idx) {
              final isCurrent = idx == currentIndex;
              final isAnswered = questions[idx].isAnsweredByMe;
              return GestureDetector(
                onTap: () => onSelectIndex(idx),
                child: Container(
                  width: isCurrent ? 18 : 8,
                  height: 8,
                  margin: const EdgeInsets.only(right: 5),
                  decoration: BoxDecoration(
                    color: isCurrent
                        ? OanyehColors.rubis
                        : (isAnswered
                            ? OanyehColors.bordeaux.withValues(alpha: 0.55)
                            : OanyehColors.rose),
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              );
            }),
          ),
        ),
        IconButton(
          key: JourneyQuestionCard.previousQuestionKey,
          tooltip: l10n.journeyPreviousQuestionTooltip,
          visualDensity: VisualDensity.compact,
          onPressed: onPrevious,
          icon: const Icon(Icons.chevron_left_rounded),
        ),
        IconButton(
          key: JourneyQuestionCard.nextQuestionKey,
          tooltip: l10n.journeyNextQuestionTooltip,
          visualDensity: VisualDensity.compact,
          onPressed: onNext,
          icon: const Icon(Icons.chevron_right_rounded),
        ),
      ],
    );
  }
}
