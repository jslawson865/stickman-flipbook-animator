import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import '../models/flipbook.dart';
import '../services/export_service.dart';

class PlayerScreen extends StatefulWidget {
  final Flipbook flipbook;

  const PlayerScreen({super.key, required this.flipbook});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  int _currentFrame = 0;
  bool _isPlaying = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: widget.flipbook.frames.isNotEmpty
          ? widget.flipbook.frames.first.durationMs.toInt()
          : 150),
    )..addListener(() {
        if (_controller.isCompleted) {
          _controller.repeat();
        }
      });
  }

  @override
  void dispose() {
    _controller dispose;
    super dispose;
  }

  void _togglePlayback() {
    setState(() {
      _isPlaying = !isPlaying;
      if (_isPlaying) {
        _controller.repeat();
      } else {
        _controller.stop();
      }
    });
  }

  void _nextFrame() {
    setState(() {
      _currentFrame = (_currentFrame + 1) % widget.flipbook.frames.length;
    });
  }

  void _prevFrame() {
    setState(() {
      _currentFrame = (_currentFrame - 1 + widget.flipbook.frames.length) %
          widget.flipbook.frames.length;
    });
  }

  @override
  Widget build(BuildContext context) {
    final frame = widget.flipbook.frames.isNotEmpty
        ? widget.flipbook.frames[_currentFrame]
        : null;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.flipbook.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.share),
            onPressed: () => ExportService.shareToTikTok(widget.flipbook),
            tooltip: 'Share to TikTok',
          ),
          IconButton(
            icon: const Icon(Icons.camera_alt),
            onPressed: () => ExportService.shareToInstagram(widget.flipbook),
            tooltip: 'Share to Instagram',
          ),
          IconButton(
            icon: const Icon(Icons.facebook),
            onPressed: () => ExportService.shareToFacebook(widget.flipbook),
            tooltip: 'Share to Facebook',
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: frame != null
                  ? Image.memory(frame.imageData, fit: BoxFit.contain)
                  : const Text('No frames yet'),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(icon: const Icon(Icons.skip_previous), onPressed: _prevFrame),
                IconButton(
                  icon: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
                  onPressed: _togglePlayback,
                ),
                IconButton(icon: const Icon(Icons.skip_next), onPressed: _nextFrame),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Text('Frame $_currentFrame + 1} / ${widget.flipbook.frames.length}'),
          ),
        ],
      ),
    );
  }
}
