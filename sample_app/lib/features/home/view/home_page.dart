import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../design_system/tokens/app_colors.dart';
import '../../../design_system/tokens/app_spacing.dart';
import '../../../design_system/components/app_button.dart';
import '../../../design_system/components/app_input.dart';
import '../../../design_system/components/app_card.dart';
import '../../../design_system/components/app_banner.dart';
import '../../../core/utils/view_state.dart';
import '../coordinator/home_coordinator.dart';
import '../viewmodel/home_viewmodel.dart';
import '../../../data/models/weather_model.dart';

/// Tela Home - Busca de clima
class HomePage extends StatelessWidget {
  final HomeCoordinator coordinator;

  const HomePage({
    super.key,
    required this.coordinator,
  });

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => coordinator.navigateToSettings(context),
            tooltip: 'Configurações',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Título
            Text(
              'Buscar Clima',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              'Digite o nome de uma cidade',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.xl),

            // Banner de erro
            if (viewModel.state == ViewState.error) ...[
              AppBanner(
                message: viewModel.errorMessage ?? 'Erro desconhecido',
                type: AppBannerType.error,
                dismissible: true,
                onDismiss: viewModel.clearError,
              ),
              const SizedBox(height: AppSpacing.md),
            ],

            // Input de busca
            AppInput(
              label: 'Cidade',
              placeholder: 'Ex: São Paulo',
              controller: viewModel.searchController,
              enabled: viewModel.state != ViewState.loading,
            ),
            const SizedBox(height: AppSpacing.md),

            // Botão buscar
            AppButton(
              text: viewModel.state == ViewState.loading
                  ? 'Buscando...'
                  : 'Buscar',
              size: AppButtonSize.large,
              icon: Icons.search,
              onPressed: viewModel.state == ViewState.loading
                  ? null
                  : viewModel.searchWeather,
            ),
            const SizedBox(height: AppSpacing.xl),

            // Loading
            if (viewModel.state == ViewState.loading)
              const Center(child: CircularProgressIndicator()),

            // Card com resultado
            if (viewModel.state == ViewState.success &&
                viewModel.weather != null)
              _WeatherCard(
                weather: viewModel.weather!,
                onDetailsTap: () {
                  coordinator.navigateToDetails(context, viewModel.weather!);
                },
              ),
          ],
        ),
      ),
    );
  }
}

/// Card que exibe informações do clima
class _WeatherCard extends StatelessWidget {
  final WeatherModel weather;
  final VoidCallback onDetailsTap;

  const _WeatherCard({
    required this.weather,
    required this.onDetailsTap,
  });

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        children: [
          // Cidade
          Text(
            weather.cityName,
            style: Theme.of(context).textTheme.displaySmall,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.sm),

          // Ícone do clima
          Image.network(
            weather.iconUrl,
            width: 100,
            height: 100,
            errorBuilder: (context, error, stackTrace) {
              return const Icon(Icons.wb_cloudy, size: 100);
            },
          ),
          const SizedBox(height: AppSpacing.sm),

          // Temperatura
          Text(
            weather.temperatureFormatted,
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),

          // Descrição
          Text(
            weather.description.toUpperCase(),
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.md),

          // Divisor
          const Divider(),
          const SizedBox(height: AppSpacing.md),

          // Informações extras
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _InfoItem(
                icon: Icons.water_drop,
                label: 'Umidade',
                value: '${weather.humidity}%',
              ),
              _InfoItem(
                icon: Icons.air,
                label: 'Vento',
                value: '${weather.windSpeed.toStringAsFixed(1)} m/s',
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),

          // Botão detalhes
          AppButton(
            text: 'Ver Detalhes',
            type: AppButtonType.secondary,
            icon: Icons.arrow_forward,
            iconRight: true,
            onPressed: onDetailsTap,
          ),
        ],
      ),
    );
  }
}

/// Item de informação (ícone + label + valor)
class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.gray400),
        const SizedBox(height: AppSpacing.xs),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        Text(
          value,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}