import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/constants.dart';
import 'package:storii/app/config/router.dart';
import 'package:storii/app/init.dart';
import 'package:storii/app/logs/log_service.dart';
import 'package:storii/app/providers/api_providers.dart';
import 'package:storii/app/providers/connection_providers.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/features/auth/logic/add_server_notifier.dart';
import 'package:storii/shared/widgets/app_buttons.dart';
import 'package:storii/shared/widgets/spoiler_text.dart';

class ConnectionStatusIcon extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final socketState = ref.watch(socketStatusProvider).value ?? .disconnected;
    final connectionType = ref.watch(connectionTypeProvider);
    final user = ref.watch(currentUserProvider);
    final offlineMode = ref.watch(offlineModeProvider);
    final scheme = Theme.of(context).colorScheme;

    final isBusy = socketState == .connecting || socketState == .authenticating;
    final isConnected = socketState == .ready;
    final hasNetwork = connectionType != .none;

    final showOfflineIcon = user != null && offlineMode;
    final effectiveIcon = showOfflineIcon
        ? Icons.wifi_off
        : switch (socketState) {
            .ready => connectionType.icon,
            .connecting || .authenticating => Icons.cloud_sync,
            .authFailed => Icons.warning_amber_outlined,
            .disconnected => Icons.cloud_off,
          };

    return IconButton(
      tooltip: l10n.connectionStatus,
      icon: Icon(
        effectiveIcon,
        color: hasNetwork && (isConnected || isBusy)
            ? scheme.primary
            : scheme.error,
      ),
      onPressed: () {
        showModalBottomSheet(
          context: context,
          shape: const RoundedRectangleBorder(
            borderRadius: .vertical(top: .circular(kRadiusXl)),
          ),
          builder: (context) => const _ConnectionDetailsSheet(),
        );
      },
    );
  }
}

extension on ConnectionType {
  IconData get icon {
    return switch (this) {
      .wifi => Icons.wifi,
      .mobile => Icons.signal_cellular_alt,
      .ethernet => Icons.settings_ethernet,
      .none => Icons.wifi_off,
    };
  }
}

class _ConnectionDetailsSheet extends ConsumerWidget {
  const new();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final socketState = ref.watch(socketStatusProvider).value ?? .disconnected;
    final connectionType = ref.watch(connectionTypeProvider);
    final user = ref.watch(currentUserProvider);
    final offlineMode = ref.watch(offlineModeProvider);
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final (icon, titleText, subtitleText, statusColor) = switch (socketState) {
      .ready => (
        connectionType.icon,
        l10n.connectionServerConnected,
        l10n.connectionViaNetwork(connectionType.label),
        scheme.primary,
      ),
      .connecting || .authenticating => (
        Icons.cloud_sync,
        l10n.connectionAuthenticating,
        l10n.connectionViaNetwork(connectionType.label),
        scheme.primary,
      ),
      .authFailed => (
        Icons.cloud_off,
        l10n.connectionAuthFailed,
        l10n.errorAuth,
        scheme.error,
      ),
      .disconnected => (
        Icons.cloud_off,
        l10n.connectionServerDisconnected,
        l10n.connectionCantReachServer(connectionType.label),
        scheme.error,
      ),
    };
    final serverUrl = user != null ? ref.watch(activeServerUrlProvider) : null;
    final serverStatus = serverUrl != null
        ? ref.watch(serverStatusProvider(serverUrl))
        : null;
    final canRetry =
        (socketState == .disconnected || socketState == .authFailed) &&
        !offlineMode;

    final showOfflineIcon = user != null && offlineMode;
    final effectiveIcon = showOfflineIcon ? Icons.wifi_off : icon;

    return Material(
      color: scheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: const .vertical(top: .circular(kRadiusXl)),
        side: .new(width: kBorderHairline, color: scheme.primary),
      ),
      child: Column(
        mainAxisSize: .min,
        children: [
          const SizedBox(height: 32),
          Padding(
            padding: const .symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: .spaceEvenly,
              children: [
                Icon(effectiveIcon, color: statusColor, size: 48),
                Column(
                  mainAxisSize: .min,
                  children: [
                    Text(
                      titleText,
                      style: textTheme.titleMedium?.copyWith(fontWeight: .w600),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitleText,
                      style: textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                      textAlign: .center,
                    ),
                    if (user != null) ...[
                      const SizedBox(height: 12),
                      SpoilerText(
                        Text(
                          '$serverUrl',
                          style: textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      if (serverStatus != null)
                        serverStatus.maybeWhen(
                          data: (status) => Text(
                            status.serverVersion != null
                                ? '(v${status.serverVersion})'
                                : ' ',
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                            textAlign: .center,
                          ),
                          orElse: () => Text(' ', style: textTheme.bodySmall),
                        ),
                    ],
                  ],
                ),
              ],
            ),
          ),
          if (user != null && canRetry) ...[
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const .symmetric(horizontal: 24),
              child: AppOutlinedButton(
                onPressed: () async {
                  try {
                    final api = await ref.read(socketApiProvider(user).future);
                    await api.refresh(force: true);
                  } catch (e, st) {
                    LogService.log(
                      'socket reconnect failed',
                      source: 'ConnectionStatusIcon',
                      originalError: e,
                      stackTrace: st,
                    );
                  }
                },
                icon: const Icon(Icons.refresh),
                text: l10n.retry,
              ),
            ),
          ],
          if (user != null) ...[
            SwitchListTile(
              title: Text(l10n.offlineMode),
              secondary: const Icon(Icons.wifi_off),
              value: offlineMode,
              onChanged: (v) =>
                  ref.read(userSettingsProvider.notifier).setOfflineMode(v),
              contentPadding: const .fromLTRB(24, 24, 16, 0),
            ),
          ],
          if (user == null) ...[
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const .symmetric(horizontal: 24),
              child: AppFilledButton(
                onPressed: () {
                  context.go(AppRoute.login.path);
                },
                text: l10n.login,
              ),
            ),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}
