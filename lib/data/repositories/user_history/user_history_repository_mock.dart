import 'user_history_repository.dart';

class UserHistoryRepositoryMock implements UserHistoryRepository {
  // Simulated persistent history stored in-memory
  final List<String> _history = ['101', '102'];

  @override
  List<String> fetchRecentSongIds() {
    return _history; // No List.unmodifiable
  }

  @override
  void addToHistory(String songId) {
    if (!_history.contains(songId)) {
      _history.insert(0, songId); // insert at front
    }
  }
}
