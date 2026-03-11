import 'dart:math' as math;
import 'package:flutter/material.dart';

/// ── The Desi Dictionary — Jaipuri Block Print Icon System ───────────────
///
/// Every icon is hand-drawn with CustomPainter, inspired by:
///  • Rajasthani woodblock textile prints (bold outlines, flat fills)
///  • Mughal miniature botanical motifs
///  • Geometric rangoli patterns
///  • Madhubani folk line work
///
/// Icons available:
///   DesiIcons.lotus, .elephant, .peacock, .diya, .mango, .chakra,
///   .mountain, .temple, .sun, .moon, .lotus2, .deer, .fish, .tree,
///   .star8, .home, .book, .chat, .person, .trophy

// ── Base class ────────────────────────────────────────────────
abstract class _DesiIconPainter extends CustomPainter {
  final Color color;
  final Color? fill;
  final double weight;
  _DesiIconPainter({required this.color, this.fill, this.weight = 1.8});

  Paint stroke([double? w]) => Paint()
    ..color = color
    ..strokeWidth = w ?? weight
    ..strokeCap = StrokeCap.round
    ..strokeJoin = StrokeJoin.round
    ..style = PaintingStyle.stroke;

  Paint filled([Color? c]) => Paint()
    ..color = c ?? fill ?? color.withOpacity(0.15)
    ..style = PaintingStyle.fill;

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

// ── Widget wrapper ────────────────────────────────────────────
class DesiIcon extends StatelessWidget {
  final DesiIconType type;
  final double size;
  final Color color;
  final Color? fillColor;
  const DesiIcon({super.key, required this.type, this.size = 28, this.color = const Color(0xFF8C1A38), this.fillColor});
  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size(size, size),
    painter: _getPainter(type, color, fillColor ?? color.withOpacity(0.13)),
  );
}

enum DesiIconType { lotus, elephant, peacock, diya, mango, chakra, mountain, temple, sun, moon, deer, fish, tree, star8, home, book, chat, person, trophy, leaf, wave, flame, arrow, key }

CustomPainter _getPainter(DesiIconType t, Color c, Color f) => switch (t) {
  DesiIconType.lotus    => _LotusIcon(color: c, fill: f),
  DesiIconType.elephant => _ElephantIcon(color: c, fill: f),
  DesiIconType.peacock  => _PeacockIcon(color: c, fill: f),
  DesiIconType.diya     => _DiyaIcon(color: c, fill: f),
  DesiIconType.mango    => _MangoIcon(color: c, fill: f),
  DesiIconType.chakra   => _ChakraIcon(color: c, fill: f),
  DesiIconType.mountain => _MountainIcon(color: c, fill: f),
  DesiIconType.temple   => _TempleIcon(color: c, fill: f),
  DesiIconType.sun      => _SunIcon(color: c, fill: f),
  DesiIconType.moon     => _MoonIcon(color: c, fill: f),
  DesiIconType.deer     => _DeerIcon(color: c, fill: f),
  DesiIconType.fish     => _FishIcon(color: c, fill: f),
  DesiIconType.tree     => _TreeIcon(color: c, fill: f),
  DesiIconType.star8    => _Star8Icon(color: c, fill: f),
  DesiIconType.home     => _HomeIcon(color: c, fill: f),
  DesiIconType.book     => _BookIcon(color: c, fill: f),
  DesiIconType.chat     => _ChatIcon(color: c, fill: f),
  DesiIconType.person   => _PersonIcon(color: c, fill: f),
  DesiIconType.trophy   => _TrophyIcon(color: c, fill: f),
  DesiIconType.leaf     => _LeafIcon(color: c, fill: f),
  DesiIconType.wave     => _WaveIcon(color: c, fill: f),
  DesiIconType.flame    => _FlameIcon(color: c, fill: f),
  DesiIconType.arrow    => _ArrowIcon(color: c, fill: f),
  DesiIconType.key      => _KeyIcon(color: c, fill: f),
};

// ── LOTUS — Padma ─────────────────────────────────────────────
class _LotusIcon extends _DesiIconPainter {
  _LotusIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    final cx = s.width / 2, cy = s.height * 0.58;
    // Petals (outer ring)
    for (int i = 0; i < 8; i++) {
      final a = (i * math.pi / 4) - math.pi / 2;
      final px = cx + math.cos(a) * s.width * 0.3;
      final py = cy + math.sin(a) * s.width * 0.3;
      final path = Path()
        ..moveTo(cx, cy)
        ..quadraticBezierTo(cx + math.cos(a - 0.5) * s.width * 0.44, cy + math.sin(a - 0.5) * s.width * 0.44, px, py)
        ..quadraticBezierTo(cx + math.cos(a + 0.5) * s.width * 0.44, cy + math.sin(a + 0.5) * s.width * 0.44, cx, cy);
      c.drawPath(path, filled());
      c.drawPath(path, stroke());
    }
    // Inner petals
    for (int i = 0; i < 5; i++) {
      final a = (i * 2 * math.pi / 5) - math.pi / 2;
      final path = Path()
        ..moveTo(cx, cy)
        ..quadraticBezierTo(cx + math.cos(a - 0.4) * s.width * 0.26, cy + math.sin(a - 0.4) * s.width * 0.26, cx + math.cos(a) * s.width * 0.2, cy + math.sin(a) * s.width * 0.2)
        ..quadraticBezierTo(cx + math.cos(a + 0.4) * s.width * 0.26, cy + math.sin(a + 0.4) * s.width * 0.26, cx, cy);
      c.drawPath(path, filled(color.withOpacity(0.25)));
      c.drawPath(path, stroke());
    }
    // Centre circle
    c.drawCircle(Offset(cx, cy), s.width * 0.09, filled(color.withOpacity(0.5)));
    c.drawCircle(Offset(cx, cy), s.width * 0.09, stroke());
    // Stem
    c.drawLine(Offset(cx, cy + s.width * 0.09), Offset(cx, s.height * 0.92), stroke());
    // Two side leaves on stem
    for (final d in [-1.0, 1.0]) {
      final lp = Path()
        ..moveTo(cx, cy + s.height * 0.18)
        ..quadraticBezierTo(cx + d * s.width * 0.28, cy + s.height * 0.22, cx + d * s.width * 0.28, cy + s.height * 0.3)
        ..quadraticBezierTo(cx + d * s.width * 0.1, cy + s.height * 0.3, cx, cy + s.height * 0.24);
      c.drawPath(lp, filled());
      c.drawPath(lp, stroke());
    }
  }
}

