/// Abstract repository: get and add song IDs to the user's play history.
abstract class UserHistoryRepository {
  /// Returns a list of song IDs that the user played recently (most-recent first).
  List<String> fetchRecentSongIds();

  /// Adds a played song ID to the history.
  void addToHistory(String songId);
}
