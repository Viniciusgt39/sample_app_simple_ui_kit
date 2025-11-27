import 'package:flutter/material.dart';
import '../../features/login/factory/login_factory.dart';
import '../../features/home/factory/home_factory.dart';
import 'app_routes.dart';

/// Gerenciador de rotas
class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => LoginFactory.create());

      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => HomeFactory.create());

    // TODO: Adicionar Details e Settings depois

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