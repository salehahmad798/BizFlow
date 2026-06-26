import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class AppLogoWidget extends StatelessWidget {
  final double size;
  final bool showText;
  final bool isHorizontal;
  final Color? color;

  const AppLogoWidget({
    super.key,
    this.size = 64.0,
    this.showText = true,
    this.isHorizontal = false,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final themeColor = color ?? AppColors.primary;
    final logoWidget = CustomPaint(
      size: Size(size, size),
      painter: _BizFlowLogoPainter(color: themeColor),
    );

    if (!showText) return logoWidget;

    if (isHorizontal) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          logoWidget,
          const SizedBox(width: 8),
          Text(
            "BizFlow",
            style: TextStyle(
              fontSize: size * 0.45,
              fontWeight: FontWeight.w900,
              color: themeColor,
              letterSpacing: -0.5,
            ),
          ),
        ],
      );
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        logoWidget,
        const SizedBox(height: 12),
        Text(
          "BizFlow",
          style: TextStyle(
            fontSize: size * 0.4,
            fontWeight: FontWeight.w900,
            color: themeColor,
            letterSpacing: -0.5,
          ),
        ),
      ],
    );
  }
}

class _BizFlowLogoPainter extends CustomPainter {
  final Color color;

  _BizFlowLogoPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = size.width * 0.09
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final dotPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final secondaryPaint = Paint()
      ..color = color.withValues(alpha: 0.4)
      ..strokeWidth = size.width * 0.05
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    final w = size.width;
    final h = size.height;

    // Draw the wavy N growth line path
    final path = Path()
      ..moveTo(w * 0.15, h * 0.7)
      ..lineTo(w * 0.35, h * 0.5)
      ..lineTo(w * 0.55, h * 0.7)
      ..lineTo(w * 0.85, h * 0.3);

    canvas.drawPath(path, paint);

    // Draw a background indicator curve
    final bgPath = Path()
      ..moveTo(w * 0.1, h * 0.8)
      ..quadraticBezierTo(w * 0.5, h * 0.9, w * 0.9, h * 0.85);
    canvas.drawPath(bgPath, secondaryPaint);

    // Draw key vertices with premium dots/stars
    canvas.drawCircle(Offset(w * 0.15, h * 0.7), w * 0.08, dotPaint);
    canvas.drawCircle(Offset(w * 0.35, h * 0.5), w * 0.07, dotPaint);
    canvas.drawCircle(Offset(w * 0.55, h * 0.7), w * 0.07, dotPaint);
    
    // Draw the top-right star star/growth vertex
    final starCenter = Offset(w * 0.85, h * 0.3);
    canvas.drawCircle(starCenter, w * 0.09, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
