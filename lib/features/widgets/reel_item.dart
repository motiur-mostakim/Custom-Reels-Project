import 'dart:async';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class ReelItem extends StatefulWidget {
  final String videoUrl;

  const ReelItem({super.key, required this.videoUrl});

  @override
  State<ReelItem> createState() => _ReelItemState();
}

class _ReelItemState extends State<ReelItem> {
  late VideoPlayerController _controller;
  double progress = 0.0;

  @override
  void initState() {
    super.initState();

    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      ..initialize().then((_) {
        setState(() {});
        _controller.play();
        _controller.setLooping(true);
      });

    _controller.addListener(() {
      if (_controller.value.isInitialized) {
        final position = _controller.value.position.inMilliseconds;
        final duration = _controller.value.duration.inMilliseconds;

        if (duration > 0) {
          setState(() {
            progress = position / duration;
          });
        }
      }
    });
  }
  bool _showIcon = false;
  Timer? _hideTimer;

  @override
  void dispose() {
    _hideTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void togglePlay() {
    if (_controller.value.isPlaying) {
      _controller.pause();
    } else {
      _controller.play();
    }

    setState(() {
      _showIcon = true;
    });
    _hideTimer?.cancel();
    _hideTimer = Timer(const Duration(milliseconds: 1500), () {
      if (mounted) {
        setState(() {
          _showIcon = false;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: togglePlay,
          child: SizedBox.expand(
            child: _controller.value.isInitialized
                ? FittedBox(
                    fit: BoxFit.cover,
                    child: SizedBox(
                      width: _controller.value.size.width,
                      height: _controller.value.size.height,
                      child: VideoPlayer(_controller),
                    ),
                  )
                : const Center(child: CircularProgressIndicator()),
          ),
        ),
          Center(
            child: Icon(
              _controller.value.isPlaying
                  ? _showIcon ? Icons.pause_rounded : null
                  : Icons.play_arrow_rounded,
              color: Colors.white,
              size: 70,
            ),
          ),
        Positioned(
          bottom: 16,
          left: 10,
          right: 10,
          child: Row(
            children: [
              Flexible(
                flex: 1,
                child: Expanded(
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.white24,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Colors.white,
                    ),
                    minHeight: 3,
                  ),
                ),
              ),
              SizedBox(width: 16),
              Text(
                "${_controller.value.position.inSeconds} / ${_controller.value.duration.inSeconds} sec",
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),

        /// Right buttons
        Positioned(
          right: 16,
          bottom: 100,
          child: Column(
            children: const [
              Icon(Icons.favorite, color: Colors.white, size: 30),
              SizedBox(height: 20),
              Icon(Icons.comment, color: Colors.white, size: 30),
              SizedBox(height: 20),
              Icon(Icons.share, color: Colors.white, size: 30),
            ],
          ),
        ),

        /// Bottom text
        const Positioned(
          left: 16,
          bottom: 40,
          child: Text(
            "@mr_mostakim\nFlutter Reels Demo 🔥",
            style: TextStyle(color: Colors.white),
          ),
        ),
      ],
    );
  }
}
