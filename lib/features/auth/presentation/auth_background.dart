import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';

class AuthBackground extends StatefulWidget {
  const AuthBackground({required this.child, this.topLabel, super.key});

  final Widget child;
  final String? topLabel;

  @override
  State<AuthBackground> createState() => _AuthBackgroundState();

  static const gradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.deepNavy, AppColors.navy],
  );
}

class _AuthBackgroundState extends State<AuthBackground>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final progress = reduceMotion ? 0.0 : _controller.value;
        return DecoratedBox(
          decoration: const BoxDecoration(gradient: AuthBackground.gradient),
          child: Stack(
            fit: StackFit.expand,
            children: [
              CustomPaint(painter: _AuthGeometryPainter(progress: progress)),
              if (widget.topLabel != null)
                Positioned(
                  top: 0,
                  left: 24,
                  right: 24,
                  child: SafeArea(
                    bottom: false,
                    child: Text(
                      widget.topLabel!,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: AppColors.steelBlue,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              widget.child,
            ],
          ),
        );
      },
    );
  }
}

class _AuthGeometryPainter extends CustomPainter {
  const _AuthGeometryPainter({required this.progress});

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final drift = (progress * 2 - 1) * 8;

    final outlinePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1
      ..color = AppColors.steelBlue.withValues(alpha: 0.16);

    final goldPaint = Paint()
      ..color = AppColors.mutedGold.withValues(alpha: 0.18);

    final steelPaint = Paint()
      ..color = AppColors.steelBlue.withValues(alpha: 0.09);

    canvas.drawCircle(
      Offset(size.width * 0.92 + drift, size.height * 0.14),
      118,
      outlinePaint,
    );
    canvas.drawCircle(
      Offset(size.width * 0.92 + drift, size.height * 0.14),
      82,
      outlinePaint,
    );

    final diamond = Path()
      ..moveTo(size.width * 0.10, size.height * 0.68 - drift)
      ..lineTo(size.width * 0.24, size.height * 0.58 - drift)
      ..lineTo(size.width * 0.38, size.height * 0.68 - drift)
      ..lineTo(size.width * 0.24, size.height * 0.78 - drift)
      ..close();
    canvas.drawPath(diamond, steelPaint);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(size.width - 96 - drift, size.height * 0.56, 154, 154),
        const Radius.circular(28),
      ),
      outlinePaint,
    );

    final angle = -math.pi / 12;
    canvas.save();
    canvas.translate(size.width * 0.08, size.height * 0.34);
    canvas.rotate(angle);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-18, -18, 36, 36),
        const Radius.circular(8),
      ),
      goldPaint,
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _AuthGeometryPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
