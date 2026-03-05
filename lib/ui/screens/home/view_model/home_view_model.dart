import 'package:flutter/widgets.dart';

import '../../../../data/repositories/songs/song_repository.dart';
import '../../../../data/repositories/user_history/user_history_repository.dart';
import '../../../../model/songs/song.dart';
import '../../../states/player_state.dart';

class HomeViewModel extends ChangeNotifier {
  final SongRepository songRepository;
  final UserHistoryRepository userHistoryRepository;
  final PlayerState playerState;

  List<Song> recentSongs = [];
  List<Song> recommendedSongs = [];

  HomeViewModel({
    required this.songRepository,
    required this.userHistoryRepository,
    required this.playerState,
  }) {
    init();
    playerState.addListener(_onPlayerStateChanged);
  }

  void init() {
    List<Song> allSongs = songRepository.fetchSongs();
    List<String> recentIds = userHistoryRepository.fetchRecentSongIds();

    // Convert IDs -> full Song objects
    recentSongs = [];
    for (String id in recentIds) {
      Song? song = songRepository.fetchSongById(id);
      if (song != null) {
        recentSongs.add(song);
      }
    }

    // "You might also like" => songs NOT in the recent list
    recommendedSongs = [];
    for (Song song in allSongs) {
      if (recentIds.contains(song.id) == false) {
        recommendedSongs.add(song);
      }
    }

    notifyListeners();
  }

  void _onPlayerStateChanged() {
    notifyListeners();
  }

  // Getters & Utils
  Song? get currentSong => playerState.currentSong;

  bool isPlaying(Song song) => playerState.currentSong == song;

  void playSong(Song song) {
    userHistoryRepository.addToHistory(song.id);
    playerState.start(song);
    init(); // Refresh lists
  }

  void stopSong() {
    playerState.stop();
  }

  @override
  void dispose() {
    playerState.removeListener(_onPlayerStateChanged);
    super.dispose();
  }
}
