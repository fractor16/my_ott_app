import '../../domain/entities/carousel.dart';
import '../../domain/repositories/videos_repository.dart';
import '../datasources/local_videos_datasource.dart';

class VideosRepositoryImpl implements VideosRepository {
  final LocalVideosDataSource dataSource;
  VideosRepositoryImpl(this.dataSource);

  @override
  Future<List<Carousel>> getCarousels() async {
    // simple pass-through; errors will surface as exceptions
    final carousels = await dataSource.getCarousels();
    return carousels;
  }
}
