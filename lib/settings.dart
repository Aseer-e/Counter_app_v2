import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';

/// Settings shared by both pages.
class AppSettings extends ChangeNotifier {
  static const sounds = {
    'click': 'Click',
    'beep': 'Beep',
    'pop': 'Pop',
    'chime': 'Chime',
    'none': 'No sound',
  };

  final _player = AudioPlayer();
  String _sound = 'click';
  bool _darkMode = false;

  String get sound => _sound;
  bool get darkMode => _darkMode;

  set sound(String value) {
    _sound = value;
    notifyListeners();
    playSound(); // preview the choice
  }

  set darkMode(bool value) {
    _darkMode = value;
    notifyListeners();
  }

  Future<void> playSound() async {
    await _player.stop();
    if (_sound == 'none') return;
    await _player.play(AssetSource('sounds/$_sound.wav'));
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }
}
