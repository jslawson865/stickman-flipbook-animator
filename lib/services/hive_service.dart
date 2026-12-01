import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:uuid/uuid.dart';
import '../models/flipbook.dart';
import '../models/frame.dart';
import '../models/stickman.dart';

class HiveService {
  static const String _boxName = 'stickman_flipbooks';

  static Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(FlipbookAdapter());
    Hive.registerAdapter(FrameAdapter());
    Hive.registerAdapter(StickmanAdapter());
    Hive.registerAdapter(StickmanPartAdapter());
    await Hive.openBox<Flipbook>(_boxName);
  }

  static Future<String> saveFlipbook(Flipbook flipbook) async {
    final box = Hive.box<Flipbook>(_boxName);
    await box.put(flipbook.id, flipbook);
    return flipbook.id;
  }

  static Future<List<Flipbook>> getAllFlipbooks() async {
    final box = Hive.box<Flipbook>(_boxName);
    return box.values.toList();
  }

  static Future<Flipbook?> getFlipbook(String id) async {
    final box = Hive.box<Flipbook>(_boxName);
    return box.get(id);
  }

  static Future<void> deleteFlipbook(String id) async {
    final box = Hive.box<Flipbook>(_boxName);
    await box.delete(id);
  }
}
