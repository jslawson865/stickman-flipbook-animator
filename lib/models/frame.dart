import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
part 'frame.g.dart';

@HiveType(typeId: 1)
class Frame extends HiveObject {
  @HiveField(0)
  final int number;

  @HiveField(1)
  final Uint8List imageData;

  @HiveField(2)
  final String timestamp;

  @HiveField(3)
  final List<String> annotations;

  @HiveField(4)
  final double durationMs;

  @HiveField(5)
  final Uint8List? prevFrameData;

  @HiveField(6)
  final Uint8List? nextFrameData;

  @HiveField(7)
  final List<Offset> freehandPath;

  @HiveField(8)
  final List<StickmanPart> activeParts;

  @HiveField(9)
  final bool showOnionSkin;

  Frame({
    required this.number,
    required this.imageData,
    required this.timestamp,
    this.annotations = const [],
    this.durationMs = 150,
    this.prevFrameData,
    this.nextFrameData,
    this.freehandPath = const [],
    this.activeParts = const [],
    this.showOnionSkin = true,
  });

  Frame copyWith({int? number, Uint8List? imageData, String? timestamp, List<String>? annotations, double? durationMs, Uint8List? prevFrameData, Uint8List? nextFrameData, List<Offset>? freehandPath, List<StickmanPart>? activeParts, bool? showOnionSkin}) {
    return Frame(
      number: number ?? this.number,
      imageData: imageData ?? this.imageData,
      timestamp: timestamp ?? this.timestamp,
      annotations: annotations ?? this.annotations,
      durationMs: durationMs ?? this.durationMs,
      prevFrameData: prevFrameData ?? this.prevFrameData,
      nextFrameData: nextFrameData ?? this.nextFrameData,
      freehandPath: freehandPath ?? this.freehandPath,
      activeParts: activeParts ?? this.activeParts,
      showOnionSkin: showOnionSkin ?? this.showOnionSkin,
    );
  }
}