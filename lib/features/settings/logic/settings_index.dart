import 'package:storii/app/init.dart';
import 'package:storii/shared/helpers/extensions.dart';

enum SettingId {
  rootAppearance,
  rootPlayer,
  rootDownloads,
  rootLibrary,
  rootCustomization,
  rootAdvanced,
  rootResetTips,
  accountSwitchAccount,
  accountLogout,

  // Appearance
  appearanceThemeMode,
  appearancePureBlack,
  appearanceNowPlayingTheme,
  appearanceAppColor,
  appearanceCompletedColor,
  appearanceInProgressColor,
  appearanceSystemTheme,
  appearanceFontFamily,
  appearanceFontScale,
  appearanceDateFormat,
  appearanceMarqueeSpeed,
  appearanceBinaryBytes,

  // Player settings
  playerSkipForward,
  playerSkipBackward,
  playerInterruptionSkip,
  playerSyncInterval,
  playerSpeed,
  playerAudioBuffer,
  playerPlayOnStartup,
  playerShowSeekButtons,
  playerMiniplayerSubtitle,
  playerBackgroundTheme,
  playerPlaybackControlsLayout,
  playerShowCover,
  playerShakeSleepTimer,
  playerSleepWindow,
  playerShakeSensitivity,
  playerFadeOnSleep,
  playerOsSeek,
  playerOsSkip,
  playerOsSkipChapter,
  playerOsStop,
  playerOsSpeed,
  playerHardwareClick,

  // Downloads settings
  downloadsAvoidMobileData,
  downloadsConcurrentDownloads,
  downloadsAutoDelete,
  downloadsDeleteDelay,
  downloadsStorage,

  // Library settings
  libraryHomeShelves,
  libraryRememberSort,
  libraryEpisodeSort,
  libraryStackedImages,
  libraryPodcastBadge,
  libraryPagination,
  libraryImageResolution,
  libraryImageSize,

  // Customization settings
  customizationShowNavbar,
  customizationStartupNav,
  customizationReorderNav,
  customizationNavLabel,
  customizationScrollThumb,

  // Advanced settings
  advancedBackup,
  advancedNetworkLogs,
  advancedTrustCerts,
  advancedAppCache,
  advancedAppData,
  advancedLocalUrl,
}

/// Converts a route query parameter name back to its [SettingId].
SettingId? parseSettingId(String? name) {
  if (name == null) return null;
  return SettingId.values.firstWhereOrNull((e) => e.name == name);
}

class SettingsIndexEntry {
  const new({
    required this.id,
    required this.title,
    this.subtitle,
    required this.route,
    required this.screen,
  });

  final SettingId id;
  final String title;
  final String? subtitle;

  /// GoRouter path of the screen that contains this setting
  final String route;

  /// Human readable path to the screen
  final String screen;
}

