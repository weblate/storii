import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/constants.dart';

void scrollToTarget(GlobalKey key) {
  final context = key.currentContext;
  if (context != null) {
    Scrollable.ensureVisible(context, alignment: 0.6, duration: kDurationXl);
  }
}

class FlashTile extends StatefulWidget {
  final Widget child;
  final bool isTarget;
  final GlobalKey targetKey;

  const new({
    required this.child,
    super.key,
    required this.isTarget,
    required this.targetKey,
  });

  @override
  State<FlashTile> createState() => _FlashTileState();
}

class _FlashTileState extends State<FlashTile>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: kDurationLg,
  );

  @override
  void initState() {
    super.initState();
    if (widget.isTarget) _flash();
  }

  Future<void> _flash() async {
    for (var i = 0; i < 2; i++) {
      await _controller.forward();
      await _controller.reverse();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isTarget) return widget.child;

    final highlight = Theme.of(context).colorScheme.inverseSurface
        .withValues(alpha: 0.2);
    return KeyedSubtree(
      key: widget.targetKey,
      child: AnimatedBuilder(
        animation: _controller,
        child: widget.child,
        builder: (_, child) => ColoredBox(
          color: Color.lerp(Colors.transparent, highlight, _controller.value)!,
          child: child,
        ),
      ),
    );
  }
}
