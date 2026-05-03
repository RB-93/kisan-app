import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:kisan_lite/constants.dart';

class QuestionnaireWidget extends StatefulWidget {
  const QuestionnaireWidget({
    super.key,
    required this.questions,
    required this.answers,
    required this.validated,
    required this.registeredClicked,
  });

  final List<Question> questions;

  final ValueChanged<List<Answer>> answers;

  final ValueChanged<bool> validated;

  final bool registeredClicked;

  @override
  State<QuestionnaireWidget> createState() => _QuestionnaireWidgetState();
}

class _QuestionnaireWidgetState extends State<QuestionnaireWidget> {
  // bool registeredClicked = false;

  Color textColor = const Color(0xff5d5b5b);

  List<SelectedQuestion> selectedQuestions = [];

  List<int> requiredQues = [];

  List<Answer> get myAnswers {
    List<Answer> answers = [];

    for (final selectedQuestion in selectedQuestions) {
      List<int> optionIds = [];

      for (final option in selectedQuestion.selectedOptions) {
        optionIds.add(option.optionId);
      }

      answers.add(
        Answer(
          questionId: selectedQuestion.question.questionId,
          asnwerIds: optionIds,
        ),
      );
    }

    return answers;
  }

  @override
  void initState() {
    super.initState();
    initAnsObj();
  }

  void initAnsObj() {
    for (final q in widget.questions) {
      selectedQuestions.add(SelectedQuestion(
        question: q,
        selectedOptions: {},
      ));

      if (q.isRequired) {
        requiredQues.add(q.questionId);
      }
    }

    widget.answers(myAnswers);

    updateValidation();
  }

  void updateValidation() {
    bool validated = true;

    for (final answer in selectedQuestions) {
      if (requiredQues.contains(answer.question.questionId)) {
        if (answer.selectedOptions.isEmpty) {
          validated = false;
        }
      }
    }

    widget.validated(validated);
  }

  @override
  Widget build(BuildContext context) {
    return questionsBuilder();
  }