// ── ELEPHANT — Gajraj ─────────────────────────────────────────
class _ElephantIcon extends _DesiIconPainter {
  _ElephantIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    final w = s.width, h = s.height;
    // Body - blocky Rajasthani style
    final body = Path()
      ..moveTo(w * 0.2, h * 0.45)
      ..lineTo(w * 0.2, h * 0.78)
      ..lineTo(w * 0.82, h * 0.78)
      ..lineTo(w * 0.82, h * 0.45)
      ..quadraticBezierTo(w * 0.82, h * 0.28, w * 0.65, h * 0.22)
      ..quadraticBezierTo(w * 0.5, h * 0.17, w * 0.35, h * 0.22)
      ..quadraticBezierTo(w * 0.2, h * 0.28, w * 0.2, h * 0.45);
    c.drawPath(body, filled());
    c.drawPath(body, stroke());
    // Head dome
    final head = Path()
      ..addOval(Rect.fromCenter(center: Offset(w * 0.28, h * 0.32), width: w * 0.36, height: h * 0.34));
    c.drawPath(head, filled());
    c.drawPath(head, stroke());
    // Ear - large flat fan
    final ear = Path()
      ..moveTo(w * 0.08, h * 0.28)
      ..quadraticBezierTo(w * 0.02, h * 0.42, w * 0.08, h * 0.56)
      ..quadraticBezierTo(w * 0.18, h * 0.52, w * 0.18, h * 0.38)
      ..quadraticBezierTo(w * 0.16, h * 0.28, w * 0.08, h * 0.28);
    c.drawPath(ear, filled());
    c.drawPath(ear, stroke());
    // Trunk curling down and around
    final trunk = Path()
      ..moveTo(w * 0.18, h * 0.44)
      ..quadraticBezierTo(w * 0.06, h * 0.52, w * 0.1, h * 0.68)
      ..quadraticBezierTo(w * 0.14, h * 0.78, w * 0.22, h * 0.74)
      ..quadraticBezierTo(w * 0.28, h * 0.78, w * 0.26, h * 0.7);
    c.drawPath(trunk, stroke(2.5));
    // Tusk
    c.drawLine(Offset(w * 0.2, h * 0.47), Offset(w * 0.08, h * 0.62), stroke());
    // Eye dot
    c.drawCircle(Offset(w * 0.22, h * 0.3), w * 0.03, filled(color));
    // Four legs
    for (int i = 0; i < 4; i++) {
      final lx = w * (0.26 + i * 0.16);
      final leg = RRect.fromRectAndRadius(Rect.fromLTWH(lx - w*0.055, h * 0.78, w * 0.11, h * 0.15), Radius.circular(w*0.04));
      c.drawRRect(leg, filled());
      c.drawRRect(leg, stroke());
    }
    // Block print decorative diamond pattern on body
    for (int i = 0; i < 3; i++) {
      c.drawCircle(Offset(w * (0.45 + i * 0.12), h * 0.55), w * 0.025, stroke(1.2));
    }
    // Howdah (blanket line)
    c.drawLine(Offset(w * 0.3, h * 0.38), Offset(w * 0.78, h * 0.38), stroke(1.2));
  }
}

