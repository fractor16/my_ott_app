import '../../domain/entities/video.dart';

class VideoModel {
  final String id;
  final String title;
  final String description;
  final int duration;
  final String thumbnail;
  final String videoUrl;

  VideoModel({
    required this.id,
    required this.title,
    required this.description,
    required this.duration,
    required this.thumbnail,
    required this.videoUrl,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String? ?? '',
      duration: (json['duration'] ?? 0) as int,
      thumbnail: json['thumbnail'] as String,
      videoUrl: json['video_url'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'duration': duration,
      'thumbnail': thumbnail,
      'video_url': videoUrl,
    };
  }

  Video toEntity() {
    return Video(
      id: id,
      title: title,
      description: description,
      duration: duration,
      thumbnail: thumbnail,
      videoUrl: videoUrl,
    );
  }
}