  Widget questionsBuilder() {
    List<Widget> questionWIdgetList = [];
    for (int i = 0; i < selectedQuestions.length; i++) {
      final q = selectedQuestions[i];
      switch (q.question.answerType) {
        case AnswerType.single:
          {
            int? selected;

            if (q.selectedOptions.isNotEmpty) {
              selected = q.selectedOptions.first.optionId;
            }

            questionWIdgetList.add(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  questionTitle(
                    index: '${i + 1}',
                    title: q.question.questionText,
                    isRequired: q.question.isRequired,
                    highlight: q.question.isRequired &&
                        widget.registeredClicked &&
                        q.selectedOptions.isEmpty,
                  ),
                  const Gap(defaultPadding / 2),
                  radioOptionsBuilder(
                    options: q.question.options,
                    selected: selected,
                    isRequired: q.question.isRequired,
                    onTap: (val) {
                      setState(() {
                        selectedQuestions[i] = SelectedQuestion(
                          question: q.question,
                          selectedOptions: {
                            q.question.options[q.question.options.indexWhere(
                                (element) => element.optionId == val)]
                          },
                        );
                      });

                      widget.answers(myAnswers);
                      updateValidation();
                    },
                  ),
                ],
              ),
            );
          }
          break;
        case AnswerType.multiple:
          {
            questionWIdgetList.add(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  questionTitle(
                    index: '${i + 1}',
                    title: q.question.questionText,
                    isRequired: q.question.isRequired,
                    highlight: q.question.isRequired &&
                        widget.registeredClicked &&
                        q.selectedOptions.isEmpty,
                  ),
                  const Gap(defaultPadding / 2),
                  checkBoxesBuilder(
                    options: q.question.options,
                    selected: q.selectedOptions,
                    isRequired: q.question.isRequired,
                    onTap: (val) {
                      setState(() {
                        selectedQuestions[i] = SelectedQuestion(
                          question: q.question,
                          selectedOptions: q.selectedOptions,
                        );
                      });
                      widget.answers(myAnswers);
                      updateValidation();
                    },
                  ),
                ],
              ),
            );
          }
          break;
      }
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: questionWIdgetList.map((e) => e).toList(),
    );
  }

  Widget radioOptionsBuilder({
    required List<Option> options,
    required int? selected,
    required ValueChanged<int> onTap,
    required bool isRequired,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: defaultPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: options
            .map(
              (option) => RadioGroup<int>(
                groupValue: option.optionId,
                onChanged: (val) {
                    if (val == null) {
                      return;
                    }
                    onTap(val);
                  },
                child: RadioListTile<int>(
                  value: option.optionId,
                  dense: true,
                  visualDensity: const VisualDensity(
                    horizontal: VisualDensity.minimumDensity,
                    vertical: VisualDensity.minimumDensity,
                  ),
                  title: Text(
                    option.optionText,
                    style:
                        widget.registeredClicked && isRequired && selected == null
                            ? const TextStyle(
                                color: red,
                              )
                            : TextStyle(
                                color: textColor,
                              ),
                  ),
                ),
              ),
            )
            .toList(),
      ),
    );
  }

  Widget checkBoxesBuilder({
    required List<Option> options,
    required Set<Option> selected,
    required ValueChanged<Set<Option>> onTap,
    required bool isRequired,
  }) {
    Set<Option> selectedOptions = selected;
    return Padding(
      padding: const EdgeInsets.only(bottom: defaultPadding),
      child: Column(
        children: options
            .asMap()
            .entries
            .map(
              (option) => CheckboxListTile(
                value: selected.contains(option.value),
                dense: true,
                checkboxShape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5),
                ),
                visualDensity: const VisualDensity(
                  horizontal: VisualDensity.minimumDensity,
                  vertical: VisualDensity.minimumDensity,
                ),
                title: Text(
                  option.value.optionText,
                  style:
                      widget.registeredClicked && isRequired && selected.isEmpty
                          ? const TextStyle(color: red)
                          : TextStyle(color: textColor),
                ),
                controlAffinity: ListTileControlAffinity.leading,
                onChanged: (val) {
                  if (val == null) {
                    return;
                  }

                  if (val) {
                    selectedOptions.add(option.value);
                  } else {
                    selectedOptions.remove(option.value);
                  }

                  onTap(selectedOptions);
                },
              ),
            )
            .toList(),
      ),
    );
  }

  Widget questionTitle({
    required String index,
    required String title,
    required bool isRequired,
    required bool highlight,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: defaultPadding * 1.2),
      child: Text.rich(
        TextSpan(
          style: widget.registeredClicked
              ? TextStyle(
                  color: highlight ? red : textColor,
                  fontWeight: highlight ? FontWeight.bold : FontWeight.w400,
                )
              : null,
          children: [
            TextSpan(
              text: '$index.',
              style: widget.registeredClicked && highlight
                  ? const TextStyle(color: red)
                  : TextStyle(color: textColor),
            ),
            const TextSpan(text: ' '),
            TextSpan(
              text: title,
              style: widget.registeredClicked && highlight
                  ? const TextStyle(color: red)
                  : TextStyle(color: textColor),
            ),
            const TextSpan(text: ' '),
            if (isRequired)
              TextSpan(
                text: '*',
                style: TextStyle(
                  color: red,
                  fontWeight: highlight ? FontWeight.bold : FontWeight.w400,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class Question extends Equatable {
  final int questionId;
  final String questionText;
  final AnswerType answerType;
  final List<Option> options;
  final bool isRequired;

  const Question({
    required this.questionId,
    required this.questionText,
    required this.answerType,
    required this.options,
    required this.isRequired,
  });

  @override
  List<Object?> get props => [
        questionId,
        questionText,
        answerType,
        options,
        isRequired,
      ];
  @override
  bool? get stringify => true;
}

class Option extends Equatable {
  final int optionId;
  final String optionText;

  const Option({
    required this.optionId,
    required this.optionText,
  });

  @override
  List<Object?> get props => [
        optionId,
        optionText,
      ];

  @override
  bool? get stringify => true;
}

enum AnswerType {
  single,
  multiple,
}

class SelectedQuestion {
  final Question question;
  final Set<Option> selectedOptions;
  SelectedQuestion({
    required this.question,
    required this.selectedOptions,
  });
}

class Answer extends Equatable {
  final int questionId;
  final List<int> asnwerIds;
  const Answer({
    required this.questionId,
    required this.asnwerIds,
  });

  Map<String, dynamic> toJson() {
    return {
      'question_id': questionId,
      'option': asnwerIds,
    };
  }

  @override
  List<Object?> get props => [questionId, asnwerIds];

  @override
  bool? get stringify => true;
}
