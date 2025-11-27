import 'package:flutter/material.dart';
import '../../../core/utils/view_state.dart';
import '../../../data/models/weather_model.dart';
import '../../../data/repositories/weather_repository.dart';

/// ViewModel da tela Home
class HomeViewModel extends ChangeNotifier {
  final WeatherRepository _repository;

  HomeViewModel({required WeatherRepository repository})
      : _repository = repository;

  // Estado da view
  ViewState _state = ViewState.initial;
  ViewState get state => _state;

  // Dados do clima
  WeatherModel? _weather;
  WeatherModel? get weather => _weather;

  // Mensagem de erro
  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  // Controller do input de busca
  final TextEditingController searchController = TextEditingController();

  // Busca clima por cidade
  Future<void> searchWeather() async {
    final city = searchController.text.trim();

    if (city.isEmpty) {
      _errorMessage = 'Digite o nome de uma cidade';
      _state = ViewState.error;
      notifyListeners();
      return;
    }

    // Loading
    _state = ViewState.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      // Busca na API
      _weather = await _repository.getWeatherByCity(city);
      _state = ViewState.success;
    } catch (e) {
      _errorMessage = e.toString().replaceAll('Exception: ', '');
      _state = ViewState.error;
      _weather = null;
    }

    notifyListeners();
  }

  // Limpa erro
  void clearError() {
    if (_state == ViewState.error) {
      _state = ViewState.initial;
      _errorMessage = null;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}