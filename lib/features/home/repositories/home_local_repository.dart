import 'package:client/features/home/model/song_model.dart';
import 'package:hive/hive.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'home_local_repository.g.dart';

@riverpod
HomeLocalRepository homeLocalRepository(HomeLocalRepositoryRef ref) {
  return HomeLocalRepository();
}

class HomeLocalRepository {
  final Box box = Hive.box('songs');

  void uploadSong(SongModel song) {
    // Implement the logic to upload the song URL to local storage
    box.put(song.id, song.toJson());
  }

  List<SongModel> loadSongs() {
    List<SongModel> songs = [];

    for (var key in box.keys) {
      songs.add(SongModel.fromJson(box.get(key)));
    }

    // Implement the logic to retrieve the list of songs from local storage
    return songs;
  }
}
