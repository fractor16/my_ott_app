import '../../domain/entities/carousel.dart';
import 'video_model.dart';

class CarouselModel {
  final String id;
  final String title;
  final List<VideoModel> videos;

  CarouselModel({required this.id, required this.title, required this.videos});

  factory CarouselModel.fromJson(Map<String, dynamic> json) {
    final vids = (json['videos'] as List<dynamic>? ?? [])
        .map((v) => VideoModel.fromJson(v as Map<String, dynamic>))
        .toList();
    return CarouselModel(
      id: json['id'] as String,
      title: json['title'] as String,
      videos: vids,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'videos': videos.map((v) => v.toJson()).toList(),
    };
  }

  Carousel toEntity() {
    return Carousel(
      id: id,
      title: title,
      videos: videos.map((v) => v.toEntity()).toList(),
    );
  }
}
