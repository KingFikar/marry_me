import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../theme/wedding_theme.dart';

enum OrnamentCorner { topLeft, topRight, bottomLeft, bottomRight }

/// Delicate fine-line botanical & filigree corner ornament.
class BotanicalCornerOrnament extends StatelessWidget {
  const BotanicalCornerOrnament({
    super.key,
    required this.corner,
    this.size = 76,
    this.color = WeddingColors.pureWhite,
    this.opacity = 0.28,
  });

  final OrnamentCorner corner;
  final double size;
  final Color color;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    final scaleX =
        (corner == OrnamentCorner.topRight || corner == OrnamentCorner.bottomRight)
            ? -1.0
            : 1.0;
    final scaleY = (corner == OrnamentCorner.bottomLeft ||
            corner == OrnamentCorner.bottomRight)
        ? -1.0
        : 1.0;

    return IgnorePointer(
      child: Transform(
        alignment: Alignment.center,
        transform: Matrix4.diagonal3Values(scaleX, scaleY, 1.0),
        child: CustomPaint(
          size: Size(size, size),
          painter: _BotanicalCornerPainter(
            color: color.withValues(alpha: opacity),
          ),
        ),
      ),
    );
  }
}

class _BotanicalCornerPainter extends CustomPainter {
  _BotanicalCornerPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    final stroke = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..strokeCap = StrokeCap.round;

    final fineStroke = Paint()
      ..color = color.withValues(alpha: color.a * 0.65)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8
      ..strokeCap = StrokeCap.round;

    // Outer architectural L-bracket with subtle serif curl
    final bracket = Path()
      ..moveTo(w * 0.06, h * 0.72)
      ..lineTo(w * 0.06, h * 0.06)
      ..lineTo(w * 0.72, h * 0.06);
    canvas.drawPath(bracket, stroke);

    // Inner diagonal filigree stem
    final stem = Path()
      ..moveTo(w * 0.06, h * 0.06)
      ..quadraticBezierTo(w * 0.28, h * 0.24, w * 0.44, h * 0.44);
    canvas.drawPath(stem, fineStroke);

    // Curved botanical branch sweeping right
    final branchRight = Path()
      ..moveTo(w * 0.14, h * 0.14)
      ..quadraticBezierTo(w * 0.44, h * 0.12, w * 0.78, h * 0.24);
    canvas.drawPath(branchRight, stroke);

    // Curved botanical branch sweeping down
    final branchDown = Path()
      ..moveTo(w * 0.14, h * 0.14)
      ..quadraticBezierTo(w * 0.12, h * 0.44, h * 0.24, h * 0.78);
    canvas.drawPath(branchDown, stroke);

    // Delicate leaves along right branch
    _drawLeaf(canvas, Offset(w * 0.42, h * 0.15), -0.35, w * 0.13, fineStroke);
    _drawLeaf(canvas, Offset(w * 0.58, h * 0.18), 0.35, w * 0.11, fineStroke);
    _drawLeaf(canvas, Offset(w * 0.72, h * 0.22), -0.2, w * 0.09, fineStroke);

    // Delicate leaves along down branch
    _drawLeaf(canvas, Offset(h * 0.15, w * 0.42), 1.9, w * 0.13, fineStroke);
    _drawLeaf(canvas, Offset(h * 0.18, w * 0.58), 1.2, w * 0.11, fineStroke);
    _drawLeaf(canvas, Offset(h * 0.22, w * 0.72), 1.75, w * 0.09, fineStroke);

    // Tiny corner diamond accent
    final dotPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(w * 0.06, h * 0.06), 2.0, dotPaint);
    canvas.drawCircle(Offset(w * 0.44, h * 0.44), 1.4, dotPaint);
  }

  void _drawLeaf(
    Canvas canvas,
    Offset origin,
    double angle,
    double length,
    Paint paint,
  ) {
    canvas.save();
    canvas.translate(origin.dx, origin.dy);
    canvas.rotate(angle);
    final leaf = Path()
      ..moveTo(0, 0)
      ..quadraticBezierTo(length * 0.5, -length * 0.36, length, 0)
      ..quadraticBezierTo(length * 0.5, length * 0.36, 0, 0);
    canvas.drawPath(leaf, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _BotanicalCornerPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Places 4 symmetrical botanical corners inside a section or card.
class CornerFramingOverlay extends StatelessWidget {
  const CornerFramingOverlay({
    super.key,
    this.padding = 16,
    this.size = 64,
    this.color = WeddingColors.pureWhite,
    this.opacity = 0.22,
  });

  final double padding;
  final double size;
  final Color color;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: padding,
            left: padding,
            child: BotanicalCornerOrnament(
              corner: OrnamentCorner.topLeft,
              size: size,
              color: color,
              opacity: opacity,
            ),
          ),
          Positioned(
            top: padding,
            right: padding,
            child: BotanicalCornerOrnament(
              corner: OrnamentCorner.topRight,
              size: size,
              color: color,
              opacity: opacity,
            ),
          ),
          Positioned(
            bottom: padding,
            left: padding,
            child: BotanicalCornerOrnament(
              corner: OrnamentCorner.bottomLeft,
              size: size,
              color: color,
              opacity: opacity,
            ),
          ),
          Positioned(
            bottom: padding,
            right: padding,
            child: BotanicalCornerOrnament(
              corner: OrnamentCorner.bottomRight,
              size: size,
              color: color,
              opacity: opacity,
            ),
          ),
        ],
      ),
    );
  }
}

