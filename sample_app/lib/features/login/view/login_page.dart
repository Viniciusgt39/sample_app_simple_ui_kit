import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../design_system/tokens/app_spacing.dart';
import '../../../design_system/components/app_button.dart';
import '../../../design_system/components/app_input.dart';
import '../../../design_system/components/app_banner.dart';
import '../../../core/utils/view_state.dart';
import '../coordinator/login_coordinator.dart';
import '../viewmodel/login_viewmodel.dart';

/// Tela de Login
class LoginPage extends StatelessWidget {
  final LoginCoordinator coordinator;

  const LoginPage({
    super.key,
    required this.coordinator,
  });

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<LoginViewModel>();

    // Listener para navegar após sucesso
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (viewModel.state == ViewState.success) {
        coordinator.navigateToHome(context);
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Logo/Título
              Icon(
                Icons.wb_sunny,
                size: 80,
                color: Theme.of(context).primaryColor,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Weather App',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.displayMedium,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Previsão do tempo em tempo real',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: AppSpacing.xl),

              // Banner de erro
              if (viewModel.state == ViewState.error)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: AppBanner(
                    message: viewModel.errorMessage ?? 'Erro desconhecido',
                    type: AppBannerType.error,
                  ),
                ),

              // Input de nome
              AppInput(
                label: 'Seu nome',
                placeholder: 'Digite seu nome',
                controller: viewModel.nameController,
                enabled: viewModel.state != ViewState.loading,
              ),
              const SizedBox(height: AppSpacing.lg),

              // Botão de login
              AppButton(
                text: viewModel.state == ViewState.loading
                    ? 'Entrando...'
                    : 'Entrar',
                size: AppButtonSize.large,
                onPressed: viewModel.state == ViewState.loading
                    ? null
                    : viewModel.login,
              ),

              // Indicador de loading
              if (viewModel.state == ViewState.loading)
                const Padding(
                  padding: EdgeInsets.only(top: AppSpacing.md),
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}