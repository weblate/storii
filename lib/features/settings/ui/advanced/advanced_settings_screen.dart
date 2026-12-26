import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/router.dart';
import 'package:storii/app/init.dart';
import 'package:storii/features/settings/logic/settings_index.dart';
import 'package:storii/features/settings/ui/advanced/app_cache_tile.dart';
import 'package:storii/features/settings/ui/advanced/app_data_manager_screen.dart';
import 'package:storii/features/settings/ui/advanced/backup_settings_tile.dart';
import 'package:storii/features/settings/ui/advanced/http_logs.dart';
import 'package:storii/features/settings/ui/advanced/local_url_tile.dart';
import 'package:storii/features/settings/ui/advanced/trust_all_certificates_tile.dart';
import 'package:storii/features/settings/ui/settings_flash_tile.dart';
import 'package:storii/features/settings/ui/settings_reset_button.dart';

class AdvancedSettingsTile extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.code),
      trailing: const Icon(Icons.chevron_right),
      title: Text(l10n.advanced),
      onTap: () {
        context.push(AppRoute.advancedSettings.path);
      },
    );
  }
}

class AdvancedSettingsScreen extends StatefulWidget {
  final SettingId? targetId;

  const new({super.key, this.targetId});

  @override
  State<AdvancedSettingsScreen> createState() => _AdvancedSettingsScreenState();
}

class _AdvancedSettingsScreenState extends State<AdvancedSettingsScreen> {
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
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(
          l10n.advanced,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: const [SettingsResetButton(category: .advanced)],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            FlashTile(
              isTarget: widget.targetId == .advancedBackup,
              targetKey: _targetKey,
              child: const BackupSettingsTile(),
            ),
            FlashTile(
              isTarget: widget.targetId == .advancedNetworkLogs,
              targetKey: _targetKey,
              child: const HttpLogsTile(),
            ),
            FlashTile(
              isTarget: widget.targetId == .advancedTrustCerts,
              targetKey: _targetKey,
              child: const TrustAllCertificatesTile(),
            ),
            FlashTile(
              isTarget: widget.targetId == .advancedAppCache,
              targetKey: _targetKey,
              child: const AppCacheTile(),
            ),
            FlashTile(
              isTarget: widget.targetId == .advancedAppData,
              targetKey: _targetKey,
              child: const AppDataManagerTile(),
            ),
            FlashTile(
              isTarget: widget.targetId == .advancedLocalUrl,
              targetKey: _targetKey,
              child: const LocalUrlTile(),
            ),
          ],
        ),
      ),
    );
  }
}
