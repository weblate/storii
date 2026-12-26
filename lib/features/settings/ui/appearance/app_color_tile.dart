import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/constants.dart';
import 'package:storii/app/config/theme.dart';
import 'package:storii/app/init.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/features/settings/ui/appearance/scheme_variant_dropdown.dart';
import 'package:storii/shared/helpers/extensions.dart';
import 'package:storii/shared/widgets/app_bottom_sheet.dart';
import 'package:storii/shared/widgets/app_buttons.dart';

class AppColorTile extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final appColor = ref.watch(appColorProvider);
    final systemTheme = ref.watch(useDynamicColorProvider);
    final isDefault = appColor == appPrimaryColor;

    return ListTile(
      enabled: !systemTheme,
      title: Text(l10n.appColor),
      subtitle: Text(
        isDefault ? l10n.defaultWord : appColor.toHexNoAlpha(addHash: true),
      ),
      trailing: SizedBox(
        width: 60,
        height: 40,
        child: Container(
          margin: const .all(4),
          decoration: BoxDecoration(
            color: isDefault ? Colors.transparent : appColor,
            borderRadius: .circular(kRadiusXl),
            border: Border.all(
              color: isDefault
                  ? Theme.of(context).colorScheme.outline
                  : Colors.transparent,
              width: 2,
            ),
          ),
          child: isDefault
              ? const Icon(Icons.color_lens_outlined, size: 24)
              : null,
        ),
      ),
      onTap: () {
        AppBottomSheet.show(
          context,
          title: l10n.appColor,
          body: const _AppColorSheet(),
        );
      },
    );
  }
}

class _AppColorSheet extends ConsumerStatefulWidget {
  const new();

  @override
  ConsumerState<_AppColorSheet> createState() => _AppColorSheetState();
}

class _AppColorSheetState extends ConsumerState<_AppColorSheet> {
  late TextEditingController _controller;
  late Color _previewColor;
  late DynamicSchemeVariant _selectedVariant;
  String? _error;

  @override
  void initState() {
    super.initState();
    _previewColor = ref.read(appColorProvider);
    _selectedVariant = ref.read(schemeVariantProvider);
    _controller = TextEditingController(text: _previewColor.toHexNoAlpha());
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onColorChanged(Color color) {
    setState(() {
      _previewColor = color;
      _error = null;
      _controller.text = color.toHexNoAlpha();
    });
  }

  void _onHexChanged(String value) {
    setState(() {
      _error = null;
      try {
        _previewColor = ColorExtensions.fromHex(value);
      } catch (_) {
        _error = l10n.invalidHex;
      }
    });
  }

  ColorScheme _scheme(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return ColorScheme.fromSeed(
      seedColor: _previewColor,
      brightness: brightness,
      dynamicSchemeVariant: _selectedVariant,
      surface: getSurfaceColor(_previewColor, brightness),
    );
  }

  Future<void> _save() async {
    if (_error != null) return;
    await ref.read(appSettingsProvider.notifier).setAppColor(_previewColor);
    await ref
        .read(appSettingsProvider.notifier)
        .setSchemeVariant(_selectedVariant);
    await ref.read(appSettingsProvider.notifier).setUseDynamicColor(false);
    if (!mounted) return;
    Navigator.pop(context);
  }

  Future<void> _resetToDefault() async {
    await ref.read(appSettingsProvider.notifier).setAppColor(appPrimaryColor);
    await ref.read(appSettingsProvider.notifier).setSchemeVariant(.fidelity);
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final scheme = _scheme(context);

    return Padding(
      padding: const .symmetric(horizontal: 24),
      child: Column(
        mainAxisSize: .min,
        spacing: 16,
        children: [
          TextField(
            controller: _controller,
            decoration: InputDecoration(
              labelText: l10n.hexColor,
              hintText: 'AAAAFF',
              errorText: _error,
              prefixText: '#',
              helperText: l10n.hexFormatHint,
              suffixIcon: Container(
                margin: const .only(right: 12),
                decoration: BoxDecoration(color: _previewColor, shape: .circle),
              ),
              suffixIconConstraints: const .new(maxWidth: 48, maxHeight: 48),
            ),
            onChanged: _onHexChanged,
          ),
          SizedBox(
            width: double.infinity,
            child: ColorPicker(
              color: _previewColor,
              onColorChanged: _onColorChanged,
              padding: .zero,
              showColorName: true,
              enableShadesSelection: false,
              pickersEnabled: const {
                .wheel: true,
                .primary: false,
                .accent: false,
              },
            ),
          ),
          SchemeVariantDropdown(
            selectedVariant: _selectedVariant,
            onChanged: (v) => setState(() => _selectedVariant = v),
          ),
          Container(
            padding: const .all(16),
            decoration: BoxDecoration(
              color: scheme.surface,
              border: .all(width: 2, color: scheme.outline),
              borderRadius: .circular(kRadius),
            ),
            child: Column(
              spacing: 8,
              children: [
                Text(
                  l10n.themePreview,
                  style: textTheme.bodyMedium?.copyWith(
                    color: scheme.onSurfaceVariant,
                    fontWeight: .bold,
                  ),
                ),
                Row(
                  spacing: 12,
                  mainAxisAlignment: .center,
                  children: [
                    _PreviewDot(
                      color: scheme.primary,
                      label: l10n.primary,
                      outline: scheme.primaryContainer,
                    ),
                    _PreviewDot(
                      color: scheme.secondary,
                      label: l10n.secondary,
                      outline: scheme.secondaryContainer,
                    ),
                    _PreviewDot(
                      color: scheme.tertiary,
                      label: l10n.tertiary,
                      outline: scheme.tertiaryContainer,
                    ),
                    _PreviewDot(
                      color: scheme.error,
                      label: l10n.error,
                      outline: scheme.errorContainer,
                    ),
                  ],
                ),
              ],
            ),
          ),
          Column(
            mainAxisSize: .min,
            children: [
              SizedBox(
                width: double.infinity,
                child: AppTextButton(
                  onPressed: _resetToDefault,
                  text: l10n.resetToDefault,
                ),
              ),
              SizedBox(
                width: double.infinity,
                child: AppFilledButton(
                  onPressed: _error == null ? _save : null,
                  text: l10n.save,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PreviewDot extends StatelessWidget {
  const new({required this.color, required this.label, required this.outline});

  final Color color;
  final Color outline;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: .min,
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: color,
            shape: .circle,
            border: .all(color: outline, width: 4),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: Theme.of(context).textTheme.labelSmall),
      ],
    );
  }
}
