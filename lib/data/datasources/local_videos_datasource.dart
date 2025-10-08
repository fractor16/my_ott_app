import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../../domain/entities/carousel.dart' as ent;
import '../models/carousel_model.dart';

abstract class ILocalVideosDataSource {
  Future<List<ent.Carousel>> getCarousels();
}

class LocalVideosDataSource implements ILocalVideosDataSource {
  @override
  Future<List<ent.Carousel>> getCarousels() async {
    final jsonString = await rootBundle.loadString('assets/mock_data.json');
    final Map<String, dynamic> decoded = json.decode(jsonString);
    final List<dynamic> list = decoded['carousels'] ?? [];
    final models = list.map((e) => CarouselModel.fromJson(e)).toList();
    return models.map((m) => m.toEntity()).toList();
  }
}
