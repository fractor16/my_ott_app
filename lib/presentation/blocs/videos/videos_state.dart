import 'package:equatable/equatable.dart';
import '../../../domain/entities/carousel.dart';

abstract class VideosState extends Equatable {
  @override
  List<Object?> get props => [];
}

class VideosInitial extends VideosState {}

class VideosLoading extends VideosState {}

class VideosLoaded extends VideosState {
  final List<Carousel> carousels;
  VideosLoaded(this.carousels);

  @override
  List<Object?> get props => [carousels];
}

class VideosError extends VideosState {
  final String message;
  VideosError(this.message);

  @override
  List<Object?> get props => [message];
}