/// Symmetrical wedding scrollwork & starburst divider.
class FlourishDivider extends StatelessWidget {
  const FlourishDivider({
    super.key,
    this.width = 180,
    this.color = WeddingColors.obsidian,
  });

  final double width;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(width, 20),
      painter: _FlourishDividerPainter(color: color),
    );
  }
}

class _FlourishDividerPainter extends CustomPainter {
  _FlourishDividerPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    final linePaint = Paint()
      ..color = color.withValues(alpha: 0.35)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..strokeCap = StrokeCap.round;

    final accentPaint = Paint()
      ..color = color.withValues(alpha: 0.75)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0;

    // Left & right tapering lines
    canvas.drawLine(Offset(0, cy), Offset(cx - 28, cy), linePaint);
    canvas.drawLine(Offset(cx + 28, cy), Offset(size.width, cy), linePaint);

    // Symmetrical filigree curls flanking the center star
    final leftCurl = Path()
      ..moveTo(cx - 28, cy)
      ..quadraticBezierTo(cx - 18, cy - 8, cx - 10, cy)
      ..quadraticBezierTo(cx - 18, cy + 7, cx - 23, cy + 2);
    canvas.drawPath(leftCurl, accentPaint);

    final rightCurl = Path()
      ..moveTo(cx + 28, cy)
      ..quadraticBezierTo(cx + 18, cy - 8, cx + 10, cy)
      ..quadraticBezierTo(cx + 18, cy + 7, cx + 23, cy + 2);
    canvas.drawPath(rightCurl, accentPaint);

    // Central 4-point starburst diamond
    final star = Path()
      ..moveTo(cx, cy - 7)
      ..quadraticBezierTo(cx + 1.5, cy - 1.5, cx + 7, cy)
      ..quadraticBezierTo(cx + 1.5, cy + 1.5, cx, cy + 7)
      ..quadraticBezierTo(cx - 1.5, cy + 1.5, cx - 7, cy)
      ..quadraticBezierTo(cx - 1.5, cy - 1.5, cx, cy - 7)
      ..close();
    canvas.drawPath(star, accentPaint);
  }

  @override
  bool shouldRepaint(covariant _FlourishDividerPainter oldDelegate) =>
      oldDelegate.color != color;
}

/// Subtle ambient radial glow so dark or light sections have depth, not flat fills.
class SubtleAmbientGlow extends StatelessWidget {
  const SubtleAmbientGlow({
    super.key,
    required this.isDark,
  });

  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final glowColor = isDark
        ? WeddingColors.pureWhite.withValues(alpha: 0.055)
        : WeddingColors.obsidian.withValues(alpha: 0.03);

    return IgnorePointer(
      child: Container(
        decoration: BoxDecoration(
          gradient: RadialGradient(
            center: Alignment.center,
            radius: 0.95,
            colors: [
              glowColor,
              Colors.transparent,
            ],
          ),
        ),
      ),
    );
  }
}

/// Slow-drifting monochrome dust/bokeh particles for atmospheric depth.
class FloatingBokehParticles extends StatefulWidget {
  const FloatingBokehParticles({
    super.key,
    this.particleCount = 22,
    this.color = WeddingColors.pureWhite,
  });

  final int particleCount;
  final Color color;

  @override
  State<FloatingBokehParticles> createState() => _FloatingBokehParticlesState();
}

class _FloatingBokehParticlesState extends State<FloatingBokehParticles>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final List<_ParticleSeed> _seeds;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 24),
    )..repeat();

    final rng = math.Random(42);
    _seeds = List.generate(widget.particleCount, (_) {
      return _ParticleSeed(
        x: rng.nextDouble(),
        y: rng.nextDouble(),
        radius: 1.0 + rng.nextDouble() * 2.2,
        speed: 0.4 + rng.nextDouble() * 0.8,
        alpha: 0.12 + rng.nextDouble() * 0.25,
        driftPhase: rng.nextDouble() * math.pi * 2,
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: IgnorePointer(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return CustomPaint(
              painter: _BokehPainter(
                progress: _controller.value,
                seeds: _seeds,
                color: widget.color,
              ),
              size: Size.infinite,
            );
          },
        ),
      ),
    );
  }
}

class _ParticleSeed {
  const _ParticleSeed({
    required this.x,
    required this.y,
    required this.radius,
    required this.speed,
    required this.alpha,
    required this.driftPhase,
  });

  final double x;
  final double y;
  final double radius;
  final double speed;
  final double alpha;
  final double driftPhase;
}

class _BokehPainter extends CustomPainter {
  _BokehPainter({
    required this.progress,
    required this.seeds,
    required this.color,
  });

  final double progress;
  final List<_ParticleSeed> seeds;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    for (final p in seeds) {
      final dy = ((p.y - progress * p.speed) % 1.0 + 1.0) % 1.0;
      final dx = p.x + math.sin(progress * math.pi * 2 + p.driftPhase) * 0.015;
      final paint = Paint()
        ..color = color.withValues(alpha: p.alpha)
        ..style = PaintingStyle.fill;
      canvas.drawCircle(
        Offset(dx * size.width, dy * size.height),
        p.radius,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BokehPainter oldDelegate) =>
      oldDelegate.progress != progress;
}

