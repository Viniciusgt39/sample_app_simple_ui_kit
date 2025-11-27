import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../design_system/tokens/app_spacing.dart';
import '../../../design_system/components/app_button.dart';
import '../../../design_system/components/app_input.dart';
import '../../../design_system/components/app_card.dart';
import '../../../design_system/components/app_banner.dart';
import '../coordinator/settings_coordinator.dart';
import '../viewmodel/settings_viewmodel.dart';

/// Tela de Configurações
class SettingsPage extends StatelessWidget {
  final SettingsCoordinator coordinator;

  const SettingsPage({
    super.key,
    required this.coordinator,
  });

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<SettingsViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Configurações'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Configurações',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: AppSpacing.xl),

            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Cidade Padrão',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Define a cidade que será buscada por padrão',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppInput(
                    label: 'Nome da Cidade',
                    placeholder: 'Ex: Rio de Janeiro',
                    controller: viewModel.cityController,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppButton(
                    text: 'Salvar',
                    onPressed: () {
                      viewModel.saveDefaultCity();
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Configuração salva!'),
                          duration: Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            AppBanner(
              message: 'Cidade padrão atual: ${viewModel.defaultCity}',
              type: AppBannerType.info,
            ),
          ],
        ),
      ),
    );
  }
}