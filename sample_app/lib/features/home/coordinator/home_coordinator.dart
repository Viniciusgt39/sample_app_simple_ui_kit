import 'package:flutter/material.dart';
import '../../../data/models/weather_model.dart';

/// Coordinator da tela Home (gerencia navegação)
class HomeCoordinator {
  // Navega para tela de detalhes
  void navigateToDetails(BuildContext context, WeatherModel weather) {
    Navigator.pushNamed(
      context,
      '/details',
      arguments: weather, // Passa dados do clima
    );
  }

  // Navega para configurações
  void navigateToSettings(BuildContext context) {
    Navigator.pushNamed(context, '/settings');
  }
}