// ── PEACOCK — Morni ───────────────────────────────────────────
class _PeacockIcon extends _DesiIconPainter {
  _PeacockIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    final cx = s.width * 0.5, cy = s.height * 0.56;
    const N = 9;
    // Fan feathers
    for (int i = 0; i < N; i++) {
      final t = i / (N - 1);
      final a = -math.pi * 0.72 + t * math.pi * 0.72 * 2;
      final len = s.width * (i == N ~/ 2 ? 0.46 : 0.38);
      final ex = cx + math.cos(a) * len;
      final ey = cy + math.sin(a) * len;
      c.drawLine(Offset(cx, cy), Offset(ex, ey), stroke(i == N ~/ 2 ? 2.0 : 1.4));
      // Eye
      c.drawCircle(Offset(ex, ey), s.width * (i == N ~/ 2 ? 0.04 : 0.03), filled(color.withOpacity(0.55)));
      c.drawCircle(Offset(ex, ey), s.width * (i == N ~/ 2 ? 0.04 : 0.03), stroke(1.0));
    }
    // Body teardrop
    final body = Path()
      ..moveTo(cx, cy - s.height * 0.02)
      ..quadraticBezierTo(cx + s.width * 0.12, cy + s.height * 0.1, cx + s.width * 0.08, cy + s.height * 0.2)
      ..quadraticBezierTo(cx, cy + s.height * 0.28, cx - s.width * 0.08, cy + s.height * 0.2)
      ..quadraticBezierTo(cx - s.width * 0.12, cy + s.height * 0.1, cx, cy - s.height * 0.02);
    c.drawPath(body, filled());
    c.drawPath(body, stroke());
    // Neck & head
    c.drawLine(Offset(cx + s.width * 0.04, cy - s.height * 0.01), Offset(cx + s.width * 0.1, cy - s.height * 0.22), stroke(2.0));
    c.drawCircle(Offset(cx + s.width * 0.12, cy - s.height * 0.26), s.width * 0.065, filled());
    c.drawCircle(Offset(cx + s.width * 0.12, cy - s.height * 0.26), s.width * 0.065, stroke());
    // Beak
    final beak = Path()
      ..moveTo(cx + s.width * 0.18, cy - s.height * 0.26)
      ..lineTo(cx + s.width * 0.28, cy - s.height * 0.24)
      ..lineTo(cx + s.width * 0.18, cy - s.height * 0.22);
    c.drawPath(beak, filled(color));
    // Crest dots
    for (int i = 0; i < 3; i++) {
      final ca = -math.pi * 0.3 + i * math.pi * 0.15;
      c.drawCircle(
        Offset(cx + s.width * 0.12 + math.cos(ca) * s.width * 0.08, cy - s.height * 0.26 + math.sin(ca) * s.width * 0.08),
        s.width * 0.02, filled(color));
    }
    // Legs
    c.drawLine(Offset(cx - s.width * 0.04, cy + s.height * 0.28), Offset(cx - s.width * 0.04, cy + s.height * 0.44), stroke());
    c.drawLine(Offset(cx + s.width * 0.04, cy + s.height * 0.28), Offset(cx + s.width * 0.04, cy + s.height * 0.44), stroke());
  }
}

// ── DIYA — Oil lamp ───────────────────────────────────────────
class _DiyaIcon extends _DesiIconPainter {
  _DiyaIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    final cx = s.width * 0.5;
    // Bowl
    final bowl = Path()
      ..moveTo(s.width * 0.15, s.height * 0.56)
      ..quadraticBezierTo(s.width * 0.12, s.height * 0.78, cx, s.height * 0.82)
      ..quadraticBezierTo(s.width * 0.88, s.height * 0.78, s.width * 0.85, s.height * 0.56)
      ..close();
    c.drawPath(bowl, filled());
    c.drawPath(bowl, stroke());
    // Spout
    final spout = Path()
      ..moveTo(s.width * 0.78, s.height * 0.56)
      ..quadraticBezierTo(s.width * 0.9, s.height * 0.5, s.width * 0.92, s.height * 0.44)
      ..quadraticBezierTo(s.width * 0.85, s.height * 0.46, s.width * 0.75, s.height * 0.56);
    c.drawPath(spout, filled());
    c.drawPath(spout, stroke());
    // Oil surface
    c.drawLine(Offset(s.width * 0.2, s.height * 0.6), Offset(s.width * 0.76, s.height * 0.6), stroke(1.2));
    // Wick flame — teardrop
    final flame = Path()
      ..moveTo(cx, s.height * 0.58)
      ..quadraticBezierTo(cx - s.width * 0.08, s.height * 0.42, cx, s.height * 0.24)
      ..quadraticBezierTo(cx + s.width * 0.08, s.height * 0.42, cx, s.height * 0.58);
    c.drawPath(flame, filled(color.withOpacity(0.7)));
    c.drawPath(flame, stroke());
    // Inner flame
    final inner = Path()
      ..moveTo(cx, s.height * 0.52)
      ..quadraticBezierTo(cx - s.width * 0.04, s.height * 0.41, cx, s.height * 0.32)
      ..quadraticBezierTo(cx + s.width * 0.04, s.height * 0.41, cx, s.height * 0.52);
    c.drawPath(inner, filled(color));
    // Rays (block-print style — short lines radiating)
    for (int i = 0; i < 8; i++) {
      final a = (i * math.pi / 4) - math.pi * 0.9;
      if (a > -math.pi * 0.1 && a < math.pi * 1.1) continue; // skip bottom
      final r0 = s.width * 0.13, r1 = s.width * 0.2;
      c.drawLine(
        Offset(cx + math.cos(a) * r0, s.height * 0.4 + math.sin(a) * r0),
        Offset(cx + math.cos(a) * r1, s.height * 0.4 + math.sin(a) * r1),
        stroke(1.2));
    }
    // Dot decoration on bowl
    c.drawCircle(Offset(cx, s.height * 0.7), s.width * 0.03, stroke(1.1));
    for (final dx in [-0.14, 0.14]) {
      c.drawCircle(Offset(cx + s.width * dx, s.height * 0.72), s.width * 0.02, stroke(1.0));
    }
  }
}

