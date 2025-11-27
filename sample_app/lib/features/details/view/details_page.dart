import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../design_system/tokens/app_colors.dart';
import '../../../design_system/tokens/app_spacing.dart';
import '../../../design_system/components/app_card.dart';
import '../coordinator/details_coordinator.dart';
import '../viewmodel/details_viewmodel.dart';

/// Tela de Detalhes do Clima
class DetailsPage extends StatelessWidget {
  final DetailsCoordinator coordinator;

  const DetailsPage({
    super.key,
    required this.coordinator,
  });

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<DetailsViewModel>();
    final weather = viewModel.weather;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detalhes'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Card principal
            AppCard(
              child: Column(
                children: [
                  // Cidade
                  Text(
                    weather.cityName,
                    style: Theme.of(context).textTheme.displayMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    viewModel.formattedDateTime,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // Ícone
                  Image.network(
                    weather.iconUrl,
                    width: 120,
                    height: 120,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.wb_cloudy, size: 120);
                    },
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // Temperatura
                  Text(
                    weather.temperatureFormatted,
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                      color: AppColors.primary,
                      fontSize: 64,
                    ),
                  ),
                  Text(
                    weather.description.toUpperCase(),
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // Card de informações detalhadas
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Informações Detalhadas',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _DetailRow(
                    icon: Icons.thermostat,
                    label: 'Temperatura',
                    value: weather.temperatureFormatted,
                  ),
                  const Divider(height: AppSpacing.lg),
                  _DetailRow(
                    icon: Icons.water_drop,
                    label: 'Umidade',
                    value: '${weather.humidity}%',
                  ),
                  const Divider(height: AppSpacing.lg),
                  _DetailRow(
                    icon: Icons.air,
                    label: 'Velocidade do Vento',
                    value: '${weather.windSpeed.toStringAsFixed(1)} m/s',
                  ),
                  const Divider(height: AppSpacing.lg),
                  _DetailRow(
                    icon: Icons.wb_sunny,
                    label: 'Condição',
                    value: weather.description,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Linha de detalhe (ícone + label + valor)
class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: AppColors.primary, size: 32),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.gray400,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}