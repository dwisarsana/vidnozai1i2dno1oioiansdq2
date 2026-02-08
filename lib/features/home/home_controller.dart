import 'package:flutter/material.dart';
import '../../data/models/generation_history_item.dart';
import '../../data/repositories/history_repository.dart';
import '../../data/repositories/user_repository.dart';

class HomeController extends ChangeNotifier {
  final UserRepository _userRepository;
  final HistoryRepository _historyRepository;

  HomeController(this._userRepository, this._historyRepository);

  int _currentIndex = 0;
  int get currentIndex => _currentIndex;

  String get userName => _userRepository.getCurrentUser().name;

  List<GenerationHistoryItem> _recentHistory = [];
  List<GenerationHistoryItem> get recentHistory => _recentHistory;

  void setIndex(int index) {
    _currentIndex = index;
    notifyListeners();
    if (index == 0) {
      _loadRecentHistory(); // Refresh when going to home
    }
  }

  void _loadRecentHistory() {
    final all = _historyRepository.getHistory();
    // Take top 5
    _recentHistory = all.take(5).toList();
    notifyListeners();
  }

  Future<void> init() async {
    _loadRecentHistory();
  }
}
