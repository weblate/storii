import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/router.dart';
import 'package:storii/app/init.dart';
import 'package:storii/features/settings/logic/settings_index.dart';
import 'package:storii/features/settings/ui/downloads/auto_delete_tile.dart';
import 'package:storii/features/settings/ui/downloads/parallel_downloads_tile.dart';
import 'package:storii/features/settings/ui/downloads/storage_tile.dart';
import 'package:storii/features/settings/ui/downloads/unmetered_only_tile.dart';
import 'package:storii/features/settings/ui/settings_flash_tile.dart';
import 'package:storii/features/settings/ui/settings_reset_button.dart';

class DownloadsSettingsTile extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.file_download_outlined),
      trailing: const Icon(Icons.chevron_right),
      title: Text(l10n.downloads),
      onTap: () {
        context.push(AppRoute.downloadsSettings.path);
      },
    );
  }
}

class DownloadsSettingsScreen extends ConsumerStatefulWidget {
  final SettingId? targetId;

  const new({super.key, this.targetId});

  @override
  ConsumerState<DownloadsSettingsScreen> createState() =>
      _DownloadsSettingsScreenState();
}

class _DownloadsSettingsScreenState
    extends ConsumerState<DownloadsSettingsScreen> {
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
          l10n.downloads,
          style: Theme.of(context).textTheme.titleLarge,
        ),
        actions: const [SettingsResetButton(category: .downloads)],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            FlashTile(
              isTarget: widget.targetId == .downloadsAvoidMobileData,
              targetKey: _targetKey,
              child: const UnmeteredOnlyTile(),
            ),
            FlashTile(
              isTarget: widget.targetId == .downloadsConcurrentDownloads,
              targetKey: _targetKey,
              child: const ParallelDownloadsTile(),
            ),
            FlashTile(
              isTarget: widget.targetId == .downloadsAutoDelete,
              targetKey: _targetKey,
              child: const AutoDeleteTile(),
            ),
            FlashTile(
              isTarget: widget.targetId == .downloadsDeleteDelay,
              targetKey: _targetKey,
              child: const AutoDeleteDelayTile(),
            ),
            FlashTile(
              isTarget: widget.targetId == .downloadsStorage,
              targetKey: _targetKey,
              child: const StorageTile(),
            ),
          ],
        ),
      ),
    );
  }
}
