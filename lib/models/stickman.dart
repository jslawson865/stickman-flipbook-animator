import 'package:hive/hive.dart';
part 'stickman.g.dart';

@HiveType(typeId: 2)
class Stickman extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String name;

  @HiveField(2)
  final String color;

  @HiveField(3)
  final List<StickmanPart> parts;

  Stickman({
    required this.id,
    required this.name,
    required this.color,
    required this.parts,
  });

  Stickman copyWith({String? id, String? name, String? color, List<StickmanPart>? parts}) {
    return Stickman(
      id: id ?? this.id,
      name: name ?? this.name,
      color: color ?? this.color,
      parts: parts ?? this.parts,
    );
  }

  factory Stickman.fromJson(Map<String, dynamic> json) => Stickman(
        id: json['id'],
        name: json['name'],
        color: json['color'],
        parts: (json['parts'] as List).map((p) => StickmanPart.fromJson(p)).toList(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'color': color,
        'parts': parts.map((p) => p.toJson()).toList(),
      };
}

@HiveType(typeId: 3)
class StickmanPart extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String type;

  @HiveField(2)
  final String shape;

  @HiveField(3)
  final double width;

  @HiveField(4)
  final double height;

  @HiveField(5)
  final double rotation;

  @HiveField(6)
  final String color;

  @HiveField(7)
  final double? x;

  @HiveField(8)
  final double? y;

  StickmanPart({
    required this.id,
    required this.type,
    required this.shape,
    required this.width,
    required this.height,
    required this.rotation,
    required this.color,
    this.x,
    this.y,
  });

  StickmanPart copyWith({String? id, String? type, String? shape, double? width, double? height, double? rotation, String? color, double? x, double? y}) {
    return StickmanPart(
      id: id ?? this.id,
      type: type ?? this.type,
      shape: shape ?? this.shape,
      width: width ?? this.width,
      height: height ?? this.height,
      rotation: rotation ?? this.rotation,
      color: color ?? this.color,
      x: x ?? this.x,
      y: y ?? this.y,
    );
  }

  factory StickmanPart.fromJson(Map<String, dynamic> json) => StickmanPart(
        id: json['id'],
        type: json['type'],
        shape: json['shape'],
        width: json['width'],
        height: json['height'],
        rotation: json['rotation'],
        color: json['color'],
        x: json['x'],
        y: json['y'],
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'type': type,
        'shape': shape,
        'width': width,
        'height': height,
        'rotation': rotation,
        'color': color,
        'x': x,
        'y': y,
      };
}