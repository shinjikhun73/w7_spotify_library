import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../model/songs/song.dart';
import '../../../states/settings_state.dart';
import '../../../theme/theme.dart';
import '../view_model/home_view_model.dart';

class HomeContent extends StatelessWidget {
  const HomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    final AppSettingsState settingsState = context.read<AppSettingsState>();
    final HomeViewModel vm = context.watch<HomeViewModel>();

    return Container(
      color: settingsState.theme.backgroundColor,
      child: ListView(
        children: [
          const SizedBox(height: 16),
          Center(child: Text("Home", style: AppTextStyles.heading)),
          const SizedBox(height: 24),

          // ── Recent Songs ──────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Your recent songs",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          for (Song song in vm.recentSongs)
            _SongTile(
              song: song,
              isPlaying: vm.isPlaying(song),
              onTap: () => vm.playSong(song),
              onStop: () => vm.stopSong(),
            ),

          const SizedBox(height: 16),

          // ── Recommended Songs ─────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "You might also like",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          for (Song song in vm.recommendedSongs)
            _SongTile(
              song: song,
              isPlaying: vm.isPlaying(song),
              onTap: () => vm.playSong(song),
              onStop: () => vm.stopSong(),
            ),
        ],
      ),
    );
  }
}

class _SongTile extends StatelessWidget {
  const _SongTile({
    required this.song,
    required this.isPlaying,
    required this.onTap,
    required this.onStop,
  });

  final Song song;
  final bool isPlaying;
  final VoidCallback onTap;
  final VoidCallback onStop;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      title: Text(song.title),
      trailing: isPlaying
          ? Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text("playing", style: TextStyle(color: Colors.amber)),
                const SizedBox(width: 8),
                OutlinedButton(onPressed: onStop, child: const Text("STOP")),
              ],
            )
          : null,
    );
  }
}
