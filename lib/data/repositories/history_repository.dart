import 'package:uuid/uuid.dart';
import '../models/generation_history_item.dart';
import '../services/local_storage_service.dart';
import '../services/mock_generation_service.dart';

class HistoryRepository {
  final LocalStorageService _localStorage;
  final MockGenerationService _generationService;

  HistoryRepository(this._localStorage, this._generationService);

  List<GenerationHistoryItem> getHistory() {
    // In-memory cache could be added here, but for simplicity read from local storage
    return _localStorage.getHistory();
  }

  Future<GenerationHistoryItem> generate({
    required String mode,
    required String prompt,
    String? style,
    String? sourceImagePath,
  }) async {
    // 1. Simulate generation
    final outputUrl = await _generationService.generateImage(
      prompt: prompt,
      style: style,
      sourceImage: sourceImagePath,
    );

    // 2. Create history item
    final item = GenerationHistoryItem(
      id: const Uuid().v4(),
      mode: mode,
      prompt: prompt,
      style: style,
      inputImagePath: sourceImagePath,
      outputImagePath: outputUrl,
      createdAt: DateTime.now(),
    );

    // 3. Save to history
    final currentHistory = getHistory();
    // Prepend to list
    final newHistory = [item, ...currentHistory];
    await _localStorage.saveHistory(newHistory);

    return item;
  }

  Future<void> deleteItem(String id) async {
    final currentHistory = getHistory();
    final newHistory = currentHistory.where((item) => item.id != id).toList();
    await _localStorage.saveHistory(newHistory);
  }
}
