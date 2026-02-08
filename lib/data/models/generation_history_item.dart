class GenerationHistoryItem {
  final String id;
  final String mode; // 'T2I' or 'I2I'
  final String prompt;
  final String? style;
  final String? inputImagePath;
  final String outputImagePath; // For mock, this is asset path
  final DateTime createdAt;

  GenerationHistoryItem({
    required this.id,
    required this.mode,
    required this.prompt,
    this.style,
    this.inputImagePath,
    required this.outputImagePath,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'mode': mode,
      'prompt': prompt,
      'style': style,
      'inputImagePath': inputImagePath,
      'outputImagePath': outputImagePath,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory GenerationHistoryItem.fromJson(Map<String, dynamic> json) {
    return GenerationHistoryItem(
      id: json['id'],
      mode: json['mode'],
      prompt: json['prompt'],
      style: json['style'],
      inputImagePath: json['inputImagePath'],
      outputImagePath: json['outputImagePath'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
