import 'package:flutter/widgets.dart';

import '../../../../data/repositories/songs/song_repository.dart';
import '../../../../model/songs/song.dart';
import '../../../states/player_state.dart';

class LibraryViewModel extends ChangeNotifier {
  final SongRepository songRepository;
  final PlayerState playerState;

  List<Song> songs = [];

  LibraryViewModel({required this.songRepository, required this.playerState}) {
    init();
    playerState.addListener(_onPlayerStateChanged);
  }

  void init() {
    songs = songRepository.fetchSongs();
    notifyListeners();
  }

  void _onPlayerStateChanged() {
    notifyListeners();
  }

  // Getters - expose UI data
  Song? get currentSong => playerState.currentSong;

  bool isPlaying(Song song) => playerState.currentSong == song;

  // User actions
  void playSong(Song song) {
    playerState.start(song);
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
