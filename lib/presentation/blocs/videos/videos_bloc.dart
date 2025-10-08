import 'package:bloc/bloc.dart';
import 'videos_event.dart';
import 'videos_state.dart';
import '../../../domain/usecases/get_carousels_usecase.dart';

class VideosBloc extends Bloc<VideosEvent, VideosState> {
  final GetCarouselsUseCase getCarousels;

  VideosBloc({required this.getCarousels}) : super(VideosInitial()) {
    on<LoadCarouselsEvent>(_onLoad);
  }

  Future<void> _onLoad(
      LoadCarouselsEvent event, Emitter<VideosState> emit) async {
    try {
      emit(VideosLoading());
      final carousels = await getCarousels();
      emit(VideosLoaded(carousels));
    } catch (e) {
      emit(VideosError('Failed to load data: ${e.toString()}'));
    }
  }
}
