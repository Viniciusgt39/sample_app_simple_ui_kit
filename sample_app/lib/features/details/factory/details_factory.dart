import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/models/weather_model.dart';
import '../coordinator/details_coordinator.dart';
import '../view/details_page.dart';
import '../viewmodel/details_viewmodel.dart';

/// Factory da tela de Detalhes
class DetailsFactory {
  static Widget create(WeatherModel weather) {
    final viewModel = DetailsViewModel(weather: weather);
    final coordinator = DetailsCoordinator();

    return ChangeNotifierProvider<DetailsViewModel>.value(
      value: viewModel,
      child: DetailsPage(coordinator: coordinator),
    );
  }
}