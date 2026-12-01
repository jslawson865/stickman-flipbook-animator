# Stickman Flipbook Animator

A complete Flutter app for drawing stickmen, creating flipbook animations, and sharing them to TikTok, Instagram, and Facebook.

## Features

- **Frame-by-frame drawing** with freehand doodles and shape tools
- **Onion skinning** (previous + next frame preview with transparency)
- **One-Tap Animate** (smooth interpolation of position, rotation, color, and scale)
- **Pinch zoom + grid overlay** for precise drawing
- **Drag & Drop character creator** (head, body, arms, legs, hat, sword, custom parts)
- **Random Epic Story generator** (25+ funny and anime-style plot templates)
- **Hive local database** (100% offline, auto-save on every change)
- **GIF + MP4 export** with auto-generated captions
- **Share buttons** for TikTok, Instagram, and Facebook
- **Frame navigation** with prev/next controls
- **Speech bubble annotations**

## Privacy-First

Everything is stored locally on your device. No internet required. No cloud. No tracking. Built for the RealmOS vision of personal, containerized computing.

## Setup

```bash
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
flutter run
```

## Project Structure

```
lib/
├── main.dart
├── models/
│   ├── stickman.dart
│   ├── frame.dart
│   └── flipbook.dart
├── services/
│   ├── hive_service.dart
│   ├── story_generator.dart
│   └── export_service.dart
├── widgets/
│   ├── main_canvas.dart
│   ├── frame_canvas.dart
│   ├── stickman_canvas_painter.dart
│   └── character_creator.dart
└── screens/
    ├── home_screen.dart
    ├── new_flipbook_screen.dart
    └── player_screen.dart
```

## License

MIT — free to use, modify, and distribute.