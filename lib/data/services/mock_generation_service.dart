import 'dart:math';

class MockGenerationService {
  Future<String> generateImage({required String prompt, String? style, String? sourceImage}) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 2000));

    // Return a random seed url for visual variety
    final seed = Random().nextInt(1000);
    return 'https://picsum.photos/seed/$seed/500/500';
  }
}
