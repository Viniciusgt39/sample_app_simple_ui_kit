import 'package:flutter/material.dart';
import '../../features/login/factory/login_factory.dart';
import '../../features/home/factory/home_factory.dart';
import '../../data/models/weather_model.dart';
import '../../features/details/factory/details_factory.dart';
import 'app_routes.dart';
import '../../features/settings/factory/settings_factory.dart';

/// Gerenciador de rotas
class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => LoginFactory.create());

      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => HomeFactory.create());

      case AppRoutes.details:
        final weather = settings.arguments as WeatherModel;
        return MaterialPageRoute(
          builder: (_) => DetailsFactory.create(weather),
        );

      case AppRoutes.settings:
        return MaterialPageRoute(builder: (_) => SettingsFactory.create());


      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Erro')),
        body: const Center(child: Text('Página não encontrada')),
      ),
    );
  }
}