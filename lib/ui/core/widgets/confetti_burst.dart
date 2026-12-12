import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../theme/app_colors.dart';

/// Shows [child] and, once when it first appears, rains confetti over the
/// whole screen to celebrate.
///
/// The confetti is decorative: it ignores taps, is hidden from screen
/// readers and is skipped when the platform asks for reduced motion.
class ConfettiBurst extends StatefulWidget {
  /// Creates the burst.
  const ConfettiBurst({required this.child, super.key});

  /// What is celebrated, e.g. a success message.
  final Widget child;

  /// How long the confetti falls.
  static const Duration duration = Duration(milliseconds: 3200);

  /// Key of the confetti layer, while it is shown.
  static const Key confettiKey = ValueKey('confetti');

  /// How many pieces of confetti fall.
  static const int pieceCount = 90;

  @override
  State<ConfettiBurst> createState() => _ConfettiBurstState();
}

class _ConfettiBurstState extends State<ConfettiBurst>
    with SingleTickerProviderStateMixin {
  late final AnimationController _progress = AnimationController(
    vsync: this,
    duration: ConfettiBurst.duration,
  );
  final OverlayPortalController _portal = OverlayPortalController();
  final List<_ConfettiPiece> _pieces = _ConfettiPiece.scatter(
    math.Random(),
    ConfettiBurst.pieceCount,
  );

  @override
  void initState() {
    super.initState();
    _progress.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _portal.hide();
      }
    });
    _portal.show();
    _progress.forward();
  }

  @override
  void dispose() {
    _progress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return widget.child;
    }
    return OverlayPortal(
      controller: _portal,
      overlayChildBuilder: (context) => Positioned.fill(
        child: IgnorePointer(
          child: ExcludeSemantics(
            child: CustomPaint(
              key: ConfettiBurst.confettiKey,
              painter: _ConfettiPainter(progress: _progress, pieces: _pieces),
            ),
          ),
        ),
      ),
      child: widget.child,
    );
  }
}

/// One piece of confetti; positions and speeds are fractions of the
/// screen, so it falls the same on every screen size.
class _ConfettiPiece {
  const _ConfettiPiece({
    required this.x,
    required this.delay,
    required this.fall,
    required this.sway,
    required this.swayPhase,
    required this.spin,
    required this.width,
    required this.height,
    required this.color,
  });

  factory _ConfettiPiece.random(math.Random random) => _ConfettiPiece(
    x: random.nextDouble(),
    delay: random.nextDouble() * 0.3,
    fall: 1.1 + random.nextDouble() * 0.6,
    sway: 0.01 + random.nextDouble() * 0.04,
    swayPhase: random.nextDouble() * math.pi * 2,
    spin: (random.nextDouble() - 0.5) * 16,
    width: 6 + random.nextDouble() * 6,
    height: 4 + random.nextDouble() * 4,
    color: AppColors.confetti[random.nextInt(AppColors.confetti.length)],
  );

  static List<_ConfettiPiece> scatter(math.Random random, int count) => [
    for (var i = 0; i < count; i++) _ConfettiPiece.random(random),
  ];

  /// Horizontal start, from 0 (left edge) to 1 (right edge).
  final double x;

  /// Share of the animation before the piece starts falling.
  final double delay;

  /// Screen heights fallen over the rest of the animation.
  final double fall;

  /// How far it sways sideways, in screen widths.
  final double sway;

  final double swayPhase;

  /// Turns, in radians, over the whole fall.
  final double spin;

  final double width;

  final double height;

  final Color color;
}

class _ConfettiPainter extends CustomPainter {
  _ConfettiPainter({required this.progress, required this.pieces})
    : super(repaint: progress);

  final Animation<double> progress;

  final List<_ConfettiPiece> pieces;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    for (final piece in pieces) {
      final t = ((progress.value - piece.delay) / (1 - piece.delay)).clamp(
        0.0,
        1.0,
      );
      if (t == 0 || t == 1) {
        continue;
      }
      final x =
          (piece.x + piece.sway * math.sin(piece.swayPhase + t * math.pi * 4)) *
          size.width;
      final y = (t * piece.fall - 0.05) * size.height;
      // Fade out over the last fifth of the fall.
      final opacity = t > 0.8 ? (1 - t) / 0.2 : 1.0;
      paint.color = piece.color.withValues(alpha: opacity);

      canvas
        ..save()
        ..translate(x, y)
        ..rotate(piece.spin * t)
        ..drawRect(
          Rect.fromCenter(
            center: Offset.zero,
            width: piece.width,
            // Flutters like paper: its height shrinks and grows.
            height: piece.height * math.cos(t * math.pi * 6 + piece.swayPhase),
          ),
          paint,
        )
        ..restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter oldDelegate) =>
      oldDelegate.pieces != pieces;
}
