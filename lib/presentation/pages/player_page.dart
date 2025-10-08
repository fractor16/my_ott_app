// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:chewie/chewie.dart';
import 'package:video_player/video_player.dart';
import 'dart:async';
import '../../domain/entities/video.dart';

class PlayerPage extends StatefulWidget {
  final List<Video> videos;
  final int initialIndex;

  const PlayerPage({Key? key, required this.videos, this.initialIndex = 0})
      : super(key: key);

  @override
  State<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<PlayerPage> {
  late PageController _pageController;
  final List<VideoPlayerController> _videoControllers = [];
  final List<ChewieController?> _chewieControllers = [];
  bool _showOverlay = true;
  Timer? _overlayTimer;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: widget.initialIndex);
    _initControllers();
    _startOverlayTimer();
  }

  void _initControllers() {
    for (var video in widget.videos) {
      final vc = VideoPlayerController.networkUrl(Uri.parse(video.videoUrl));
      _videoControllers.add(vc);
      _chewieControllers.add(null);
    }
    _initializeAt(widget.initialIndex);
  }

  Future<void> _initializeAt(int index) async {
    final vc = _videoControllers[index];
    await vc.initialize();
    final chewie = ChewieController(
      videoPlayerController: vc,
      autoPlay: true,
      looping: false,
      showControls: true,
      aspectRatio: vc.value.aspectRatio,
      materialProgressColors: ChewieProgressColors(
        playedColor: Colors.red,
        handleColor: Colors.red,
        backgroundColor: Colors.grey,
        bufferedColor: Colors.grey.withOpacity(0.5),
      ),
      placeholder: Container(
        color: Colors.black,
        child: const Center(
          child: CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.red)),
        ),
      ),
      showControlsOnInitialize: false,
    );
    _chewieControllers[index] = chewie;
    setState(() {});
  }

  void _startOverlayTimer() {
    _overlayTimer?.cancel();
    _overlayTimer = Timer(const Duration(seconds: 3), () {
      if (mounted) {
        setState(() {
          _showOverlay = false;
        });
      }
    });
  }

  void _toggleOverlay() {
    setState(() {
      _showOverlay = !_showOverlay;
    });
    if (_showOverlay) {
      _startOverlayTimer();
    } else {
      _overlayTimer?.cancel();
    }
  }

  void _disposeAt(int index) {
    _chewieControllers[index]?.dispose();
    _videoControllers[index].dispose();
  }

  @override
  void dispose() {
    for (int i = 0; i < _videoControllers.length; i++) {
      _disposeAt(i);
    }
    _pageController.dispose();
    _overlayTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: _toggleOverlay,
        child: PageView.builder(
          scrollDirection: Axis.vertical,
          controller: _pageController,
          itemCount: widget.videos.length,
          onPageChanged: (index) async {
            for (var chewie in _chewieControllers) {
              chewie?.pause();
            }
            if (_chewieControllers[index] == null) {
              await _initializeAt(index);
            } else {
              _chewieControllers[index]!.play();
            }
            setState(() {
              _showOverlay = true;
            });
            _startOverlayTimer();
          },
          itemBuilder: (context, index) {
            final chewie = _chewieControllers[index];
            final video = widget.videos[index];

            return Stack(
              children: [
                // Video Player (Full screen)
                Positioned.fill(
                  child: chewie == null
                      ? const Center(
                          child: CircularProgressIndicator(
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.red),
                          ),
                        )
                      : Chewie(controller: chewie),
                ),

                // Overlay (Conditional)
                if (_showOverlay) ...[
                  // Top Gradient and Back Button
                  Positioned(
                    top: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 120,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.black.withOpacity(0.7),
                            Colors.transparent,
                          ],
                        ),
                      ),
                      child: SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.arrow_back,
                                    color: Colors.white, size: 28),
                                onPressed: () => Navigator.pop(context),
                              ),
                              const Spacer(),
                              IconButton(
                                icon: const Icon(Icons.cast,
                                    color: Colors.white, size: 24),
                                onPressed: () {},
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Bottom Gradient and Video Info - FIXED OVERFLOW
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 140, // Reduced height to prevent overflow
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            Colors.black.withOpacity(0.9),
                            Colors.transparent,
                          ],
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16.0, vertical: 12.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize
                              .min, // Important: Use min to prevent overflow
                          children: [
                            // Title with max lines
                            Text(
                              video.title,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18, // Slightly smaller font
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines:
                                  1, // Prevent text from taking too much space
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 6), // Reduced spacing

                            // Description with max lines
                            Text(
                              video.description,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12, // Smaller font
                              ),
                              maxLines: 2, // Limit to 2 lines
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 12), // Reduced spacing

                            // Action buttons - wrapped in Flexible to prevent overflow
                            SizedBox(
                              height: 50, // Fixed height for buttons
                              child: ListView(
                                scrollDirection: Axis.horizontal,
                                children: [
                                  _buildPlayerAction('Play', Icons.play_arrow),
                                  const SizedBox(width: 16),
                                  _buildPlayerAction('My List', Icons.add),
                                  const SizedBox(width: 16),
                                  _buildPlayerAction('Share', Icons.share),
                                  const SizedBox(width: 16),
                                  _buildPlayerAction(
                                      'Download', Icons.download),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],

                // Always show back button in safe area (small version)
                if (!_showOverlay)
                  Positioned(
                    top: 0,
                    left: 0,
                    child: SafeArea(
                      child: IconButton(
                        icon: const Icon(Icons.arrow_back,
                            color: Colors.white, size: 28),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildPlayerAction(String text, IconData icon) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 36, // Slightly smaller
          height: 36, // Slightly smaller
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.5),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: Colors.white, size: 18), // Smaller icon
        ),
        const SizedBox(height: 4),
        Text(
          text,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 10, // Smaller font
          ),
        ),
      ],
    );
  }
}
