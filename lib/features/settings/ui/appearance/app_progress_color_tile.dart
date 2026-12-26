import 'package:flex_color_picker/flex_color_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/constants.dart';
import 'package:storii/app/config/theme.dart';
import 'package:storii/app/init.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/shared/helpers/extensions.dart';
import 'package:storii/shared/widgets/app_bottom_sheet.dart';
import 'package:storii/shared/widgets/app_buttons.dart';

class AppProgressColorTile extends ConsumerWidget {
  const new({super.key, required this.isCompleted});

  final bool isCompleted;

  Color get _defaultColor =>
      isCompleted ? defaultCompletedColor : defaultInProgressColor;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final color = isCompleted
        ? ref.watch(completedColorProvider)
        : ref.watch(inProgressColorProvider);
    final isDefault = color == _defaultColor;
    final title = isCompleted ? l10n.completedColor : l10n.inProgressColor;

    return ListTile(
      title: Text(title),
      subtitle: Text(
        isDefault ? l10n.defaultWord : color.toHexNoAlpha(addHash: true),
      ),
      trailing: SizedBox(
        width: 60,
        height: 40,
        child: Container(
          margin: const .all(4),
          decoration: BoxDecoration(
            color: color,
            borderRadius: .circular(kRadiusXl),
            border: .all(color: Colors.transparent, width: 2),
          ),
        ),
      ),
      onTap: () {
        AppBottomSheet.show(
          context,
          title: title,
          body: _AppProgressColorSheet(isCompleted: isCompleted),
        );
      },
    );
  }
}

class _AppProgressColorSheet extends ConsumerStatefulWidget {
  const new({required this.isCompleted});

  final bool isCompleted;

  @override
  ConsumerState<_AppProgressColorSheet> createState() =>
      _AppProgressColorSheetState();
}

class _AppProgressColorSheetState
    extends ConsumerState<_AppProgressColorSheet> {
  late TextEditingController _controller;
  late Color _previewColor;
  String? _error;

  Color get _defaultColor =>
      widget.isCompleted ? defaultCompletedColor : defaultInProgressColor;

  @override
  void initState() {
    super.initState();
    _previewColor = widget.isCompleted
        ? ref.read(completedColorProvider)
        : ref.read(inProgressColorProvider);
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

  Future<void> _save() async {
    if (_error != null) return;
    await _setColor(ref, _previewColor);
    if (!mounted) return;
    Navigator.pop(context);
  }

  Future<void> _resetToDefault() async {
    await _setColor(ref, _defaultColor);
    if (!mounted) return;
    Navigator.pop(context);
  }

  Future<void> _setColor(WidgetRef ref, Color color) => widget.isCompleted
      ? ref.read(appSettingsProvider.notifier).setCompletedColor(color)
      : ref.read(appSettingsProvider.notifier).setInProgressColor(color);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: 24),
      child: Column(
        mainAxisSize: .min,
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
          const SizedBox(height: 16),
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
          const SizedBox(height: 16),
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
    );
  }
}
