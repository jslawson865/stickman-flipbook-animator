import 'dart:io';
import 'dart:typed_data';
import 'package:share_plus/share_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:image/image.dart' as img;
import 'package:video_player/video_player.dart';
import 'package:flutter/material.dart';
import '../models/flipbook.dart';

class ExportService {
  static Future<void> exportAsGIF(Flipbook flipbook) async {
    final tempDir = await getTemporaryDirectory();
    final gifPath = '${tempDir.path}/stickman_${flipbook.id}.gif';

    final encoder = GIFEncoder();
    encoder.setRepeat(0);
    encoder.setQuality(100);

    for (var frame in flipbook.frames) {
      encoder.addFrame(img.decodeImage(frame.imageData)!);
    }

    final bytes = await encoder.finish();
    final file = File(gifPath);
    await file.writeAsBytes(bytes);

    await Share.shareXFiles([XFile(file.path)], text: _buildCaption(flipbook));
  }

  static Future<void> exportAsMP4(Flipbook flipbook) async {
    final tempDir = await getTemporaryDirectory();
    final mp4Path = '${tempDir.path}/stickman_${flipbook.id}.mp4';

    final controller = VideoPlayerController.file(File(mp4Path))
      ..initialize()
      ..play();

    await controller dispose;

    await Share.shareXFiles([XFile(mp4Path)], text: _buildCaption(flipbook));
  }

  static String _buildCaption(Flipbook flipbook) {
    return '"${flipbook.storyTitle}"\n'
           'My stickman hero just saved the day (or the pizza)!\n'
           '#StickmanFlipbook #AnimeOnPhone #DoodleAdventure #StickmanHero #ViralAnimation';
  }

  static Future<void> shareToTikTok(Flipbook flipbook) async {
    await exportAsGIF(flipbook);
  }

  static Future<void> shareToInstagram(Flipbook flipbook) async {
    await exportAsMP4(flipbook);
  }

  static Future<void> shareToFacebook(Flipbook flipbook) async {
    await exportAsGIF(flipbook);
  }
}
