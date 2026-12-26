import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/constants.dart';
import 'package:storii/app/init.dart';
import 'package:storii/app/providers/settings_provider.dart';
import 'package:storii/features/library/logic/grid_height_provider.dart';
import 'package:storii/features/library/ui/items_grid_view.dart';
import 'package:storii/features/library/ui/items_list_view.dart';
import 'package:storii/features/series/logic/series_provider.dart';
import 'package:storii/features/series/ui/series_options_widget.dart';
import 'package:storii/shared/helpers/abs_model_extensions.dart';
import 'package:storii/shared/widgets/app_bottom_sheet.dart';
import 'package:storii/shared/widgets/error_retry.dart';
import 'package:storii/shared/widgets/skeleton.dart';

class SeriesDetailScreen extends ConsumerStatefulWidget {
  const new({super.key, required this.id, this.scrollToItemId});

  final String id;
  final String? scrollToItemId;

  @override
  ConsumerState<SeriesDetailScreen> createState() => _SeriesDetailScreenState();
}

class _SeriesDetailScreenState extends ConsumerState<SeriesDetailScreen> {
  late final _controller = ScrollController();
  double? _gridWidth;
  int? _targetIndex;
  bool _pending = false;

  @override
  void initState() {
    super.initState();
    _pending = widget.scrollToItemId != null;
  }

  @override
  void didUpdateWidget(SeriesDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.scrollToItemId != widget.scrollToItemId) {
      _pending = widget.scrollToItemId != null;
      _targetIndex = null;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _scrollToTarget() {
    if (!mounted || !_controller.hasClients || _targetIndex == null) return;
    final index = _targetIndex!;
    _targetIndex = null;

    final mode = ref.read(libraryDisplayModeProvider);
    final isList = mode == .listView;
    final position = _controller.position;

    double offset;
    double tileHeight;
    if (isList) {
      tileHeight = ref.read(listViewImageSizeProvider) + 16;
      offset = 16 + index * tileHeight;
    } else {
      final gridWidth = _gridWidth;
      if (gridWidth == null) return;
      final cardWidth = ref.read(imageMaxSizeProvider);
      final height = ref.read(gridHeightProvider);
      final isSquare = height == cardWidth;
      final columns = max(1, (gridWidth / (cardWidth + 16)).ceil());
      tileHeight = isSquare
          ? (gridWidth - 16 * (columns - 1)) / columns + 16
          : height + 4;
      offset = (index ~/ columns) * tileHeight;
    }

    _pending = false;
    final centered = offset - position.viewportDimension / 2 + tileHeight / 2;
    _controller.animateTo(
      centered.clamp(0.0, position.maxScrollExtent),
      duration: kDurationMd,
      curve: kCurveEmphasized,
    );
  }

  @override
  Widget build(BuildContext context) {
    final seriesAsync = ref.watch(seriesProvider(widget.id));
    final isListView = ref.watch(libraryDisplayModeProvider) == .listView;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(
          seriesAsync.value?.name ?? '',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        actions: [
          if (seriesAsync.value != null)
            IconButton(
              tooltip: l10n.more,
              icon: const Icon(Icons.more_horiz),
              onPressed: () => AppBottomSheet.show(
                context,
                title: l10n.more,
                body: SeriesOptionsWidget(series: seriesAsync.value!),
              ),
            ),
        ],
      ),
      body: seriesAsync.when(
        data: (series) {
          final books = series.books.sortedBySequence();
          if (widget.scrollToItemId != null &&
              _pending &&
              _targetIndex == null) {
            _targetIndex = books.indexWhere(
              (b) => b.id == widget.scrollToItemId,
            );
            if (_targetIndex != null) {
              WidgetsBinding.instance.addPostFrameCallback(
                (_) => _scrollToTarget(),
              );
            }
          }

          if (isListView) {
            return ItemsListView(books, scrollController: _controller);
          }

          return LayoutBuilder(
            builder: (context, constraints) {
              _gridWidth = constraints.maxWidth - 32;
              return ItemsGridView(books, scrollController: _controller);
            },
          );
        },
        loading: () =>
            isListView ? const ItemsListSkeleton() : const ItemsGridSkeleton(),
        error: (e, s) => ErrorRetryWidget(
          e.toString(),
          onRetry: () {
            ref.invalidate(seriesProvider(widget.id));
          },
        ),
      ),
    );
  }
}
