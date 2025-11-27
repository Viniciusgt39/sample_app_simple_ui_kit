import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../data/repositories/weather_repository.dart';
import '../coordinator/home_coordinator.dart';
import '../view/home_page.dart';
import '../viewmodel/home_viewmodel.dart';

/// Factory que cria toda a estrutura da cena de Home (MVVM-C)
/// Responsável por instanciar e conectar: Repository → ViewModel → Coordinator → View
class HomeFactory {
  static Widget create() {
    // 1. Criar Repository
    final repository = WeatherRepository();

    // 2. Criar ViewModel com o Repository
    final viewModel = HomeViewModel(repository: repository);

    // 3. Criar Coordinator
    final coordinator = HomeCoordinator();

    // 4. Retornar View com ViewModel injetado via Provider
    return ChangeNotifierProvider<HomeViewModel>.value(
      value: viewModel,
      child: HomePage(coordinator: coordinator),
    );
  }
}