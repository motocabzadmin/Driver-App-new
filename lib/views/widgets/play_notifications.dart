import 'package:audioplayers/audioplayers.dart';
import 'package:driver/utils/audios.dart';
import 'package:driver/utils/constants.dart';
import 'package:flutter/material.dart';

class NotificationSound {
  static final AudioPlayer _audioPlayer = AudioPlayer();

  static Future<void> playNotificationSound() async {
    try {
      await _audioPlayer.play(AssetSource(Audios.notificationBell));
    } catch (e) {
      debugPrint('Error playing notification sound: $e');
    }
  }

  static Future<void> playCongratulationSound() async {
    try {
      if (Constants.isVolumeOn) {
        await _audioPlayer.stop();
        await _audioPlayer.play(AssetSource(Audios.congratulationSound));
      }
    } catch (e) {
      debugPrint('Error playing notification sound: $e');
    }
  }

  static Future<void> playOutBidSound() async {
    try {
      if (Constants.isVolumeOn) {
        await _audioPlayer.stop();
        await _audioPlayer.play(AssetSource(Audios.outBidSound));
      }
    } catch (e) {
      debugPrint('Error playing notification sound: $e');
    }
  }

  static Future<void> play30SecondSound() async {
    try {
      if (Constants.isVolumeOn) {
        await _audioPlayer.stop();
        await _audioPlayer.play(AssetSource(Audios.thirtySecSound));
      }
    } catch (e) {
      debugPrint('Error playing notification sound: $e');
    }
  }

  static Future<void> play5SecondSound() async {
    try {
      if (Constants.isVolumeOn) {
        await _audioPlayer.stop();
        await _audioPlayer.play(AssetSource(Audios.fiveSecSound));
      }
    } catch (e) {
      debugPrint('Error playing notification sound: $e');
    }
  }

  static Future<void> stopNotificationSound() async {
    try {
      await _audioPlayer.stop();
    } catch (e) {
      debugPrint('Error stopping notification sound: $e');
    }
  }
}
