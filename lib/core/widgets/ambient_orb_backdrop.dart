import 'package:flutter/material.dart';

/// Orbes circulares suaves de fondo (sin interacción).
class AmbientOrbBackdrop extends StatelessWidget {
  const AmbientOrbBackdrop({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;
        if (w <= 0 || h <= 0) {
          return const SizedBox.shrink();
        }
        final specs = isDark ? _midnightSpecs : _lagoonSpecs;
        return IgnorePointer(
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              for (final s in specs)
                Positioned(
                  left: w * s.ax + s.dx,
                  top: h * s.ay + s.dy,
                  child: Container(
                    width: s.diameter,
                    height: s.diameter,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: s.color,
                    ),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _OrbSpec {
  const _OrbSpec({
    required this.ax,
    required this.ay,
    required this.dx,
    required this.dy,
    required this.diameter,
    required this.color,
  });

  /// Ancla horizontal 0–1 respecto al ancho.
  final double ax;

  /// Ancla vertical 0–1 respecto al alto.
  final double ay;

  final double dx;
  final double dy;
  final double diameter;
  final Color color;
}

const _midnightSpecs = <_OrbSpec>[
  _OrbSpec(
    ax: 0.72,
    ay: -0.06,
    dx: 0,
    dy: 0,
    diameter: 260,
    color: Color(0x4D0D00A4),
  ),
  _OrbSpec(
    ax: -0.18,
    ay: 0.62,
    dx: 0,
    dy: 0,
    diameter: 200,
    color: Color(0x40140152),
  ),
  _OrbSpec(
    ax: 0.55,
    ay: 0.38,
    dx: 0,
    dy: 0,
    diameter: 150,
    color: Color(0x3322007C),
  ),
  _OrbSpec(
    ax: -0.12,
    ay: -0.02,
    dx: 0,
    dy: 0,
    diameter: 130,
    color: Color(0x3804052E),
  ),
  _OrbSpec(
    ax: 0.08,
    ay: 0.88,
    dx: 0,
    dy: 0,
    diameter: 110,
    color: Color(0x2602010A),
  ),
  _OrbSpec(
    ax: 0.92,
    ay: 0.72,
    dx: 0,
    dy: 0,
    diameter: 90,
    color: Color(0x280D00A4),
  ),
];

const _lagoonSpecs = <_OrbSpec>[
  _OrbSpec(
    ax: 0.68,
    ay: -0.08,
    dx: 0,
    dy: 0,
    diameter: 240,
    color: Color(0x4044FFD2),
  ),
  _OrbSpec(
    ax: -0.2,
    ay: 0.55,
    dx: 0,
    dy: 0,
    diameter: 190,
    color: Color(0x4587F6FF),
  ),
  _OrbSpec(
    ax: 0.45,
    ay: 0.32,
    dx: 0,
    dy: 0,
    diameter: 160,
    color: Color(0x38DAF5FF),
  ),
  _OrbSpec(
    ax: -0.06,
    ay: 0.08,
    dx: 0,
    dy: 0,
    diameter: 120,
    color: Color(0x2E87F6FF),
  ),
  _OrbSpec(
    ax: 0.12,
    ay: 0.82,
    dx: 0,
    dy: 0,
    diameter: 100,
    color: Color(0x28616163),
  ),
  _OrbSpec(
    ax: 0.88,
    ay: 0.68,
    dx: 0,
    dy: 0,
    diameter: 85,
    color: Color(0x3544FFD2),
  ),
];
