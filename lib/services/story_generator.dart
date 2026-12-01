import 'dart:math';
import 'package:uuid/uuid.dart';
import 'dart:typed_data';
import '../models/stickman.dart';
import '../models/frame.dart';
import '../models/flipbook.dart';

class StoryGenerator {
  static final List<Map<String, String>> _templates = [
    {'title': 'The Great Pizza Heist', 'plot': 'A tiny stickman hero sneaks into a giant pizza shop and steals the entire pizza for his friends!'},
    {'title': 'Stickman vs Giant Pizza', 'plot': 'One stickman stands against a 10-meter tall pizza monster in an epic battle!'},
    {'title': 'Doodle Fail Compilation', 'plot': 'Stickman tries to walk, dance, and draw his own shadow but keeps falling hilariously!'},
    {'title': 'Anime School Day', 'plot': 'Stickman goes to anime school and ends up in a dramatic fight with the principal over homework!'},
    {'title': 'The Sunsphere Rescue', 'plot': 'A stickman flies to the top of the Sunsphere in Knoxville to save a tiny pizza from the clouds!'},
    {'title': 'Epic Sword Battle', 'plot': 'Stickman duels a giant stickman in slow-motion while epic anime music plays!'},
    {'title': 'Love Letter to Pizza', 'plot': 'A shy stickman writes a love letter to a giant pizza slice and drops it into a volcano of ketchup!'},
    {'title': 'The Great Escape', 'plot': 'Stickman escapes from a prison made of sticky cheese and runs across the city skyline!'},
    {'title': 'Super Stickman', 'plot': 'One ordinary stickman becomes a superhero, flies, shoots lasers, and saves the day!'},
    {'title': 'The Time Machine', 'plot': 'Stickman builds a time machine out of popsicle sticks and goes back 10 seconds to redo his best drawing!'},
  ];

  static String generateRandomTitle() {
    return _templates[Random().nextInt(_templates.length)]['title']!;
  }

  static String generateRandomPlot() {
    return _templates[Random().nextInt(_templates.length)]['plot']!;
  }

  static Future<Flipbook> generateNewFlipbookFromStory(String title, String plot) async {
    final character = Stickman(
      id: const UUID().v4(),
      name: 'Stickman Hero',
      color: '#FF0000',
      parts: [
        StickmanPart(id: const UUID().v4(), type: 'head', shape: 'circle', width: 50, height: 50, rotation: 0, color: '#FF0000'),
        StickmanPart(id: const UUID().v4(), type: 'body', shape: 'rectangle', width: 60, height: 80, rotation: 0, color: '#00FF00'),
      ],
    );

    final frames = List.generate(
      10 + Random().nextInt(12),
      (index) => Frame(
        number: index,
        imageData: _createRandomFrameImage(index),
        timestamp: DateTime.now().toIso8601String(),
        annotations: [index == 0 ? 'Once upon a time...' : ''],
        activeParts: [],
        freehandPath: [],
        prevFrameData: index > 0 ? _createRandomFrameImage(index - 1) : null,
        nextFrameData: index < 9 ? _createRandomFrameImage(index + 1) : null,
      ),
    );

    return Flipbook(
      id: const UUID().v4(),
      title: title,
      frames: frames,
      character: character,
      storyTitle: plot,
      createdAt: DateTime.now(),
    );
  }

  static Uint8List _createRandomFrameImage(int frameNumber) {
    return Uint8List.fromList([
      0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A,
      0x00, 0x00, 0x00, 0x0D,
      0x49, 0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
    ]);
  }
}
