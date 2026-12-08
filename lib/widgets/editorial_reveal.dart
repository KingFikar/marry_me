import 'dart:async';
import 'package:material_ui/material_ui.dart';

/// Reveals [child] with a refined editorial fade + slide when it enters the viewport.
class EditorialReveal extends StatefulWidget {
  const EditorialReveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 750),
    this.offset = const Offset(0, 28),
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final Offset offset;

  @override
  State<EditorialReveal> createState() => _EditorialRevealState();
}

class _EditorialRevealState extends State<EditorialReveal>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;

  final List<ScrollPosition> _scrollPositions = [];
  Timer? _delayTimer;
  Timer? _visibilityPollTimer;
  bool _hasTriggered = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    final curved = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    );

    _opacity = Tween<double>(begin: 0.0, end: 1.0).animate(curved);
    _slide = Tween<Offset>(begin: widget.offset, end: Offset.zero).animate(curved);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _attachScrollListener();
      _checkVisibility();
    });

    // Safety poll while hidden so fast jumps, auto-scroll, or iOS Safari viewport
    // resizes can never leave a section stuck at opacity 0.
    _visibilityPollTimer = Timer.periodic(
      const Duration(milliseconds: 180),
      (_) => _checkVisibility(),
    );
  }

  void _attachScrollListener() {
    if (!mounted || _hasTriggered) return;
    _detachScrollListeners();

    context.visitAncestorElements((element) {
      if (element is StatefulElement && element.state is ScrollableState) {
        final pos = (element.state as ScrollableState).position;
        pos.addListener(_checkVisibility);
        _scrollPositions.add(pos);
      }
      return true;
    });
  }

  void _detachScrollListeners() {
    for (final pos in _scrollPositions) {
      pos.removeListener(_checkVisibility);
    }
    _scrollPositions.clear();
  }

  void _checkVisibility() {
    if (!mounted || _hasTriggered) return;

    final renderObject = context.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) return;

    final viewportHeight = MediaQuery.sizeOf(context).height;
    final topOffset = renderObject.localToGlobal(Offset.zero).dy;

    // Trigger as soon as the widget approaches or enters the viewport.
    if (topOffset <= viewportHeight * 1.15) {
      _hasTriggered = true;
      _visibilityPollTimer?.cancel();
      _detachScrollListeners();

      if (widget.delay == Duration.zero) {
        _controller.forward();
      } else {
        _delayTimer = Timer(widget.delay, () {
          if (mounted) _controller.forward();
        });
      }
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _visibilityPollTimer?.cancel();
    _detachScrollListeners();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _opacity.value,
          child: Transform.translate(
            offset: _slide.value,
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

/// Immediate mount-time staggered entrance for cover and hero elements.
class StaggeredEntrance extends StatefulWidget {
  const StaggeredEntrance({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 700),
    this.offset = const Offset(0, 20),
    this.active = true,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final Offset offset;
  final bool active;

  @override
  State<StaggeredEntrance> createState() => _StaggeredEntranceState();
}

class _StaggeredEntranceState extends State<StaggeredEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<Offset> _slide;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    final curved = CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic);
    _opacity = Tween<double>(begin: 0.0, end: 1.0).animate(curved);
    _slide = Tween<Offset>(begin: widget.offset, end: Offset.zero).animate(curved);

    if (widget.active) {
      _trigger();
    }
  }

  @override
  void didUpdateWidget(covariant StaggeredEntrance oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!oldWidget.active && widget.active) {
      _trigger();
    }
  }

  void _trigger() {
    _timer?.cancel();
    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      _timer = Timer(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _opacity.value,
          child: Transform.translate(
            offset: _slide.value,
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}

/// Minimalist 3-bar equalizer indicator for ambient music state.
class AnimatedEqualizerBars extends StatefulWidget {
  const AnimatedEqualizerBars({
    super.key,
    required this.isPlaying,
    required this.color,
  });

  final bool isPlaying;
  final Color color;

  @override
  State<AnimatedEqualizerBars> createState() => _AnimatedEqualizerBarsState();
}

class _AnimatedEqualizerBarsState extends State<AnimatedEqualizerBars>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    if (widget.isPlaying) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant AnimatedEqualizerBars oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isPlaying && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!widget.isPlaying && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isPlaying) {
      return Icon(Icons.music_off_rounded, size: 19, color: widget.color);
    }

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = _controller.value;
        final h1 = 6.0 + 10.0 * t;
        final h2 = 16.0 - 9.0 * t;
        final h3 = 8.0 + 8.0 * (1.0 - (t - 0.5).abs() * 2);

        return SizedBox(
          width: 18,
          height: 18,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _bar(h1),
              _bar(h2),
              _bar(h3),
            ],
          ),
        );
      },
    );
  }

  Widget _bar(double height) {
    return Container(
      width: 2.5,
      height: height,
      color: widget.color,
    );
  }
}

