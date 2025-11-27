import 'package:flutter/material.dart';

/// ViewModel da tela de Configurações
class SettingsViewModel extends ChangeNotifier {
  // Cidade padrão
  String _defaultCity = 'São Paulo';
  String get defaultCity => _defaultCity;

  final TextEditingController cityController = TextEditingController();

  SettingsViewModel() {
    cityController.text = _defaultCity;
  }

  // Salva cidade padrão
  void saveDefaultCity() {
    final city = cityController.text.trim();
    if (city.isNotEmpty) {
      _defaultCity = city;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    cityController.dispose();
    super.dispose();
  }
}