List<SettingsIndexEntry> buildSettingsIndex() => [
  // Root settings screens
  SettingsIndexEntry(
    id: .rootAppearance,
    title: l10n.appearance,
    route: '/more/settings/appearance',
    screen: l10n.settings,
  ),
  SettingsIndexEntry(
    id: .rootPlayer,
    title: l10n.playerSettings,
    route: '/more/settings/player',
    screen: l10n.settings,
  ),
  SettingsIndexEntry(
    id: .rootDownloads,
    title: l10n.downloads,
    route: '/more/settings/downloads',
    screen: l10n.settings,
  ),
  SettingsIndexEntry(
    id: .rootLibrary,
    title: l10n.librarySettings,
    route: '/more/settings/library',
    screen: l10n.settings,
  ),
  SettingsIndexEntry(
    id: .rootCustomization,
    title: l10n.customization,
    route: '/more/settings/customization',
    screen: l10n.settings,
  ),
  SettingsIndexEntry(
    id: .rootAdvanced,
    title: l10n.advanced,
    route: '/more/settings/advanced',
    screen: l10n.settings,
  ),
  SettingsIndexEntry(
    id: .rootResetTips,
    title: l10n.resetTips,
    subtitle: l10n.resetTipsSubtitle,
    route: '/more/settings',
    screen: l10n.settings,
  ),
  SettingsIndexEntry(
    id: .accountSwitchAccount,
    title: l10n.switchAccount,
    route: '/more/settings',
    screen: l10n.settings,
  ),
  SettingsIndexEntry(
    id: .accountLogout,
    title: l10n.logout,
    route: '/more/settings',
    screen: l10n.settings,
  ),

  // Appearance
  SettingsIndexEntry(
    id: .appearanceThemeMode,
    title: l10n.theme,
    route: '/more/settings/appearance',
    screen: l10n.appearance,
  ),
  SettingsIndexEntry(
    id: .appearancePureBlack,
    title: l10n.pureBlack,
    subtitle: l10n.pureBlackSubtitle,
    route: '/more/settings/appearance',
    screen: l10n.appearance,
  ),
  SettingsIndexEntry(
    id: .appearanceNowPlayingTheme,
    title: l10n.nowPlayingTheme,
    subtitle: l10n.nowPlayingThemeSubtitle,
    route: '/more/settings/appearance',
    screen: l10n.appearance,
  ),
  SettingsIndexEntry(
    id: .appearanceAppColor,
    title: l10n.appColor,
    route: '/more/settings/appearance',
    screen: l10n.appearance,
  ),
  SettingsIndexEntry(
    id: .appearanceCompletedColor,
    title: l10n.completedColor,
    route: '/more/settings/appearance',
    screen: l10n.appearance,
  ),
  SettingsIndexEntry(
    id: .appearanceInProgressColor,
    title: l10n.inProgressColor,
    route: '/more/settings/appearance',
    screen: l10n.appearance,
  ),
  SettingsIndexEntry(
    id: .appearanceSystemTheme,
    title: l10n.systemTheme,
    subtitle: l10n.systemThemeSubtitle,
    route: '/more/settings/appearance',
    screen: l10n.appearance,
  ),
  SettingsIndexEntry(
    id: .appearanceFontFamily,
    title: l10n.fontFamily,
    route: '/more/settings/appearance',
    screen: l10n.appearance,
  ),
  SettingsIndexEntry(
    id: .appearanceFontScale,
    title: l10n.fontScale,
    route: '/more/settings/appearance',
    screen: l10n.appearance,
  ),
  SettingsIndexEntry(
    id: .appearanceDateFormat,
    title: l10n.dateFormat,
    route: '/more/settings/appearance',
    screen: l10n.appearance,
  ),
  SettingsIndexEntry(
    id: .appearanceMarqueeSpeed,
    title: l10n.marqueeSpeed,
    route: '/more/settings/appearance',
    screen: l10n.appearance,
  ),
  SettingsIndexEntry(
    id: .appearanceBinaryBytes,
    title: l10n.binaryUnits,
    subtitle: l10n.binaryUnitsSubtitle,
    route: '/more/settings/appearance',
    screen: l10n.appearance,
  ),

  // Player settings
  SettingsIndexEntry(
    id: .playerSkipForward,
    title: l10n.skipForward,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerSkipBackward,
    title: l10n.skipBack,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerInterruptionSkip,
    title: l10n.interruptSkipBack,
    subtitle: l10n.interruptSkipBackDescription,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerSyncInterval,
    title: l10n.syncInterval,
    subtitle: l10n.syncIntervalSubtitle,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerSpeed,
    title: l10n.playbackSpeed,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerAudioBuffer,
    title: l10n.audioBufferDuration,
    subtitle: l10n.audioBufferDurationDescription,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerPlayOnStartup,
    title: l10n.playOnStartup,
    subtitle: l10n.playOnStartupSubtitle,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerShowSeekButtons,
    title: l10n.extraControls,
    subtitle: l10n.extraControlsSubtitle,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerMiniplayerSubtitle,
    title: l10n.miniplayerSubtitle,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerBackgroundTheme,
    title: l10n.playerBackgroundTheme,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerPlaybackControlsLayout,
    title: l10n.playbackControlsLayout,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerShowCover,
    title: l10n.coverImage,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerShakeSleepTimer,
    title: l10n.shakeDuringSleepTimer,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerSleepWindow,
    title: l10n.sleepWindowTitle,
    subtitle: l10n.sleepWindowOffSubtitle,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerShakeSensitivity,
    title: l10n.shakeSensitivity,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerFadeOnSleep,
    title: l10n.fadeOnSleep,
    subtitle: l10n.fadeOnSleepSubtitle,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerOsSeek,
    title: l10n.osNotificationCanSeek,
    subtitle: l10n.osNotificationCanSeekSubtitle,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerOsSkip,
    title: l10n.osNotificationCanSkip,
    subtitle: l10n.osNotificationCanSkipSubtitle,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerOsSkipChapter,
    title: l10n.osNotificationCanSkipChapter,
    subtitle: l10n.osNotificationCanSkipChapterSubtitle,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerOsStop,
    title: l10n.stop,
    subtitle: l10n.osNotificationCanStopSubtitle,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerOsSpeed,
    title: l10n.playbackSpeed,
    subtitle: l10n.osNotificationCanSpeedSubtitle,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),
  SettingsIndexEntry(
    id: .playerHardwareClick,
    title: l10n.hardwareClickToSkipChapters,
    subtitle: l10n.hardwareClickToSkipChaptersSubtitle,
    route: '/more/settings/player',
    screen: l10n.playerSettings,
  ),

  // Downloads settings
  SettingsIndexEntry(
    id: .downloadsAvoidMobileData,
    title: l10n.avoidMobileData,
    subtitle: l10n.avoidMobileDataSubtitle,
    route: '/more/settings/downloads',
    screen: l10n.downloads,
  ),
  SettingsIndexEntry(
    id: .downloadsConcurrentDownloads,
    title: l10n.parallelDownloads,
    subtitle: l10n.parallelDownloadsSubtitle,
    route: '/more/settings/downloads',
    screen: l10n.downloads,
  ),
  SettingsIndexEntry(
    id: .downloadsAutoDelete,
    title: l10n.autoDeleteListenedDownloads,
    subtitle: l10n.autoDeleteListenedDownloadsSubtitle,
    route: '/more/settings/downloads',
    screen: l10n.downloads,
  ),
  SettingsIndexEntry(
    id: .downloadsDeleteDelay,
    title: l10n.deleteDelay,
    route: '/more/settings/downloads',
    screen: l10n.downloads,
  ),
  SettingsIndexEntry(
    id: .downloadsStorage,
    title: l10n.storage,
    route: '/more/settings/downloads',
    screen: l10n.downloads,
  ),

  // Library settings
  SettingsIndexEntry(
    id: .libraryHomeShelves,
    title: l10n.settingsHomeShelvesTitle,
    subtitle: l10n.settingsHomeShelvesSubtitle,
    route: '/more/settings/library',
    screen: l10n.librarySettings,
  ),
  SettingsIndexEntry(
    id: .libraryRememberSort,
    title: l10n.rememberSort,
    route: '/more/settings/library',
    screen: l10n.librarySettings,
  ),
  SettingsIndexEntry(
    id: .libraryEpisodeSort,
    title: l10n.rememberEpisodeSort,
    route: '/more/settings/library',
    screen: l10n.librarySettings,
  ),
  SettingsIndexEntry(
    id: .libraryStackedImages,
    title: l10n.stackedImagesVisible,
    route: '/more/settings/library',
    screen: l10n.librarySettings,
  ),
  SettingsIndexEntry(
    id: .libraryPodcastBadge,
    title: l10n.podcastBadgeType,
    route: '/more/settings/library',
    screen: l10n.librarySettings,
  ),
  SettingsIndexEntry(
    id: .libraryPagination,
    title: l10n.pagination,
    route: '/more/settings/library',
    screen: l10n.librarySettings,
  ),
  SettingsIndexEntry(
    id: .libraryImageResolution,
    title: l10n.imageResolution,
    subtitle: l10n.imageResolutionSubtitle,
    route: '/more/settings/library',
    screen: l10n.librarySettings,
  ),
  SettingsIndexEntry(
    id: .libraryImageSize,
    title: l10n.coverImageSizes,
    route: '/more/settings/library',
    screen: l10n.librarySettings,
  ),

  // Customization settings
  SettingsIndexEntry(
    id: .customizationShowNavbar,
    title: l10n.showNavbarAlways,
    route: '/more/settings/customization',
    screen: l10n.customization,
  ),
  SettingsIndexEntry(
    id: .customizationStartupNav,
    title: l10n.settingsStartupRouteTitle,
    route: '/more/settings/customization',
    screen: l10n.customization,
  ),
  SettingsIndexEntry(
    id: .customizationReorderNav,
    title: l10n.settingsReorderNavTitle,
    subtitle: l10n.settingsReorderNavSubtitle,
    route: '/more/settings/customization',
    screen: l10n.customization,
  ),
  SettingsIndexEntry(
    id: .customizationNavLabel,
    title: l10n.settingsNavLabelBehavior,
    route: '/more/settings/customization',
    screen: l10n.customization,
  ),
  SettingsIndexEntry(
    id: .customizationScrollThumb,
    title: l10n.scrollThumbSettings,
    route: '/more/settings/customization',
    screen: l10n.customization,
  ),

  // Advanced settings
  SettingsIndexEntry(
    id: .advancedBackup,
    title: l10n.backup,
    subtitle: l10n.backupDescription,
    route: '/more/settings/advanced',
    screen: l10n.advanced,
  ),
  SettingsIndexEntry(
    id: .advancedNetworkLogs,
    title: l10n.networkLogs,
    subtitle: l10n.networkLogsDescription,
    route: '/more/settings/advanced',
    screen: l10n.advanced,
  ),
  SettingsIndexEntry(
    id: .advancedTrustCerts,
    title: l10n.trustAllCertificates,
    subtitle: l10n.trustAllCertificatesDescription,
    route: '/more/settings/advanced',
    screen: l10n.advanced,
  ),
  SettingsIndexEntry(
    id: .advancedAppCache,
    title: l10n.appCache,
    route: '/more/settings/advanced',
    screen: l10n.advanced,
  ),
  SettingsIndexEntry(
    id: .advancedAppData,
    title: l10n.appDataManager,
    route: '/more/settings/advanced',
    screen: l10n.advanced,
  ),
  SettingsIndexEntry(
    id: .advancedLocalUrl,
    title: l10n.localUrl,
    subtitle: l10n.localUrlSubtitle,
    route: '/more/settings/advanced',
    screen: l10n.advanced,
  ),
];
