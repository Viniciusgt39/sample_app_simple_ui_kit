import 'package:flutter/material.dart';
import '../../../design_system/tokens/app_spacing.dart';
import '../../../design_system/tokens/app_colors.dart';
import '../../../design_system/components/app_button.dart';
import '../../../design_system/components/app_input.dart';
import '../../../design_system/components/app_password_input.dart';
import '../../../design_system/components/app_banner.dart';
import '../../../design_system/components/app_card.dart';
import '../../../design_system/components/app_checkbox.dart';
import '../../../design_system/components/app_radio.dart';
import '../../../design_system/components/app_switch.dart';
import '../../../design_system/tokens/app_typography.dart';

class ShowcasePage extends StatefulWidget {
  const ShowcasePage({super.key});

  @override
  State<ShowcasePage> createState() => _ShowcasePageState();
}

class _ShowcasePageState extends State<ShowcasePage> {
  // Estados para os seletores
  bool _checkbox1 = false;
  bool _checkbox2 = true;
  String _radioValue = 'option1';
  bool _switch1 = false;
  bool _switch2 = true;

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
                const Text('Primary Buttons', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    AppButton(text: 'Large', size: AppButtonSize.large, onPressed: () {}),
                    AppButton(text: 'Medium', size: AppButtonSize.medium, onPressed: () {}),
                    AppButton(text: 'Small', size: AppButtonSize.small, onPressed: () {}),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                const Text('Com Ícone', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    AppButton(text: 'Button', icon: Icons.add, onPressed: () {}),
                    AppButton(text: 'Button', icon: Icons.arrow_forward, iconRight: true, onPressed: () {}),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                const Text('Secondary Buttons', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    AppButton(text: 'Large', type: AppButtonType.secondary, size: AppButtonSize.large, onPressed: () {}),
                    AppButton(text: 'Medium', type: AppButtonType.secondary, size: AppButtonSize.medium, onPressed: () {}),
                    AppButton(text: 'Small', type: AppButtonType.secondary, size: AppButtonSize.small, onPressed: () {}),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                const Text('Disabled', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    AppButton(text: 'Disabled', onPressed: null),
                    AppButton(text: 'Disabled', type: AppButtonType.secondary, onPressed: null),
                  ],
                ),
              ],
            ),

            // Seção de Inputs
            _buildSection(
              context,
              title: 'Input Fields',
              children: [
                const Text('Default', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                const AppInput(label: 'Label', placeholder: 'Placeholder'),
                const SizedBox(height: AppSpacing.md),
                const Text('With Text', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                AppInput(label: 'Label', controller: TextEditingController(text: 'Text')),
                const SizedBox(height: AppSpacing.md),
                const Text('With Helper', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                const AppInput(label: 'Label', placeholder: 'Placeholder', helperText: 'This is a helpful message'),
                const SizedBox(height: AppSpacing.md),
                const Text('With Error', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                AppInput(label: 'Label', controller: TextEditingController(text: 'Text'), errorText: 'This is an error message'),
                const SizedBox(height: AppSpacing.md),
                const Text('Text Area', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                const AppInput(label: 'Label', placeholder: 'Lorem ipsum...', maxLines: 4),
                const SizedBox(height: AppSpacing.md),
                const Text('Password', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                const AppPasswordInput(label: 'Password', placeholder: 'Placeholder'),
              ],
            ),

            // Seção de Banners
            _buildSection(
              context,
              title: 'Banners & Notifications',
              children: [
                const Text('Small Banners', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                const AppBanner(message: 'This is a warning message', type: AppBannerType.info),
                const SizedBox(height: AppSpacing.sm),
                const AppBanner(message: 'This is a warning message', type: AppBannerType.success),
                const SizedBox(height: AppSpacing.sm),
                const AppBanner(message: 'This is a warning message', type: AppBannerType.warning),
                const SizedBox(height: AppSpacing.sm),
                const AppBanner(message: 'This is an error message', type: AppBannerType.error),
                const SizedBox(height: AppSpacing.md),
                const Text('Large Banners', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                const AppBanner(title: 'Title', message: 'This is an informative message', type: AppBannerType.info, size: AppBannerSize.large),
                const SizedBox(height: AppSpacing.sm),
                const AppBanner(title: 'Title', message: 'This is an informative message', type: AppBannerType.success, size: AppBannerSize.large),
                const SizedBox(height: AppSpacing.md),
                const Text('Dismissible', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                AppBanner(
                  title: 'Title',
                  message: 'This is an informative message',
                  type: AppBannerType.warning,
                  size: AppBannerSize.large,
                  dismissible: true,
                  onDismiss: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Banner dismissed')));
                  },
                ),
              ],
            ),

            // Seção de Cards
            _buildSection(
              context,
              title: 'Cards',
              children: [
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Card Title', style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.bold)),
                      const SizedBox(height: AppSpacing.xs),
                      Text('This is a card component with some content inside. It has rounded corners, a border, and subtle shadow.', style: Theme.of(context).textTheme.bodyMedium),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppCard(
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Card tapped!')));
                  },
                  child: Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                        child: const Icon(Icons.touch_app, color: AppColors.primary),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Tappable Card', style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            Text('Tap me to see interaction', style: Theme.of(context).textTheme.bodySmall),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.gray400),
                    ],
                  ),
                ),
              ],
            ),

            // Seção de Seletores
            _buildSection(
              context,
              title: 'Selectors',
              children: [
                const Text('Checkbox', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    AppCheckbox(
                      value: _checkbox1,
                      onChanged: (val) => setState(() => _checkbox1 = val!),
                      label: 'Option 1',
                    ),
                    const SizedBox(width: AppSpacing.xl),
                    AppCheckbox(
                      value: _checkbox2,
                      onChanged: (val) => setState(() => _checkbox2 = val!),
                      label: 'Option 2',
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),

                const Text('Radio Button', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    AppRadio(
                      value: 'option1',
                      groupValue: _radioValue,
                      onChanged: (val) => setState(() => _radioValue = val!),
                      label: 'Option 1',
                    ),
                    const SizedBox(width: AppSpacing.xl),
                    AppRadio(
                      value: 'option2',
                      groupValue: _radioValue,
                      onChanged: (val) => setState(() => _radioValue = val!),
                      label: 'Option 2',
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),

                const Text('Toggle Switch', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Text(
                      'Off',
                      style: AppTypography.bodyMedium.copyWith(
                        color: _switch1 ? AppColors.textDisabled : AppColors.textBody,
                        fontWeight: _switch1 ? FontWeight.normal : FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    AppSwitch(
                      value: _switch1,
                      onChanged: (val) => setState(() => _switch1 = val),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      'On',
                      style: AppTypography.bodyMedium.copyWith(
                        color: _switch1 ? AppColors.textBody : AppColors.textDisabled,
                        fontWeight: _switch1 ? FontWeight.w600 : FontWeight.normal,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(BuildContext context, {required String title, required List<Widget> children}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: Theme.of(context).textTheme.displaySmall),
        const SizedBox(height: AppSpacing.md),
        ...children,
        const SizedBox(height: AppSpacing.xl),
      ],
    );
  }
}