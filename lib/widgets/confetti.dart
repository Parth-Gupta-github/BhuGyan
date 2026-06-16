import 'dart:math' as math;

import 'package:flutter/material.dart';

/// A self-contained confetti burst — no external package. Spawns colored
/// particles that fall with gravity and fade out. Plays once when shown.
class Confetti extends StatefulWidget {
  final int count;
  const Confetti({super.key, this.count = 90});

  @override
  State<Confetti> createState() => _ConfettiState();
}

class _ConfettiState extends State<Confetti>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  late final List<_Particle> _particles;

  static const _colors = [
    Color(0xFFE6A700),
    Color(0xFF2E7D32),
    Color(0xFF1565C0),
    Color(0xFFD84315),
    Color(0xFF6A1B9A),
    Color(0xFF00897B),
  ];

  @override
  void initState() {
    super.initState();
    final rng = math.Random(42);
    _particles = List.generate(widget.count, (i) {
      final angle = -math.pi / 2 + (rng.nextDouble() - 0.5) * math.pi * 1.2;
      final speed = 0.6 + rng.nextDouble() * 0.9;
      return _Particle(
        x: 0.5 + (rng.nextDouble() - 0.5) * 0.2,
        vx: math.cos(angle) * speed,
        vy: math.sin(angle) * speed,
        color: _colors[i % _colors.length],
        size: 5 + rng.nextDouble() * 7,
        rot: rng.nextDouble() * math.pi,
        rotSpeed: (rng.nextDouble() - 0.5) * 8,
      );
    });
    _c = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 2600))
      ..forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, __) => CustomPaint(
          painter: _ConfettiPainter(_particles, _c.value),
          size: Size.infinite,
        ),
      ),
    );
  }
}

class _Particle {
  final double x, vx, vy, size, rot, rotSpeed;
  final Color color;
  _Particle({
    required this.x,
    required this.vx,
    required this.vy,
    required this.color,
    required this.size,
    required this.rot,
    required this.rotSpeed,
  });
}

class _ConfettiPainter extends CustomPainter {
  final List<_Particle> particles;
  final double t; // 0..1

  _ConfettiPainter(this.particles, this.t);

  @override
  void paint(Canvas canvas, Size size) {
    const gravity = 1.6;
    for (final p in particles) {
      // Position in normalized space; launch from upper third.
      final px = (p.x + p.vx * t * 0.9) * size.width;
      final py = (0.30 + p.vy * t + 0.5 * gravity * t * t) * size.height;
      if (py > size.height + 20) continue;
      final opacity = (1.0 - t).clamp(0.0, 1.0);
      final paint = Paint()..color = p.color.withOpacity(opacity);
      canvas.save();
      canvas.translate(px, py);
      canvas.rotate(p.rot + p.rotSpeed * t);
      canvas.drawRect(
        Rect.fromCenter(
            center: Offset.zero, width: p.size, height: p.size * 0.5),
        paint,
      );
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter old) => old.t != t;
}
