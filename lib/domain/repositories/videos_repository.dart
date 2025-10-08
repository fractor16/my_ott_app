import '../entities/carousel.dart';

abstract class VideosRepository {
  Future<List<Carousel>> getCarousels();
}
