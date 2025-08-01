import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:get/get.dart';

class PetController extends GetxController {
  final _player = AudioPlayer();
  final List<String> _songs = [
    'tmkc.mp3',
    'ayein.mp3',
    'perma.mp3',
    'deja.mp3',
    'ahh.mp3',
    'emotional-damage-meme.mp3',
  ];

  void playRandomSong() async {
    final randomSong = _songs[Random().nextInt(_songs.length)];
    await _player.stop(); // stop if playing
    await _player.play(AssetSource(randomSong));
  }

  @override
  void onClose() {
    _player.dispose();
    super.onClose();
  }
}
