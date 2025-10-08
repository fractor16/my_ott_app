import 'package:flutter/material.dart';

import '../../domain/entities/carousel.dart' as ent;
import '../pages/player_page.dart';
import '../widgets/thumbnail_widget.dart';

class CarouselWidget extends StatelessWidget {
  final ent.Carousel carousel;
  const CarouselWidget({Key? key, required this.carousel}) : super(key: key);

  void _openPlayer(BuildContext context, int startIndex) {
    final videos = carousel.videos;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PlayerPage(videos: videos, initialIndex: startIndex),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8),
            child: Text(
              carousel.title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(
            height: 180,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: carousel.videos.length,
              itemBuilder: (context, index) {
                final video = carousel.videos[index];
                return Container(
                  margin: const EdgeInsets.symmetric(horizontal: 4),
                  child: ThumbnailWidget(
                    thumbnailUrl: video.thumbnail,
                    title: video.title,
                    onTap: () => _openPlayer(context, index),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
