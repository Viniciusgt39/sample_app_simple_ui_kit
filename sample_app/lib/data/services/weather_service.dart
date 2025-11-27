import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../core/network/api_config.dart';
import '../models/weather_model.dart';

/// Serviço que faz chamadas para a API do OpenWeatherMap
class WeatherService {
  final http.Client _client;

  WeatherService({http.Client? client}) : _client = client ?? http.Client();

  /// Busca clima por nome da cidade
  Future<WeatherModel> getWeatherByCity(String cityName) async {
    try {
      final url = Uri.parse(
        '${ApiConfig.baseUrl}${ApiConfig.weatherEndpoint}'
            '?q=$cityName'
            '&appid=${ApiConfig.apiKey}'
            '&units=${ApiConfig.units}'
            '&lang=${ApiConfig.language}',
      );

      final response = await _client.get(url);

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);
        return WeatherModel.fromJson(json);
      } else if (response.statusCode == 404) {
        throw Exception('Cidade não encontrada');
      } else {
        throw Exception('Erro ao buscar clima: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erro de conexão: $e');
    }
  }
}