// ── MANGO / PAISLEY — Aam ─────────────────────────────────────
class _MangoIcon extends _DesiIconPainter {
  _MangoIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    // Teardrop body
    final body = Path()
      ..moveTo(s.width * 0.5, s.height * 0.14)
      ..cubicTo(s.width * 0.84, s.height * 0.14, s.width * 0.88, s.height * 0.72, s.width * 0.5, s.height * 0.86)
      ..cubicTo(s.width * 0.12, s.height * 0.72, s.width * 0.16, s.height * 0.14, s.width * 0.5, s.height * 0.14);
    c.drawPath(body, filled());
    c.drawPath(body, stroke(2.0));
    // Inner curved line — keri/paisley detail
    final inner = Path()
      ..moveTo(s.width * 0.38, s.height * 0.26)
      ..cubicTo(s.width * 0.62, s.height * 0.22, s.width * 0.72, s.height * 0.6, s.width * 0.5, s.height * 0.74);
    c.drawPath(inner, stroke(1.2));
    // Seeds (3 dots)
    for (int i = 0; i < 3; i++) {
      c.drawCircle(Offset(s.width * 0.5, s.height * (0.44 + i * 0.1)), s.width * 0.025, filled(color.withOpacity(0.55)));
    }
    // Stem + leaf
    c.drawLine(Offset(s.width * 0.5, s.height * 0.14), Offset(s.width * 0.5, s.height * 0.06), stroke());
    final leaf = Path()
      ..moveTo(s.width * 0.5, s.height * 0.1)
      ..quadraticBezierTo(s.width * 0.68, s.height * 0.05, s.width * 0.7, s.height * 0.14)
      ..quadraticBezierTo(s.width * 0.58, s.height * 0.14, s.width * 0.5, s.height * 0.1);
    c.drawPath(leaf, filled());
    c.drawPath(leaf, stroke());
  }
}

// ── CHAKRA — Wheel of dharma ──────────────────────────────────
class _ChakraIcon extends _DesiIconPainter {
  _ChakraIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    final cx = s.width / 2, cy = s.height / 2, r = s.width * 0.42;
    c.drawCircle(Offset(cx, cy), r, stroke(2.0));
    c.drawCircle(Offset(cx, cy), r * 0.6, filled());
    c.drawCircle(Offset(cx, cy), r * 0.6, stroke(1.4));
    c.drawCircle(Offset(cx, cy), r * 0.15, filled(color.withOpacity(0.7)));
    c.drawCircle(Offset(cx, cy), r * 0.15, stroke());
    // 24 spokes (Ashoka Chakra)
    for (int i = 0; i < 24; i++) {
      final a = i * 2 * math.pi / 24;
      c.drawLine(Offset(cx + math.cos(a) * r * 0.18, cy + math.sin(a) * r * 0.18),
        Offset(cx + math.cos(a) * r * 0.58, cy + math.sin(a) * r * 0.58), stroke(0.9));
    }
  }
}

// ── MOUNTAIN — Parvat ─────────────────────────────────────────
class _MountainIcon extends _DesiIconPainter {
  _MountainIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    // Back peak
    final back = Path()
      ..moveTo(s.width * 0.55, s.height * 0.1)
      ..lineTo(s.width * 0.92, s.height * 0.82)
      ..lineTo(s.width * 0.25, s.height * 0.82)
      ..close();
    c.drawPath(back, filled(color.withOpacity(0.1)));
    c.drawPath(back, stroke(1.4));
    // Front peak
    final front = Path()
      ..moveTo(s.width * 0.3, s.height * 0.2)
      ..lineTo(s.width * 0.72, s.height * 0.82)
      ..lineTo(s.width * 0.06, s.height * 0.82)
      ..close();
    c.drawPath(front, filled());
    c.drawPath(front, stroke(2.0));
    // Snow cap
    final snow = Path()
      ..moveTo(s.width * 0.3, s.height * 0.2)
      ..lineTo(s.width * 0.2, s.height * 0.38)
      ..lineTo(s.width * 0.3, s.height * 0.36)
      ..lineTo(s.width * 0.38, s.height * 0.42)
      ..close();
    c.drawPath(snow, filled(color.withOpacity(0.45)));
    c.drawPath(snow, stroke(1.2));
    // Ground line
    c.drawLine(Offset(0, s.height * 0.82), Offset(s.width, s.height * 0.82), stroke(1.4));
    // Sun (block print style)
    c.drawCircle(Offset(s.width * 0.78, s.height * 0.22), s.width * 0.09, filled());
    c.drawCircle(Offset(s.width * 0.78, s.height * 0.22), s.width * 0.09, stroke(1.3));
  }
}

// ── TEMPLE — Mandir ───────────────────────────────────────────
class _TempleIcon extends _DesiIconPainter {
  _TempleIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    // Shikhara (spire) — stacked diminishing layers
    final spire = [0.3, 0.25, 0.2, 0.14, 0.09];
    double topY = s.height * 0.08;
    for (int i = 0; i < spire.length; i++) {
      final w2 = s.width * spire[i] / 2;
      final h2 = s.height * 0.08;
      final layer = Rect.fromCenter(center: Offset(s.width * 0.5, topY + h2 * 0.5), width: w2 * 2, height: h2);
      c.drawRect(layer, filled(color.withOpacity(0.1 + i * 0.04)));
      c.drawRect(layer, stroke(1.2));
      topY += h2;
    }
    // Kalash on top
    c.drawCircle(Offset(s.width * 0.5, s.height * 0.08), s.width * 0.04, filled(color));
    // Main body
    final body = Rect.fromLTWH(s.width * 0.18, topY, s.width * 0.64, s.height * 0.28);
    c.drawRect(body, filled());
    c.drawRect(body, stroke(1.8));
    // Pillars
    for (int i = 0; i < 4; i++) {
      final px = s.width * (0.22 + i * 0.18);
      c.drawLine(Offset(px, topY), Offset(px, topY + s.height * 0.28), stroke(1.2));
    }
    // Door arch
    final door = Path()
      ..moveTo(s.width * 0.42, topY + s.height * 0.28)
      ..lineTo(s.width * 0.42, topY + s.height * 0.13)
      ..arcToPoint(Offset(s.width * 0.58, topY + s.height * 0.13), radius: Radius.circular(s.width * 0.08))
      ..lineTo(s.width * 0.58, topY + s.height * 0.28);
    c.drawPath(door, filled(color.withOpacity(0.35)));
    c.drawPath(door, stroke(1.3));
    // Steps
    for (int i = 0; i < 3; i++) {
      final stepY = topY + s.height * 0.28 + i * s.height * 0.05;
      final stepX = s.width * (0.14 - i * 0.02);
      c.drawLine(Offset(stepX, stepY), Offset(s.width - stepX, stepY), stroke(1.4));
    }
  }
}

