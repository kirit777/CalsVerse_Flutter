import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/services.dart';
import '../storage/app_storage.dart';

class AppFeedback {
  static final AudioPlayer _player = AudioPlayer();

  static Future<void> click() async {
    final soundEnabled = await AppStorage.isSoundEnabled();
    final vibrationEnabled = await AppStorage.isVibrationEnabled();

    // Vibration
    if (vibrationEnabled) {
      HapticFeedback.lightImpact();
    }

    // Sound (Custom MP3)
    if (soundEnabled) {
      try {
        await _player.stop();
        await _player.play(AssetSource("sounds/click.wav"));
      } catch (_) {
        // ignore sound errors
      }
    }
  }
}
