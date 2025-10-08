import '../entities/carousel.dart';
import '../repositories/videos_repository.dart';

class GetCarouselsUseCase {
  final VideosRepository repository;

  GetCarouselsUseCase(this.repository);

  Future<List<Carousel>> call() async {
    return await repository.getCarousels();
  }
}