// ── SUN — Surya ──────────────────────────────────────────────
class _SunIcon extends _DesiIconPainter {
  _SunIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    final cx = s.width / 2, cy = s.height / 2, r = s.width * 0.25;
    c.drawCircle(Offset(cx, cy), r, filled());
    c.drawCircle(Offset(cx, cy), r, stroke(2.0));
    c.drawCircle(Offset(cx, cy), r * 0.55, filled(color));
    // 12 rays — alternating long short (block print sun)
    for (int i = 0; i < 12; i++) {
      final a = i * math.pi / 6;
      final long = i % 2 == 0;
      c.drawLine(
        Offset(cx + math.cos(a) * r * 1.08, cy + math.sin(a) * r * 1.08),
        Offset(cx + math.cos(a) * (long ? r * 1.5 : r * 1.3), cy + math.sin(a) * (long ? r * 1.5 : r * 1.3)),
        stroke(long ? 2.0 : 1.4));
    }
  }
}

// ── MOON — Chand ─────────────────────────────────────────────
class _MoonIcon extends _DesiIconPainter {
  _MoonIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    final moon = Path()
      ..moveTo(s.width * 0.5, s.height * 0.1)
      ..arcToPoint(Offset(s.width * 0.5, s.height * 0.9), radius: Radius.circular(s.width * 0.42), clockwise: false)
      ..arcToPoint(Offset(s.width * 0.5, s.height * 0.1), radius: Radius.circular(s.width * 0.32), clockwise: true);
    c.drawPath(moon, filled());
    c.drawPath(moon, stroke(2.0));
    // Stars
    for (final pos in [Offset(s.width * 0.76, s.height * 0.25), Offset(s.width * 0.82, s.height * 0.5), Offset(s.width * 0.72, s.height * 0.72)]) {
      c.drawCircle(pos, s.width * 0.025, filled(color.withOpacity(0.6)));
    }
  }
}

// ── DEER — Hiran ─────────────────────────────────────────────
class _DeerIcon extends _DesiIconPainter {
  _DeerIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    // Body oval
    final body = Path()..addOval(Rect.fromCenter(center: Offset(s.width*0.52, s.height*0.6), width: s.width*0.56, height: s.height*0.3));
    c.drawPath(body, filled()); c.drawPath(body, stroke());
    // Neck
    c.drawLine(Offset(s.width*0.36, s.height*0.48), Offset(s.width*0.28, s.height*0.3), stroke(3.5));
    // Head
    c.drawOval(Rect.fromCenter(center: Offset(s.width*0.24, s.height*0.25), width: s.width*0.22, height: s.height*0.16), filled());
    c.drawOval(Rect.fromCenter(center: Offset(s.width*0.24, s.height*0.25), width: s.width*0.22, height: s.height*0.16), stroke());
    // Antlers — branching lines
    for (final side in [-1.0, 1.0]) {
      c.drawLine(Offset(s.width*0.24 + side*s.width*0.04, s.height*0.18), Offset(s.width*0.24 + side*s.width*0.1, s.height*0.06), stroke(1.6));
      c.drawLine(Offset(s.width*0.24 + side*s.width*0.07, s.height*0.12), Offset(s.width*0.24 + side*s.width*0.14, s.height*0.1), stroke(1.2));
    }
    // Eye
    c.drawCircle(Offset(s.width*0.18, s.height*0.23), s.width*0.025, filled(color));
    // Legs
    for (int i = 0; i < 4; i++) {
      final lx = s.width*(0.3 + i*0.14);
      c.drawLine(Offset(lx, s.height*0.73), Offset(lx + (i < 2 ? -0.02 : 0.02)*s.width, s.height*0.9), stroke(2.2));
    }
    // Tail
    c.drawLine(Offset(s.width*0.8, s.height*0.57), Offset(s.width*0.9, s.height*0.5), stroke());
    // Decorative dot pattern (block print)
    for (int i = 0; i < 4; i++) {
      c.drawCircle(Offset(s.width*(0.44+i*0.08), s.height*0.6), s.width*0.022, stroke(1.0));
    }
  }
}

