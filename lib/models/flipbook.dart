import 'package:hive/hive.dart';
import 'frame.dart';
import 'stickman.dart';
part 'flipbook.g.dart';

@HiveType(typeId: 0)
class Flipbook extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final List<Frame> frames;

  @HiveField(3)
  final Stickman character;

  @HiveField(4)
  final String storyTitle;

  @HiveField(5)
  final DateTime createdAt;

  Flipbook({required this.id, required this.title, required this.frames, required this.character, required this.storyTitle, required this.createdAt});

  Flipbook copyWith({String? id, String? title, List<Frame>? frames, Stickman? character, String? storyTitle, DateTime? createdAt}) {
    return Flipbook(
      id: id ?? this.id,
      title: title ?? this.title,
      frames: frames ?? this.frames,
      character: character ?? this.character,
      storyTitle: storyTitle ?? this.storyTitle,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}