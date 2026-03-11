import 'package:flutter/material.dart';
import 'package:w8_homework/ui/utils/async_value.dart';
import '../../../../data/repositories/songs/song_repository.dart';
import '../../../states/player_state.dart';
import '../../../../model/songs/song.dart';

class LibraryViewModel extends ChangeNotifier {
  final SongRepository songRepository;
  final PlayerState playerState;
  AsyncValue<List<Song>>? _songs;

  LibraryViewModel({required this.songRepository, required this.playerState}) {
    playerState.addListener(notifyListeners);

    // init
    _init();
  }

  AsyncValue<List<Song>>? get songs => _songs;

  @override
  void dispose() {
    playerState.removeListener(notifyListeners);
    super.dispose();
  }

  void _init() async {
    // 1 - Fetch songs
    _songs = AsyncValue.loading();
    notifyListeners();

    try {
      _songs = AsyncValue.success(await songRepository.fetchSongs());
    } catch (error) {
      _songs = AsyncValue.error(error);
    } finally {
      // Prevent notifyListeners() throwing a FlutterError after vm is disposed
      if (hasListeners) {
        notifyListeners();
      }
    }
  }

  bool isSongPlaying(Song song) => playerState.currentSong == song;

  void start(Song song) => playerState.start(song);
  void stop(Song song) => playerState.stop();
}
