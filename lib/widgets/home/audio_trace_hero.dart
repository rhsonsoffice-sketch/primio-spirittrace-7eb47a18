import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../theme/theme.dart';

/// Home hero: a layered audio waveform in STANDBY. No microphone is open on
/// Home, so this is an ambient visual only and is labelled as such — it never
/// represents measured audio or detections.
class AudioTraceHero extends StatefulWidget {
  const AudioTraceHero({super.key});

  @override
  State<AudioTraceHero> createState() => _AudioTraceHeroState();
}

class _AudioTraceHeroState extends State<AudioTraceHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _flow = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 9),
  )..repeat();

  @override
  void dispose() {
    _flow.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = theme.extension<AppColorsExtension>()!;
    final text = theme.textTheme;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final cyan = appColors.glowSecondary;
    final blue = Color.lerp(appColors.glowSecondary, appColors.glow, 0.45)!;

    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: AppTheme.scannerSize * 0.75,
          child: RepaintBoundary(
            child: reduceMotion
                ? CustomPaint(
                    painter: _WavePainter(t: 0.25, cyan: cyan, blue: blue))
                : AnimatedBuilder(
                    animation: _flow,
                    builder: (context, _) => CustomPaint(
                      painter:
                          _WavePainter(t: _flow.value, cyan: cyan, blue: blue),
                    ),
                  ),
          ),
        ),
        const SizedBox(height: AppTheme.spacingXs),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.graphic_eq,
                size: AppTheme.iconSm, color: appColors.subtleText),
            const SizedBox(width: AppTheme.spacingXs),
            Flexible(
              child: Text(
                context.l10n.t('heroStandby'),
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: text.labelSmall?.copyWith(
                  color: appColors.subtleText,
                  letterSpacing: 1.6,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _WavePainter extends CustomPainter {
  final double t;
  final Color cyan;
  final Color blue;

  _WavePainter({required this.t, required this.cyan, required this.blue});

  // Bell-shaped envelope so waves swell in the centre and fade at the edges.
  double _env(double x) {
    final d = (x - 0.5) / 0.28;
    return math.exp(-d * d);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final cy = h / 2;
    final phase = t * math.pi * 2;
    final breath = (math.sin(phase * 2) + 1) / 2;

    // Soft atmospheric glow behind the focal point.
    final glowRect = Rect.fromCenter(
        center: Offset(w / 2, cy), width: w * 0.95, height: h * 0.9);
    canvas.drawOval(
      glowRect,
      Paint()
        ..shader = RadialGradient(
          colors: [
            blue.withValues(alpha: 0.22),
            cyan.withValues(alpha: 0.06),
            cyan.withValues(alpha: 0.0),
          ],
          stops: const [0.0, 0.5, 1.0],
        ).createShader(glowRect),
    );

    // Frequency bars, mirrored around the centre line.
    const bars = 56;
    final barW = w / bars;
    for (var i = 0; i < bars; i++) {
      final x = (i + 0.5) / bars;
      final amp = _env(x) *
          (0.25 +
              0.75 *
                  (math.sin(x * 23 + phase * 3) * math.sin(x * 7 - phase))
                      .abs());
      final bh = h * 0.36 * amp;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
              center: Offset(x * w, cy), width: barW * 0.42, height: bh * 2),
          Radius.circular(barW),
        ),
        Paint()
          ..color = (i.isEven ? cyan : blue).withValues(alpha: 0.08 + 0.2 * amp),
      );
    }

    // Layered flowing waveforms with a glow pass and a crisp pass.
    final edgeFade = LinearGradient(
      colors: [
        cyan.withValues(alpha: 0.0),
        cyan,
        blue,
        cyan.withValues(alpha: 0.0),
      ],
      stops: const [0.0, 0.35, 0.65, 1.0],
    ).createShader(Rect.fromLTWH(0, 0, w, h));

    for (var layer = 0; layer < 3; layer++) {
      final path = Path();
      final freq = 3.0 + layer * 1.7;
      final speed = 1.0 + layer * 0.6;
      final ampScale = h * (0.28 - layer * 0.07);
      for (var px = 0; px <= w.toInt(); px += 2) {
        final x = px / w;
        final y = cy +
            ampScale *
                _env(x) *
                math.sin(x * freq * math.pi * 2 - phase * speed + layer) *
                (0.75 + 0.25 * breath);
        px == 0 ? path.moveTo(0, y) : path.lineTo(px.toDouble(), y);
      }
      final opacity = 1.0 - layer * 0.3;
      canvas.drawPath(
        path,
        Paint()
          ..shader = edgeFade
          ..style = PaintingStyle.stroke
          ..strokeWidth = 6
          ..color = cyan.withValues(alpha: 0.25 * opacity)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 6),
      );
      canvas.drawPath(
        path,
        Paint()
          ..shader = edgeFade
          ..style = PaintingStyle.stroke
          ..strokeWidth = layer == 0 ? 2.0 : 1.2,
      );
    }

    // Light trails travelling along the main wave.
    for (var i = 0; i < 6; i++) {
      final x = ((t * 0.6 + i / 6) % 1.0);
      final y = cy +
          h * 0.28 * _env(x) * math.sin(x * 3 * math.pi * 2 - phase) *
              (0.75 + 0.25 * breath);
      canvas.drawCircle(
        Offset(x * w, y),
        2.2,
        Paint()
          ..color = cyan.withValues(alpha: 0.85 * _env(x))
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4),
      );
    }

    // Luminous central focal pulse.
    final c = Offset(w / 2, cy);
    canvas.drawCircle(
      c,
      h * (0.1 + 0.05 * breath),
      Paint()
        ..color = blue.withValues(alpha: 0.35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18),
    );
    canvas.drawCircle(c, h * 0.018, Paint()..color = cyan);
  }

  @override
  bool shouldRepaint(covariant _WavePainter old) =>
      old.t != t || old.cyan != cyan || old.blue != blue;
}