// ── FISH — Matsya ────────────────────────────────────────────
class _FishIcon extends _DesiIconPainter {
  _FishIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    final body = Path()
      ..moveTo(s.width*0.2, s.height*0.5)
      ..quadraticBezierTo(s.width*0.35, s.height*0.22, s.width*0.72, s.height*0.3)
      ..quadraticBezierTo(s.width*0.9, s.height*0.36, s.width*0.92, s.height*0.5)
      ..quadraticBezierTo(s.width*0.9, s.height*0.64, s.width*0.72, s.height*0.7)
      ..quadraticBezierTo(s.width*0.35, s.height*0.78, s.width*0.2, s.height*0.5);
    c.drawPath(body, filled()); c.drawPath(body, stroke(2.0));
    // Tail fin
    final tail = Path()
      ..moveTo(s.width*0.2, s.height*0.5)
      ..lineTo(s.width*0.05, s.height*0.28)
      ..lineTo(s.width*0.08, s.height*0.5)
      ..lineTo(s.width*0.05, s.height*0.72)
      ..close();
    c.drawPath(tail, filled()); c.drawPath(tail, stroke());
    // Scales — block print arcs
    for (int row = 0; row < 3; row++) {
      for (int col = 0; col < 4; col++) {
        final cx2 = s.width*(0.38+col*0.12), cy2 = s.height*(0.38+row*0.12);
        c.drawArc(Rect.fromCenter(center: Offset(cx2,cy2), width:s.width*0.1, height:s.width*0.1), math.pi, math.pi, false, stroke(0.9));
      }
    }
    // Eye
    c.drawCircle(Offset(s.width*0.8, s.height*0.43), s.width*0.035, filled(color));
    c.drawCircle(Offset(s.width*0.8, s.height*0.43), s.width*0.035, stroke(1.0));
  }
}

// ── TREE — Vriksha ───────────────────────────────────────────
class _TreeIcon extends _DesiIconPainter {
  _TreeIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    // Trunk
    final trunk = RRect.fromRectAndRadius(Rect.fromLTWH(s.width*0.42, s.height*0.6, s.width*0.16, s.height*0.32), Radius.circular(s.width*0.04));
    c.drawRRect(trunk, filled()); c.drawRRect(trunk, stroke());
    // Three stacked triangles (block print tree)
    for (int i = 0; i < 3; i++) {
      final tw = s.width*(0.7-i*0.1), ty = s.height*(0.12+i*0.18);
      final t = Path()
        ..moveTo(s.width*0.5, ty)
        ..lineTo(s.width*0.5+tw/2, ty+s.height*0.24)
        ..lineTo(s.width*0.5-tw/2, ty+s.height*0.24)
        ..close();
      c.drawPath(t, filled(color.withOpacity(0.12+i*0.04)));
      c.drawPath(t, stroke(1.6-i*0.2));
    }
    // Dots on canopy
    for (int i = 0; i < 5; i++) {
      final a = i * 2 * math.pi / 5;
      c.drawCircle(Offset(s.width*0.5+math.cos(a)*s.width*0.14, s.height*0.32+math.sin(a)*s.height*0.1), s.width*0.025, filled(color.withOpacity(0.45)));
    }
  }
}

// ── STAR8 — Ashtakona ────────────────────────────────────────
class _Star8Icon extends _DesiIconPainter {
  _Star8Icon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    final cx = s.width/2, cy = s.height/2;
    for (int rot = 0; rot < 2; rot++) {
      final path = Path();
      for (int i = 0; i < 4; i++) {
        final a = rot*math.pi/4 + i*math.pi/2;
        if (i == 0) path.moveTo(cx+math.cos(a)*s.width*0.42, cy+math.sin(a)*s.width*0.42);
        else path.lineTo(cx+math.cos(a)*s.width*0.42, cy+math.sin(a)*s.width*0.42);
      }
      path.close();
      c.drawPath(path, filled(color.withOpacity(rot==0?0.18:0.1)));
      c.drawPath(path, stroke(1.6));
    }
    c.drawCircle(Offset(cx,cy), s.width*0.12, filled(color));
    c.drawCircle(Offset(cx,cy), s.width*0.12, stroke());
  }
}

// ── HOME ──────────────────────────────────────────────────────
class _HomeIcon extends _DesiIconPainter {
  _HomeIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    // Roof
    final roof = Path()
      ..moveTo(s.width*0.08, s.height*0.48)
      ..lineTo(s.width*0.5, s.height*0.1)
      ..lineTo(s.width*0.92, s.height*0.48)
      ..close();
    c.drawPath(roof, filled()); c.drawPath(roof, stroke(2.0));
    // Body
    final body = Rect.fromLTWH(s.width*0.18, s.height*0.48, s.width*0.64, s.height*0.42);
    c.drawRect(body, filled(color.withOpacity(0.1)));
    c.drawRect(body, stroke(2.0));
    // Door arch
    final door = Path()
      ..moveTo(s.width*0.4, s.height*0.9)
      ..lineTo(s.width*0.4, s.height*0.68)
      ..arcToPoint(Offset(s.width*0.6, s.height*0.68), radius: Radius.circular(s.width*0.1))
      ..lineTo(s.width*0.6, s.height*0.9);
    c.drawPath(door, filled(color.withOpacity(0.35)));
    c.drawPath(door, stroke(1.4));
    // Small top spire (desi home detail)
    c.drawLine(Offset(s.width*0.5, s.height*0.1), Offset(s.width*0.5, s.height*0.03), stroke());
    c.drawCircle(Offset(s.width*0.5, s.height*0.03), s.width*0.025, filled(color));
  }
}

