import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/constants.dart';
import 'package:storii/app/init.dart';
import 'package:storii/shared/helpers/extensions.dart';

class SchemeVariantDropdown extends StatelessWidget {
  const new({
    required this.selectedVariant,
    required this.onChanged,
    super.key,
  });

  final DynamicSchemeVariant selectedVariant;
  final ValueChanged<DynamicSchemeVariant> onChanged;

  static const List<DynamicSchemeVariant> _variants = [
    .tonalSpot,
    .fidelity,
    .monochrome,
    .neutral,
    .vibrant,
    .expressive,
  ];

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return LayoutBuilder(
      builder: (context, constraints) {
        return DropdownMenu<DynamicSchemeVariant>(
          width: constraints.maxWidth,
          initialSelection: selectedVariant,
          expandedInsets: .zero,
          requestFocusOnTap: false,
          label: Text(l10n.schemeVariant),
          menuHeight: 320,
          menuStyle: MenuStyle(
            shape: WidgetStatePropertyAll(
              RoundedRectangleBorder(borderRadius: .circular(kRadiusLg)),
            ),
            padding: const WidgetStatePropertyAll(.zero),
          ),
          onSelected: (v) {
            if (v == null) return;
            onChanged(v);
          },
          dropdownMenuEntries: _variants.map((v) {
            final selected = selectedVariant == v;
            return DropdownMenuEntry<DynamicSchemeVariant>(
              value: v,
              label: v.label,
              style: MenuItemButton.styleFrom(
                backgroundColor: selected
                    ? scheme.secondaryContainer.withValues(alpha: 0.55)
                    : null,
                foregroundColor: selected
                    ? scheme.onSecondaryContainer
                    : scheme.onSurface,
                padding: const .symmetric(horizontal: 14, vertical: 12),
              ),
              trailingIcon: selected
                  ? Icon(Icons.check_rounded, color: scheme.primary)
                  : null,
            );
          }).toList(),
        );
      },
    );
  }
}
