import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../coordinator/settings_coordinator.dart';
import '../view/settings_page.dart';
import '../viewmodel/settings_viewmodel.dart';

/// Factory da tela de Configurações
class SettingsFactory {
  static Widget create() {
    final viewModel = SettingsViewModel();
    final coordinator = SettingsCoordinator();

    return ChangeNotifierProvider<SettingsViewModel>.value(
      value: viewModel,
      child: SettingsPage(coordinator: coordinator),
    );
  }
}