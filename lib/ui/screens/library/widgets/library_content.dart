import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:w8_homework/model/songs/song.dart';
import 'package:w8_homework/ui/utils/async_value.dart';
import '../../../theme/theme.dart';
import '../../../widgets/song/song_tile.dart';
import '../view_model/library_view_model.dart';

class LibraryContent extends StatelessWidget {
  const LibraryContent({super.key});

  @override
  Widget build(BuildContext context) {
    // 1- Read the global song repository
    LibraryViewModel vm = context.watch<LibraryViewModel>();
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Center(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: 16),
            Text("Library", style: AppTextStyles.heading),
            SizedBox(height: 50),
            _renderSongs(vm),
          ],
        ),
      ),
    );
  }

  Widget _renderSongs(LibraryViewModel vm) {
    AsyncValue<List<Song>>? songs = vm.songs;
    if (songs != null) {
      switch (songs.state) {
        case AsyncValueState.loading:
          return CircularProgressIndicator();
        case AsyncValueState.error:
          return Text("${songs.error}");
        case AsyncValueState.success:
          return Expanded(
            child: ListView.builder(
              itemCount: songs.data!.length,
              itemBuilder: (context, index) => SongTile(
                song: songs.data![index],
                isPlaying: vm.isSongPlaying(songs.data![index]),
                onTap: () {
                  vm.start(songs.data![index]);
                },
              ),
            ),
          );
      }
    }
    return Text("There is no song in the Library.");
  }
}
