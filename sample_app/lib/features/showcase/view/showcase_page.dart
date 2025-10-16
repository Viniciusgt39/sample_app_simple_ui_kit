import 'package:flutter/material.dart';
import '../../../design_system/tokens/app_spacing.dart';
import '../../../design_system/components/app_button.dart';
import '../../../design_system/components/app_input.dart';
import '../../../design_system/components/app_password_input.dart';

class ShowcasePage extends StatelessWidget {
  const ShowcasePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Simple UI Kit'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Design System Showcase',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              'Este app demonstra os componentes do Simple UI Kit.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: AppSpacing.xl),

            // Seção de Botões
            _buildSection(
              context,
              title: 'Botões',
              children: [
                // Primary Buttons
                const Text('Primary Buttons', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    AppButton(
                      text: 'Large',
                      size: AppButtonSize.large,
                      onPressed: () {},
                    ),
                    AppButton(
                      text: 'Medium',
                      size: AppButtonSize.medium,
                      onPressed: () {},
                    ),
                    AppButton(
                      text: 'Small',
                      size: AppButtonSize.small,
                      onPressed: () {},
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),

                // Primary com ícone
                const Text('Com Ícone', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    AppButton(
                      text: 'Button',
                      icon: Icons.add,
                      onPressed: () {},
                    ),
                    AppButton(
                      text: 'Button',
                      icon: Icons.arrow_forward,
                      iconRight: true,
                      onPressed: () {},
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),

                // Secondary Buttons
                const Text('Secondary Buttons', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    AppButton(
                      text: 'Large',
                      type: AppButtonType.secondary,
                      size: AppButtonSize.large,
                      onPressed: () {},
                    ),
                    AppButton(
                      text: 'Medium',
                      type: AppButtonType.secondary,
                      size: AppButtonSize.medium,
                      onPressed: () {},
                    ),
                    AppButton(
                      text: 'Small',
                      type: AppButtonType.secondary,
                      size: AppButtonSize.small,
                      onPressed: () {},
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),

                // Disabled
                const Text('Disabled', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    AppButton(
                      text: 'Disabled',
                      onPressed: null, // null = disabled
                    ),
                    AppButton(
                      text: 'Disabled',
                      type: AppButtonType.secondary,
                      onPressed: null,
                    ),
                  ],
                ),
              ],
            ),
            // Seção de Inputs
            _buildSection(
              context,
              title: 'Input Fields',
              children: [
                // Input default
                const Text('Default', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                const AppInput(
                  label: 'Label',
                  placeholder: 'Placeholder',
                ),
                const SizedBox(height: AppSpacing.md),

                // Input com texto
                const Text('With Text', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                AppInput(
                  label: 'Label',
                  controller: TextEditingController(text: 'Text'),
                ),
                const SizedBox(height: AppSpacing.md),

                // Input com helper
                const Text('With Helper', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                const AppInput(
                  label: 'Label',
                  placeholder: 'Placeholder',
                  helperText: 'This is a helpful message',
                ),
                const SizedBox(height: AppSpacing.md),

                // Input com erro
                const Text('With Error', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                AppInput(
                  label: 'Label',
                  controller: TextEditingController(text: 'Text'),
                  errorText: 'This is an error message',
                ),
                const SizedBox(height: AppSpacing.md),

                // Text Area
                const Text('Text Area', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                const AppInput(
                  label: 'Label',
                  placeholder: 'Lorem ipsum...',
                  maxLines: 4,
                ),
                const SizedBox(height: AppSpacing.md),

                // Password
                const Text('Password', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                const AppPasswordInput(
                  label: 'Password',
                  placeholder: 'Placeholder',
                ),
              ],
            ),
          ],

        ),
      ),
    );
  }

  Widget _buildSection(
      BuildContext context, {
        required String title,
        required List<Widget> children,
      }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.displaySmall,
        ),
        const SizedBox(height: AppSpacing.md),
        ...children,
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }
}