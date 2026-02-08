import 'package:flutter/material.dart';
import '../../data/models/generation_history_item.dart';
import '../../data/repositories/history_repository.dart';

class HistoryController extends ChangeNotifier {
  final HistoryRepository _repository;

  HistoryController(this._repository);

  List<GenerationHistoryItem> _items = [];
  List<GenerationHistoryItem> get items => _items;

  Future<void> loadHistory() async {
    _items = _repository.getHistory();
    notifyListeners();
  }

  Future<void> deleteItem(String id) async {
    await _repository.deleteItem(id);
    await loadHistory();
  }
}