// ── BOOK ─────────────────────────────────────────────────────
class _BookIcon extends _DesiIconPainter {
  _BookIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    // Cover
    final cover = RRect.fromRectAndRadius(Rect.fromLTWH(s.width*0.12, s.height*0.1, s.width*0.76, s.height*0.8), Radius.circular(s.width*0.04));
    c.drawRRect(cover, filled()); c.drawRRect(cover, stroke(2.0));
    // Spine
    c.drawLine(Offset(s.width*0.3, s.height*0.1), Offset(s.width*0.3, s.height*0.9), stroke(2.0));
    // Lotus emboss on cover (block print style)
    final lx = s.width*0.62, ly = s.height*0.5;
    for (int i = 0; i < 6; i++) {
      final a = i*math.pi/3;
      final path = Path()
        ..moveTo(lx, ly)
        ..quadraticBezierTo(lx+math.cos(a-0.4)*s.width*0.18, ly+math.sin(a-0.4)*s.width*0.18, lx+math.cos(a)*s.width*0.13, ly+math.sin(a)*s.width*0.13)
        ..quadraticBezierTo(lx+math.cos(a+0.4)*s.width*0.18, ly+math.sin(a+0.4)*s.width*0.18, lx, ly);
      c.drawPath(path, stroke(1.0));
    }
    c.drawCircle(Offset(lx, ly), s.width*0.035, filled(color));
    // Lines (pages)
    for (int i = 0; i < 3; i++) {
      c.drawLine(Offset(s.width*0.36, s.height*(0.36+i*0.12)), Offset(s.width*0.8, s.height*(0.36+i*0.12)), stroke(1.0));
    }
  }
}

// ── CHAT ─────────────────────────────────────────────────────
class _ChatIcon extends _DesiIconPainter {
  _ChatIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    // Bubble with block-print scallop edge
    final bubble = Path()
      ..moveTo(s.width*0.12, s.height*0.16)
      ..lineTo(s.width*0.88, s.height*0.16)
      ..quadraticBezierTo(s.width*0.94, s.height*0.16, s.width*0.94, s.height*0.24)
      ..lineTo(s.width*0.94, s.height*0.66)
      ..quadraticBezierTo(s.width*0.94, s.height*0.74, s.width*0.86, s.height*0.74)
      ..lineTo(s.width*0.44, s.height*0.74)
      ..lineTo(s.width*0.28, s.height*0.9)
      ..lineTo(s.width*0.3, s.height*0.74)
      ..lineTo(s.width*0.12, s.height*0.74)
      ..quadraticBezierTo(s.width*0.06, s.height*0.74, s.width*0.06, s.height*0.66)
      ..lineTo(s.width*0.06, s.height*0.24)
      ..quadraticBezierTo(s.width*0.06, s.height*0.16, s.width*0.12, s.height*0.16);
    c.drawPath(bubble, filled()); c.drawPath(bubble, stroke(2.0));
    // Three dots (block print circles)
    for (int i = 0; i < 3; i++) {
      c.drawCircle(Offset(s.width*(0.28+i*0.22), s.height*0.45), s.width*0.055, filled(color));
    }
  }
}

// ── PERSON ───────────────────────────────────────────────────
class _PersonIcon extends _DesiIconPainter {
  _PersonIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    // Head with bindi/tikka
    c.drawCircle(Offset(s.width*0.5, s.height*0.22), s.width*0.16, filled());
    c.drawCircle(Offset(s.width*0.5, s.height*0.22), s.width*0.16, stroke(1.8));
    c.drawCircle(Offset(s.width*0.5, s.height*0.18), s.width*0.025, filled(color));
    // Body — kurta shape
    final body = Path()
      ..moveTo(s.width*0.28, s.height*0.4)
      ..lineTo(s.width*0.2, s.height*0.86)
      ..lineTo(s.width*0.8, s.height*0.86)
      ..lineTo(s.width*0.72, s.height*0.4)
      ..quadraticBezierTo(s.width*0.5, s.height*0.34, s.width*0.28, s.height*0.4);
    c.drawPath(body, filled()); c.drawPath(body, stroke(1.8));
    // Collar
    final collar = Path()
      ..moveTo(s.width*0.4, s.height*0.4)
      ..lineTo(s.width*0.5, s.height*0.5)
      ..lineTo(s.width*0.6, s.height*0.4);
    c.drawPath(collar, stroke(1.2));
    // Block print border dots on kurta
    for (int i = 0; i < 4; i++) {
      c.drawCircle(Offset(s.width*(0.28+i*0.14), s.height*0.72), s.width*0.02, stroke(1.0));
    }
  }
}

// ── TROPHY ───────────────────────────────────────────────────
class _TrophyIcon extends _DesiIconPainter {
  _TrophyIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    // Cup body
    final cup = Path()
      ..moveTo(s.width*0.2, s.height*0.14)
      ..lineTo(s.width*0.28, s.height*0.62)
      ..quadraticBezierTo(s.width*0.5, s.height*0.76, s.width*0.72, s.height*0.62)
      ..lineTo(s.width*0.8, s.height*0.14)
      ..close();
    c.drawPath(cup, filled()); c.drawPath(cup, stroke(2.0));
    // Handles
    for (final d in [-1.0, 1.0]) {
      final cx2 = s.width*(d < 0 ? 0.2 : 0.8);
      final handle = Path()
        ..moveTo(cx2, s.height*0.24)
        ..cubicTo(cx2+d*s.width*0.14, s.height*0.2, cx2+d*s.width*0.14, s.height*0.44, cx2, s.height*0.44);
      c.drawPath(handle, stroke(2.0));
    }
    // Base
    c.drawLine(Offset(s.width*0.36, s.height*0.76), Offset(s.width*0.64, s.height*0.76), stroke(2.0));
    final base = RRect.fromRectAndRadius(Rect.fromLTWH(s.width*0.28, s.height*0.76, s.width*0.44, s.height*0.12), Radius.circular(s.width*0.03));
    c.drawRRect(base, filled(color.withOpacity(0.3))); c.drawRRect(base, stroke(1.6));
    // Star inside cup
    _drawStar(c, Offset(s.width*0.5, s.height*0.38), s.width*0.12, color, filled(color));
  }

  void _drawStar(Canvas c, Offset center, double r, Color col, Paint p) {
    final path = Path();
    for (int i = 0; i < 5; i++) {
      final a = i * 2 * math.pi / 5 - math.pi / 2;
      final b = a + math.pi / 5;
      final pt = Offset(center.dx + math.cos(a)*r, center.dy + math.sin(a)*r);
      final pt2 = Offset(center.dx + math.cos(b)*r*0.4, center.dy + math.sin(b)*r*0.4);
      if (i == 0) path.moveTo(pt.dx, pt.dy); else path.lineTo(pt.dx, pt.dy);
      path.lineTo(pt2.dx, pt2.dy);
    }
    path.close();
    c.drawPath(path, p);
  }
}

