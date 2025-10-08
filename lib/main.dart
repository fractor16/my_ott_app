import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_ott_app/presentation/blocs/videos/videos_event.dart';
import 'presentation/pages/home_page.dart';
import 'presentation/blocs/videos/videos_bloc.dart';
import 'data/repositories/videos_repository_impl.dart';
import 'data/datasources/local_videos_datasource.dart';
import 'domain/usecases/get_carousels_usecase.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final localDataSource = LocalVideosDataSource();
  final repository = VideosRepositoryImpl(localDataSource);
  final getCarousels = GetCarouselsUseCase(repository);

  runApp(MyApp(getCarousels: getCarousels));
}

class MyApp extends StatelessWidget {
  final GetCarouselsUseCase getCarousels;
  const MyApp({Key? key, required this.getCarousels}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider.value(
      value: getCarousels,
      child: BlocProvider(
        create: (_) =>
            VideosBloc(getCarousels: getCarousels)..add(LoadCarouselsEvent()),
        child: MaterialApp(
          title: 'OTT Prototype',
          debugShowCheckedModeBanner: false,
          theme: ThemeData.dark().copyWith(
            scaffoldBackgroundColor: Colors.black,
            visualDensity: VisualDensity.adaptivePlatformDensity,
          ),
          home: HomePage(),
        ),
      ),
    );
  }
}
