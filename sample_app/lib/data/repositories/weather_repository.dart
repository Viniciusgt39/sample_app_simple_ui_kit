import '../models/weather_model.dart';
import '../services/weather_service.dart';

/// Repositório que abstrai acesso aos dados de clima
/// (Camada entre ViewModel e Service)
class WeatherRepository {
  final WeatherService _service;

  WeatherRepository({WeatherService? service})
      : _service = service ?? WeatherService();

  Future<WeatherModel> getWeatherByCity(String cityName) async {
    return await _service.getWeatherByCity(cityName);
  }
}