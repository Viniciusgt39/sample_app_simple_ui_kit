/// Configurações da API OpenWeatherMap
class ApiConfig {
  // Sua API key (pegue em: https://openweathermap.org/api)
  static const String apiKey = 'fd3235d2ae015c8c2419aa2544ec6b04';

  static const String baseUrl = 'https://api.openweathermap.org/data/2.5';

  // Endpoints
  static const String weatherEndpoint = '/weather';
  static const String forecastEndpoint = '/forecast';

  // Unidades
  static const String units = 'metric'; // Celsius
  static const String language = 'pt_br';
}