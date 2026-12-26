import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/init.dart';
import 'package:storii/features/settings/logic/settings_index.dart';
import 'package:storii/shared/widgets/empty_state.dart';

class SettingsSearchAction extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: l10n.search,
      onPressed: () async {
        final entry = await showSearch<SettingsIndexEntry?>(
          context: context,
          delegate: SettingsSearch(buildSettingsIndex()),
        );
        if (entry == null || !context.mounted) return;

        await context.push(
          Uri(
            path: entry.route,
            queryParameters: {'target': entry.id.name},
          ).toString(),
        );
      },
      icon: const Icon(Icons.search),
    );
  }
}

class SettingsSearch extends SearchDelegate<SettingsIndexEntry?> {
  new(this.index);
  final List<SettingsIndexEntry> index;

  @override
  List<Widget> buildActions(BuildContext context) => [
    IconButton(icon: const Icon(Icons.clear), onPressed: () => query = ''),
  ];

  @override
  Widget buildLeading(BuildContext context) =>
      BackButton(onPressed: () => close(context, null));

  @override
  Widget buildResults(BuildContext context) => _list(context);

  @override
  Widget buildSuggestions(BuildContext context) => _list(context);

  @override
  ThemeData appBarTheme(BuildContext context) {
    final theme = Theme.of(context);
    return theme.copyWith(
      appBarTheme: AppBarTheme(
        backgroundColor: theme.colorScheme.surface,
        elevation: 0,
      ),
      scaffoldBackgroundColor: theme.colorScheme.surface,
      inputDecorationTheme: const InputDecorationTheme(border: .none),
    );
  }

  List<Widget> _buildSections(
    BuildContext context,
    List<SettingsIndexEntry> results,
  ) {
    final children = <Widget>[];
    String? currentScreen;
    for (final entry in results) {
      if (entry.screen != currentScreen) {
        currentScreen = entry.screen;
        children.add(_SectionHeader(screen: currentScreen));
      }
      children.add(
        _ResultTile(entry: entry, onTap: () => close(context, entry)),
      );
    }
    return children;
  }

  Widget _list(BuildContext context) {
    final words = query.toLowerCase().trim().split(RegExp(r'\s+'));
    final hits = index.where((e) {
      final text = '${e.title} ${e.subtitle ?? ''} ${e.screen}'.toLowerCase();
      return words.every(text.contains);
    }).toList();

    if (hits.isEmpty) {
      return const EmptyState();
    }

    return ListView(children: _buildSections(context, hits));
  }
}

class _SectionHeader extends StatelessWidget {
  final String screen;

  const new({required this.screen});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const .fromLTRB(16, 16, 16, 8),
      child: Text(
        screen,
        style: theme.textTheme.titleSmall?.copyWith(
          color: theme.colorScheme.primary,
          fontWeight: .bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}

class _ResultTile extends StatelessWidget {
  final SettingsIndexEntry entry;
  final void Function() onTap;

  const new({required this.entry, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.settings_outlined),
      title: Text(entry.title),
      subtitle: entry.subtitle != null ? Text(entry.subtitle!) : null,
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}