// ── LEAF — Patta ─────────────────────────────────────────────
class _LeafIcon extends _DesiIconPainter {
  _LeafIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    final leaf = Path()
      ..moveTo(s.width*0.5, s.height*0.88)
      ..cubicTo(s.width*0.08, s.height*0.72, s.width*0.06, s.height*0.28, s.width*0.5, s.height*0.1)
      ..cubicTo(s.width*0.94, s.height*0.28, s.width*0.92, s.height*0.72, s.width*0.5, s.height*0.88);
    c.drawPath(leaf, filled()); c.drawPath(leaf, stroke(2.0));
    c.drawLine(Offset(s.width*0.5, s.height*0.88), Offset(s.width*0.5, s.height*0.1), stroke(1.2));
    for (int i = 1; i < 5; i++) {
      final y = s.height*(0.22+i*0.13);
      final w2 = s.width*0.28*(1-(i-1)*0.1);
      c.drawLine(Offset(s.width*0.5-w2, y), Offset(s.width*0.5+w2, y+s.height*0.04), stroke(0.9));
    }
  }
}

// ── WAVE — Lahar ─────────────────────────────────────────────
class _WaveIcon extends _DesiIconPainter {
  _WaveIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    for (int row = 0; row < 3; row++) {
      final y = s.height*(0.28+row*0.22);
      final wave = Path()..moveTo(0, y);
      for (int i = 0; i < 4; i++) {
        wave.quadraticBezierTo(s.width*(0.125+i*0.25), y - s.height*0.1, s.width*(0.25+i*0.25), y);
      }
      c.drawPath(wave, stroke(1.4+row*0.2));
    }
  }
}

// ── FLAME ────────────────────────────────────────────────────
class _FlameIcon extends _DesiIconPainter {
  _FlameIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    final flame = Path()
      ..moveTo(s.width*0.5, s.height*0.9)
      ..cubicTo(s.width*0.1, s.height*0.7, s.width*0.1, s.height*0.4, s.width*0.5, s.height*0.08)
      ..cubicTo(s.width*0.9, s.height*0.4, s.width*0.9, s.height*0.7, s.width*0.5, s.height*0.9);
    c.drawPath(flame, filled()); c.drawPath(flame, stroke(2.0));
    // Inner
    final inner = Path()
      ..moveTo(s.width*0.5, s.height*0.8)
      ..cubicTo(s.width*0.26, s.height*0.65, s.width*0.3, s.height*0.48, s.width*0.5, s.height*0.32)
      ..cubicTo(s.width*0.7, s.height*0.48, s.width*0.74, s.height*0.65, s.width*0.5, s.height*0.8);
    c.drawPath(inner, filled(color.withOpacity(0.5)));
  }
}

// ── ARROW ────────────────────────────────────────────────────
class _ArrowIcon extends _DesiIconPainter {
  _ArrowIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    c.drawLine(Offset(s.width*0.12, s.height*0.5), Offset(s.width*0.82, s.height*0.5), stroke(2.2));
    final head = Path()
      ..moveTo(s.width*0.82, s.height*0.5)
      ..lineTo(s.width*0.58, s.height*0.28)
      ..moveTo(s.width*0.82, s.height*0.5)
      ..lineTo(s.width*0.58, s.height*0.72);
    c.drawPath(head, stroke(2.2));
    // Feather/fletching at base
    for (final d in [-1.0, 1.0]) {
      c.drawLine(Offset(s.width*0.22, s.height*0.5), Offset(s.width*0.12, s.height*(0.5+d*0.18)), stroke(1.6));
    }
  }
}

// ── KEY ──────────────────────────────────────────────────────
class _KeyIcon extends _DesiIconPainter {
  _KeyIcon({required super.color, super.fill});
  @override
  void paint(Canvas c, Size s) {
    // Key ring
    c.drawCircle(Offset(s.width*0.32, s.height*0.38), s.width*0.2, stroke(2.2));
    c.drawCircle(Offset(s.width*0.32, s.height*0.38), s.width*0.1, filled(color.withOpacity(0.3)));
    // Shaft
    c.drawLine(Offset(s.width*0.5, s.height*0.5), Offset(s.width*0.9, s.height*0.5), stroke(2.4));
    // Teeth
    c.drawLine(Offset(s.width*0.74, s.height*0.5), Offset(s.width*0.74, s.height*0.66), stroke(2.0));
    c.drawLine(Offset(s.width*0.86, s.height*0.5), Offset(s.width*0.86, s.height*0.62), stroke(2.0));
  }
}
