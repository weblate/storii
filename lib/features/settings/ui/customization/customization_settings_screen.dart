import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/router.dart';
import 'package:storii/app/init.dart';
import 'package:storii/features/settings/logic/settings_index.dart';
import 'package:storii/features/settings/ui/customization/nav_label_tile.dart';
import 'package:storii/features/settings/ui/customization/reorder_nav_tabs.dart';
import 'package:storii/features/settings/ui/customization/scroll_thumb_tile.dart';
import 'package:storii/features/settings/ui/customization/show_navbar_always_tile.dart';
import 'package:storii/features/settings/ui/customization/startup_nav.dart';
import 'package:storii/features/settings/ui/settings_flash_tile.dart';
import 'package:storii/features/settings/ui/settings_header.dart';
import 'package:storii/features/settings/ui/settings_reset_button.dart';

class CustomizationSettingsTile extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.dashboard_customize_outlined),
      trailing: const Icon(Icons.chevron_right),
      title: Text(l10n.customization),
      onTap: () {
        context.push(AppRoute.customizationSettings.path);
      },
    );
  }
}

class CustomizationSettingsScreen extends StatefulWidget {
  final SettingId? targetId;

  const new({super.key, this.targetId});

  @override
  State<CustomizationSettingsScreen> createState() =>
      _CustomizationSettingsScreenState();
}

class _CustomizationSettingsScreenState
    extends State<CustomizationSettingsScreen> {
  final _targetKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      scrollToTarget(_targetKey);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(
          l10n.customization,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: const [SettingsResetButton(category: .customization)],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SettingsHeader(
              title: l10n.navBar,
              children: [
                FlashTile(
                  isTarget: widget.targetId == .customizationShowNavbar,
                  targetKey: _targetKey,
                  child: const ShowNavbarAlwaysTile(),
                ),
                FlashTile(
                  isTarget: widget.targetId == .customizationStartupNav,
                  targetKey: _targetKey,
                  child: const StartupNavTile(),
                ),
                FlashTile(
                  isTarget: widget.targetId == .customizationReorderNav,
                  targetKey: _targetKey,
                  child: const ReorderNavTabsTile(),
                ),
                FlashTile(
                  isTarget: widget.targetId == .customizationNavLabel,
                  targetKey: _targetKey,
                  child: const NavLabelTile(),
                ),
              ],
            ),
            SettingsHeader(
              title: l10n.lists,
              children: [
                FlashTile(
                  isTarget: widget.targetId == .customizationScrollThumb,
                  targetKey: _targetKey,
                  child: const ScrollThumbTile(),
                ),
              ],
            ),
            const SizedBox(height: 200),
          ],
        ),
      ),
    );
  }
}
