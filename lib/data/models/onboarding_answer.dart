class OnboardingAnswer {
  final int stepIndex;
  final String questionId;
  final dynamic answer; // Can be String or List<String>

  OnboardingAnswer({
    required this.stepIndex,
    required this.questionId,
    required this.answer,
  });

  Map<String, dynamic> toJson() {
    return {
      'stepIndex': stepIndex,
      'questionId': questionId,
      'answer': answer,
    };
  }

  factory OnboardingAnswer.fromJson(Map<String, dynamic> json) {
    return OnboardingAnswer(
      stepIndex: json['stepIndex'],
      questionId: json['questionId'],
      answer: json['answer'],
    );
  }
}
