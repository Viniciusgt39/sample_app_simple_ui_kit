import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../coordinator/login_coordinator.dart';
import '../view/login_page.dart';
import '../viewmodel/login_viewmodel.dart';

/// Factory que cria a cena de Login
class LoginFactory {
  static Widget create() {
    final viewModel = LoginViewModel();
    final coordinator = LoginCoordinator();

    return ChangeNotifierProvider<LoginViewModel>.value(
      value: viewModel,
      child: LoginPage(coordinator: coordinator),
    );
  }
}