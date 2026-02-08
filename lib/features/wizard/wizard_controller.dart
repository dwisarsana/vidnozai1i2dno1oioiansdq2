import 'package:flutter/material.dart';
import '../../data/models/generation_history_item.dart';
import '../../data/repositories/history_repository.dart';

enum WizardMode { textToImage, imageToImage }

class WizardController extends ChangeNotifier {
  final HistoryRepository _repository;

  WizardController(this._repository);

  // State
  WizardMode _mode = WizardMode.textToImage;
  String _prompt = '';
  String? _style;
  String? _sourceImagePath;

  // Result
  GenerationHistoryItem? _resultItem;
  bool _isGenerating = false;

  // Getters
  WizardMode get mode => _mode;
  String get prompt => _prompt;
  String? get style => _style;
  String? get sourceImagePath => _sourceImagePath;
  GenerationHistoryItem? get resultItem => _resultItem;
  bool get isGenerating => _isGenerating;

  // Setters
  void init(WizardMode mode) {
    _mode = mode;
    // Reset other fields if re-entering?
    // Usually we want fresh state.
    _prompt = '';
    _style = null;
    _sourceImagePath = null;
    _resultItem = null;
    _isGenerating = false;
    notifyListeners();
  }

  void setPrompt(String value) {
    _prompt = value;
    notifyListeners();
  }

  void setStyle(String value) {
    if (_style == value) {
      _style = null; // Toggle off
    } else {
      _style = value;
    }
    notifyListeners();
  }

  void setSourceImage(String path) {
    _sourceImagePath = path;
    notifyListeners();
  }

  void clearSourceImage() {
    _sourceImagePath = null;
    notifyListeners();
  }

  bool get canProceedToPreview {
    if (_prompt.trim().isEmpty) return false;
    if (_mode == WizardMode.imageToImage && _sourceImagePath == null) return false;
    return true;
  }

  Future<void> generate() async {
    if (_isGenerating) return;

    _isGenerating = true;
    notifyListeners();

    try {
      _resultItem = await _repository.generate(
        mode: _mode == WizardMode.textToImage ? 'T2I' : 'I2I',
        prompt: _prompt,
        style: _style,
        sourceImagePath: _sourceImagePath,
      );
    } catch (e) {
      // Handle error
      debugPrint('Generation failed: $e');
    } finally {
      _isGenerating = false;
      notifyListeners();
    }
  }
}
